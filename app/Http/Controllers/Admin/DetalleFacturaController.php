<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\DetalleFactura;
use App\Models\EncabezadoFactura;
use App\Models\Insumo;
use App\Models\Vehiculo;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

class DetalleFacturaController extends Controller
{
    /**
     * Verificar que el usuario tenga rol válido para gestionar facturas
     */
    private function checkValidRole()
    {
        if (!Auth::check() || !Auth::user()->role || 
            !in_array(Auth::user()->role->nombre, ['Proveedor', 'Administrador', 'Operador'])) {
            abort(403, 'No tiene permisos para acceder a esta sección.');
        }
    }
    
    /**
     * Mostrar los detalles de una factura.
     */
    public function index($facturaId)
    {
        $factura = EncabezadoFactura::findOrFail($facturaId);
        $detalles = DetalleFactura::where('cod_factura', $factura->codigo_factura)->get();
        
        return view('admin.detalles-factura.index', compact('factura', 'detalles'));
    }

    /**
     * Mostrar el formulario para crear un nuevo detalle de factura.
     */
    public function create($facturaId)
    {
        $this->checkValidRole();
        
        $factura = EncabezadoFactura::findOrFail($facturaId);
        $insumos = Insumo::where('estado', 'Activo')->get();
        $vehiculos = Vehiculo::where('estado', 'Activo')->get();
        
        return view('admin.detalles-factura.create', compact('factura', 'insumos', 'vehiculos'));
    }

    /**
     * Almacenar un nuevo detalle de factura.
     */
    public function store(Request $request, $facturaId)
    {
        $this->checkValidRole();
        
        $factura = EncabezadoFactura::findOrFail($facturaId);
        
        $request->validate([
            'cod_insumo' => 'required|exists:insumos,codigo',
            'placa_vehiculo' => 'required|exists:vehiculoshuv,placa',
            'cantidad' => 'required|numeric|min:0.001',
            'valor_unit' => 'required|numeric|min:0',
            'iva' => 'required|numeric|min:0',
        ]);
        
        // Obtener el insumo seleccionado
        $insumo = Insumo::where('codigo', $request->cod_insumo)->first();
        
        // Cálculos según tipo de insumo
        $cantidad = $request->cantidad;
        $valorUnit = $request->valor_unit;
        $montoTotal = $cantidad * $valorUnit;
        
        if ($insumo && $insumo->tipo_insumo === 'LUBRICANTE') {
            // Para LUBRICANTE, el IVA se toma directamente del formulario
            $iva = $request->iva;
            // El subtotal es simplemente cantidad * valor_unit
            $subtotal = $montoTotal;
        } else {
            // Para otros tipos, el IVA es 19%
            $porcentajeIVA = 0.19; // 19%
            $iva = $montoTotal * $porcentajeIVA;
            // El subtotal es el monto menos el IVA
            $subtotal = $montoTotal - $iva;
        }
        
        // El total parcial siempre es subtotal + IVA
        $totalParcial = $subtotal + $iva;
        
        // Crear el detalle de factura
        $detalle = new DetalleFactura([
            'cod_factura' => $factura->codigo_factura,
            'cod_insumo' => $request->cod_insumo,
            'placa_vehiculo' => $request->placa_vehiculo,
            'cantidad' => $cantidad,
            'valor_unit' => $valorUnit,
            'total_parcial' => $totalParcial,
            'iva' => $iva,
        ]);
        
        $detalle->save();
        
        // Actualizar el total a pagar en la factura
        $this->actualizarTotalFactura($factura);
        
        // Obtener información del insumo y vehículo para el log
        $vehiculo = Vehiculo::where('placa', $request->placa_vehiculo)->first();
        
        // Registrar actividad de creación de detalle
        \App\Models\ActivityLog::log(
            Auth::id(),
            'create',
            'detalles_factura',
            $detalle->id,
            "Detalle añadido a factura {$factura->codigo_factura} - Insumo: {$insumo->nombre} - Vehículo: {$vehiculo->placa} - Cantidad: {$request->cantidad} - Total: $" . number_format($totalParcial, 2)
        );
        
        // Registrar actualización del total de la factura
        \App\Models\ActivityLog::log(
            Auth::id(),
            'update',
            'facturas',
            $factura->id,
            "Actualización del total de factura {$factura->codigo_factura} - Nuevo total: $" . number_format($factura->total_pagar, 2)
        );
        
        return redirect()->route('admin.facturas.show', $factura)
            ->with('success', 'Detalle de factura añadido exitosamente');
    }

