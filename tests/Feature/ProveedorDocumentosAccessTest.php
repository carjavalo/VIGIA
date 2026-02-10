<?php

namespace Tests\Feature;

use App\Models\User;
use App\Models\Role;
use App\Models\Documento;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Foundation\Testing\WithFaker;
use Illuminate\Http\UploadedFile;
use Illuminate\Support\Facades\Storage;
use Tests\TestCase;

class ProveedorDocumentosAccessTest extends TestCase
{
    use RefreshDatabase;

    protected function setUp(): void
    {
        parent::setUp();
        
        // Crear roles necesarios para las pruebas
        Role::create(['nombre' => 'Administrador', 'descripcion' => 'Acceso completo']);
        Role::create(['nombre' => 'Operador', 'descripcion' => 'Acceso limitado']);
        Role::create(['nombre' => 'Proveedor', 'descripcion' => 'Acceso de proveedor']);
        
        // Configurar storage fake para pruebas de archivos
        Storage::fake('public');
    }

    /** @test */
    public function proveedor_can_access_documentos_index()
    {
        $proveedorRole = Role::where('nombre', 'Proveedor')->first();
        $proveedor = User::factory()->create(['role_id' => $proveedorRole->id]);

        $this->actingAs($proveedor);

        $response = $this->get(route('admin.documentos.index'));
        $response->assertStatus(200);
    }

    /** @test */
    public function proveedor_can_create_documento()
    {
        $proveedorRole = Role::where('nombre', 'Proveedor')->first();
        $proveedor = User::factory()->create(['role_id' => $proveedorRole->id]);

        $this->actingAs($proveedor);

        // Acceder al formulario de creación
        $response = $this->get(route('admin.documentos.create'));
        $response->assertStatus(200);

        // Crear un documento
        $file = UploadedFile::fake()->create('test.pdf', 100, 'application/pdf');
        
        $response = $this->post(route('admin.documentos.store'), [
            'nombre' => 'Documento de Prueba',
            'descripcion' => 'Descripción del documento',
            'archivo' => $file,
        ]);

        $response->assertRedirect(route('admin.documentos.index'));
        $this->assertDatabaseHas('documentos', [
            'nombre' => 'Documento de Prueba',
            'user_id' => $proveedor->id,
        ]);
    }

    /** @test */
    public function proveedor_can_view_documento()
    {
        $proveedorRole = Role::where('nombre', 'Proveedor')->first();
        $proveedor = User::factory()->create(['role_id' => $proveedorRole->id]);
        
        $documento = Documento::create([
            'nombre' => 'Test Document',
            'descripcion' => 'Test Description',
            'tipo_documento' => 'PDF',
            'ruta_archivo' => 'documentos/test.pdf',
            'extension' => 'pdf',
            'tamano' => 100,
            'user_id' => $proveedor->id,
        ]);

        $this->actingAs($proveedor);

        $response = $this->get(route('admin.documentos.show', $documento));
        $response->assertStatus(200);
    }

    /** @test */
    public function proveedor_can_edit_documento()
    {
        $proveedorRole = Role::where('nombre', 'Proveedor')->first();
        $proveedor = User::factory()->create(['role_id' => $proveedorRole->id]);
        
        $documento = Documento::create([
            'nombre' => 'Test Document',
            'descripcion' => 'Test Description',
            'tipo_documento' => 'PDF',
            'ruta_archivo' => 'documentos/test.pdf',
            'extension' => 'pdf',
            'tamano' => 100,
            'user_id' => $proveedor->id,
        ]);

        $this->actingAs($proveedor);

        // Acceder al formulario de edición
        $response = $this->get(route('admin.documentos.edit', $documento));
        $response->assertStatus(200);

        // Actualizar el documento
        $response = $this->put(route('admin.documentos.update', $documento), [
            'nombre' => 'Documento Actualizado',
            'descripcion' => 'Descripción actualizada',
        ]);

        $response->assertRedirect(route('admin.documentos.index'));
        $this->assertDatabaseHas('documentos', [
            'id' => $documento->id,
            'nombre' => 'Documento Actualizado',
        ]);
    }