    /**
     * Mostrar el formulario para editar un detalle.
     */
    public function edit($facturaId, $detalleId)
    {
        $this->checkValidRole();
        
        $factura = EncabezadoFactura::findOrFail($facturaId);
        $detalle = DetalleFactura::findOrFail($detalleId);
        $insumos = Insumo::where('estado', 'Activo')->get();
        $vehiculos = Vehiculo::where('estado', 'Activo')->get();
        
        return view('admin.detalles-factura.edit', compact('factura', 'detalle', 'insumos', 'vehiculos'));
    }

    /**
     * Actualizar un detalle de factura.
     */
    public function update(Request $request, $facturaId, $detalleId)
    {
        $this->checkValidRole();
        
        $factura = EncabezadoFactura::findOrFail($facturaId);
        $detalle = DetalleFactura::findOrFail($detalleId);
        
        $request->validate([
            'cod_insumo' => 'required|exists:insumos,codigo',
            'placa_vehiculo' => 'required|exists:vehiculoshuv,placa',
            'cantidad' => 'required|numeric|min:0.001',
            'valor_unit' => 'required|numeric|min:0',
            'iva' => 'required|numeric|min:0',
        ]);
        
        // Obtener el insumo seleccionado
        $insumo = Insumo::where('codigo', $request->cod_insumo)->first();
        
        // Cálculos según tipo de insumo
        $cantidad = $request->cantidad;
        $valorUnit = $request->valor_unit;
        $montoTotal = $cantidad * $valorUnit;
        
        if ($insumo && $insumo->tipo_insumo === 'LUBRICANTE') {
            // Para LUBRICANTE, el IVA se toma directamente del formulario
            $iva = $request->iva;
            // El subtotal es simplemente cantidad * valor_unit
            $subtotal = $montoTotal;
        } else {
            // Para otros tipos, el IVA es 19%
            $porcentajeIVA = 0.19; // 19%
            $iva = $montoTotal * $porcentajeIVA;
            // El subtotal es el monto menos el IVA
            $subtotal = $montoTotal - $iva;
        }
        
        // El total parcial es el subtotal
        $totalParcial = $subtotal + $iva;
        
        // Guardar valores anteriores para el log
        $oldTotalParcial = $detalle->total_parcial;
        $oldIva = $detalle->iva ?? 0;
        $oldInsumoId = $detalle->cod_insumo;
        $oldVehiculoId = $detalle->placa_vehiculo;
        $oldCantidad = $detalle->cantidad;
        $oldValorUnit = $detalle->valor_unit;
        
        // Obtener nombres para el log
        $oldInsumo = Insumo::where('codigo', $oldInsumoId)->first();
        $oldVehiculo = Vehiculo::where('placa', $oldVehiculoId)->first();
        $newVehiculo = Vehiculo::where('placa', $request->placa_vehiculo)->first();
        
        // Actualizar el detalle
        $detalle->update([
            'cod_insumo' => $request->cod_insumo,
            'placa_vehiculo' => $request->placa_vehiculo,
            'cantidad' => $cantidad,
            'valor_unit' => $valorUnit,
            'total_parcial' => $totalParcial,
            'iva' => $iva,
        ]);
        
        // Actualizar el total a pagar en la factura
        $oldTotalFactura = $factura->total_pagar;
        $this->actualizarTotalFactura($factura);
        
        // Construir mensaje de cambios
        $cambios = [];
        if ($oldInsumoId != $request->cod_insumo) {
            $cambios[] = "Insumo: {$oldInsumo->nombre} → {$insumo->nombre}";
        }
        if ($oldVehiculoId != $request->placa_vehiculo) {
            $cambios[] = "Vehículo: {$oldVehiculo->placa} → {$newVehiculo->placa}";
        }
        if ($oldCantidad != $cantidad) {
            $cambios[] = "Cantidad: {$oldCantidad} → {$cantidad}";
        }
        if ($oldValorUnit != $valorUnit) {
            $cambios[] = "Valor unitario: $" . number_format($oldValorUnit, 2) . " → $" . number_format($valorUnit, 2);
        }
        $cambios[] = "Total parcial: $" . number_format($oldTotalParcial, 2) . " → $" . number_format($totalParcial, 2);
        $cambios[] = "IVA: $" . number_format($oldIva, 2) . " → $" . number_format($iva, 2);
        
        // Registrar actividad de actualización de detalle
        \App\Models\ActivityLog::log(
            Auth::id(),
            'update',
            'detalles_factura',
            $detalle->id,
            "Detalle de factura {$factura->codigo_factura} actualizado - " . implode(', ', $cambios)
        );
        
        // Registrar actualización del total de la factura si cambió
        if ($oldTotalFactura != $factura->total_pagar) {
            \App\Models\ActivityLog::log(
                Auth::id(),
                'update',
                'facturas',
                $factura->id,
                "Total de factura {$factura->codigo_factura} actualizado - Total: $" . number_format($oldTotalFactura, 2) . " → $" . number_format($factura->total_pagar, 2)
            );
        }
        
        return redirect()->route('admin.facturas.show', $factura)
            ->with('success', 'Detalle de factura actualizado exitosamente');
    }

    /**
     * Eliminar un detalle de factura.
     */
    public function destroy($facturaId, $detalleId)
    {
        $this->checkValidRole();
        
        $factura = EncabezadoFactura::findOrFail($facturaId);
        $detalle = DetalleFactura::findOrFail($detalleId);
        
        // Guardar información para el registro antes de eliminar
        $insumo = Insumo::where('codigo', $detalle->cod_insumo)->first();
        $vehiculo = Vehiculo::where('placa', $detalle->placa_vehiculo)->first();
        $totalParcial = $detalle->total_parcial;
        $oldTotalFactura = $factura->total_pagar;
        
        $detalle->delete();
        
        // Actualizar el total a pagar en la factura
        $this->actualizarTotalFactura($factura);
        
        // Registrar actividad de eliminación de detalle
        \App\Models\ActivityLog::log(
            Auth::id(),
            'delete',
            'detalles_factura',
            $detalleId,
            "Detalle eliminado de factura {$factura->codigo_factura} - Insumo: {$insumo->nombre} - Vehículo: {$vehiculo->placa} - Total parcial: $" . number_format($totalParcial, 2)
        );
        
        // Registrar actualización del total de la factura
        \App\Models\ActivityLog::log(
            Auth::id(),
            'update',
            'facturas',
            $factura->id,
            "Total de factura {$factura->codigo_factura} actualizado tras eliminar detalle - Total: $" . number_format($oldTotalFactura, 2) . " → $" . number_format($factura->total_pagar, 2)
        );
        
        return redirect()->route('admin.facturas.show', $factura)
            ->with('success', 'Detalle de factura eliminado exitosamente');
    }
    
    /**
     * Actualizar el total a pagar en la factura.
     */
    private function actualizarTotalFactura(EncabezadoFactura $factura)
    {
        $totalParcial = DetalleFactura::where('cod_factura', $factura->codigo_factura)
            ->sum('total_parcial');
        
        $totalIva = DetalleFactura::where('cod_factura', $factura->codigo_factura)
            ->sum('iva');
        
        $totalPagar = $totalParcial + $totalIva;
        
        $factura->update(['total_pagar' => $totalPagar]);
    }
}