    /** @test */
    public function proveedor_cannot_delete_documento()
    {
        $proveedorRole = Role::where('nombre', 'Proveedor')->first();
        $proveedor = User::factory()->create(['role_id' => $proveedorRole->id]);
        
        $documento = Documento::create([
            'nombre' => 'Test Document',
            'descripcion' => 'Test Description',
            'tipo_documento' => 'PDF',
            'ruta_archivo' => 'documentos/test.pdf',
            'extension' => 'pdf',
            'tamano' => 100,
            'user_id' => $proveedor->id,
        ]);

        $this->actingAs($proveedor);

        $response = $this->delete(route('admin.documentos.destroy', $documento));
        $response->assertStatus(403);
        
        // Verificar que el documento sigue existiendo
        $this->assertDatabaseHas('documentos', ['id' => $documento->id]);
    }

    /** @test */
    public function proveedor_redirected_from_other_admin_routes()
    {
        $proveedorRole = Role::where('nombre', 'Proveedor')->first();
        $proveedor = User::factory()->create(['role_id' => $proveedorRole->id]);

        $this->actingAs($proveedor);

        // Intentar acceder a administración de usuarios
        $response = $this->get(route('admin.users.index'));
        $response->assertRedirect(route('admin.documentos.index'));
        $response->assertSessionHas('warning');
    }

    /** @test */
    public function proveedor_redirected_from_dashboard_to_documentos()
    {
        $proveedorRole = Role::where('nombre', 'Proveedor')->first();
        $proveedor = User::factory()->create(['role_id' => $proveedorRole->id]);

        $this->actingAs($proveedor);

        $response = $this->get(route('dashboard'));
        $response->assertRedirect(route('admin.documentos.index'));
        $response->assertSessionHas('info');
    }

    /** @test */
    public function administrador_can_delete_documento()
    {
        $adminRole = Role::where('nombre', 'Administrador')->first();
        $admin = User::factory()->create(['role_id' => $adminRole->id]);
        
        $documento = Documento::create([
            'nombre' => 'Test Document',
            'descripcion' => 'Test Description',
            'tipo_documento' => 'PDF',
            'ruta_archivo' => 'documentos/test.pdf',
            'extension' => 'pdf',
            'tamano' => 100,
            'user_id' => $admin->id,
        ]);

        $this->actingAs($admin);

        $response = $this->delete(route('admin.documentos.destroy', $documento));
        $response->assertRedirect(route('admin.documentos.index'));
        
        // Verificar que el documento fue eliminado
        $this->assertDatabaseMissing('documentos', ['id' => $documento->id]);
    }

    /** @test */
    public function operador_can_delete_documento()
    {
        $operadorRole = Role::where('nombre', 'Operador')->first();
        $operador = User::factory()->create(['role_id' => $operadorRole->id]);
        
        $documento = Documento::create([
            'nombre' => 'Test Document',
            'descripcion' => 'Test Description',
            'tipo_documento' => 'PDF',
            'ruta_archivo' => 'documentos/test.pdf',
            'extension' => 'pdf',
            'tamano' => 100,
            'user_id' => $operador->id,
        ]);

        $this->actingAs($operador);

        $response = $this->delete(route('admin.documentos.destroy', $documento));
        $response->assertRedirect(route('admin.documentos.index'));
        
        // Verificar que el documento fue eliminado
        $this->assertDatabaseMissing('documentos', ['id' => $documento->id]);
    }

    /** @test */
    public function documentos_index_hides_delete_button_for_proveedor()
    {
        $proveedorRole = Role::where('nombre', 'Proveedor')->first();
        $proveedor = User::factory()->create(['role_id' => $proveedorRole->id]);
        
        $documento = Documento::create([
            'nombre' => 'Test Document',
            'descripcion' => 'Test Description',
            'tipo_documento' => 'PDF',
            'ruta_archivo' => 'documentos/test.pdf',
            'extension' => 'pdf',
            'tamano' => 100,
            'user_id' => $proveedor->id,
        ]);

        $this->actingAs($proveedor);

        $response = $this->get(route('admin.documentos.index'));
        $response->assertStatus(200);
        
        // Verificar que no aparece el botón de eliminar
        $response->assertDontSee('fas fa-trash');
        $response->assertDontSee('Eliminar documento');
        
        // Pero sí aparecen otros botones
        $response->assertSee('fas fa-eye'); // Ver
        $response->assertSee('fas fa-download'); // Descargar
        $response->assertSee('fas fa-edit'); // Editar
    }
}
