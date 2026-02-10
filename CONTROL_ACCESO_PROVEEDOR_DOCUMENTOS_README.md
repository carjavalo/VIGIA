# Control de Acceso para Usuarios Proveedor - Módulo de Documentos

## Resumen de Implementación

Se ha implementado un sistema de control de acceso específico para usuarios con rol "Proveedor" que les permite acceder únicamente al módulo de gestión de documentos, con funcionalidades limitadas según los requisitos especificados.

## Funcionalidades Implementadas

### ✅ **Acceso Permitido para Usuarios Proveedor:**

1. **📁 Gestión de Documentos** (`/admin/documentos`)
   - ✅ **Ver lista de documentos** - Acceso completo al índice
   - ✅ **Subir nuevo documento** - Crear y almacenar documentos
   - ✅ **Ver documento** - Visualizar detalles y contenido
   - ✅ **Descargar documento** - Descargar archivos
   - ✅ **Editar documento** - Modificar información de documentos

2. **🏠 Dashboard Personalizado**
   - ✅ **Redirección automática** - Los Proveedores son redirigidos automáticamente a `/admin/documentos` desde el dashboard

### ❌ **Acceso Restringido para Usuarios Proveedor:**

1. **🗑️ Eliminar Documentos**
   - ❌ Botón "Eliminar" oculto en la interfaz
   - ❌ Validación en backend que bloquea la acción `destroy`
   - ❌ Error 403 si intentan acceder directamente a la ruta

2. **⚙️ Otras Secciones de Administración**
   - ❌ Administración de usuarios (`/admin/users`)
   - ❌ Gestión de vehículos (`/admin/vehiculos`)
   - ❌ Gestión de insumos (`/admin/insumos`)
   - ❌ Centros de costos (`/admin/centros-costos`)
   - ❌ Facturas y detalles (`/admin/facturas`)
   - ❌ Consultas y reportes (`/admin/consultas`)
   - ❌ Vista detallada/dashboard (`/admin/vista-detallada`)
   - ❌ Logs del sistema (`/admin/access-logs`, `/admin/activity-logs`)

## Archivos Modificados/Creados

### **1. Middlewares de Control de Acceso**

#### `app/Http/Middleware/ProveedorDocumentosMiddleware.php` (Nuevo)
- **Función**: Control granular de acceso a documentos
- **Lógica**: Permite todas las acciones excepto `destroy` para Proveedores

#### `app/Http/Middleware/RestrictProveedorAccess.php` (Nuevo)
- **Función**: Bloquea acceso a rutas admin que no sean documentos
- **Lógica**: Redirige a `/admin/documentos` con mensaje informativo

### **2. Controlador Modificado**

#### `app/Http/Controllers/Admin/DocumentoController.php`
- **Método agregado**: `checkDestroyPermission()` - Valida permisos para eliminar
- **Método modificado**: `destroy()` - Aplica validación de permisos antes de eliminar

#### `app/Http/Controllers/DashboardController.php`
- **Modificación**: Redirige usuarios Proveedor automáticamente a documentos

### **3. Vistas Actualizadas**

#### `resources/views/admin/documentos/index.blade.php`
- **Cambio**: Botón "Eliminar" oculto condicionalmente para Proveedores
- **Corrección**: Campo `user->name` compatible con estructura de BD

#### `resources/views/admin/documentos/show.blade.php` (Nueva)
- **Función**: Vista detallada de documentos
- **Características**: Vista previa, información completa, acciones permitidas

#### `resources/views/layouts/partials/sidebar.blade.php`
- **Modificación**: Sidebar simplificado para Proveedores (solo documentos)
- **Lógica**: Menú completo para Administradores/Operadores, simplificado para Proveedores

### **4. Rutas Actualizadas**

#### `routes/web.php`
- **Middleware aplicado**: `RestrictProveedorAccess` a rutas admin restringidas
- **Rutas documentos**: Sin middleware restrictivo (control en controlador)

### **5. Testing**

#### `tests/Feature/ProveedorDocumentosAccessTest.php` (Nuevo)
- **Cobertura**: 10 casos de prueba
- **Verificaciones**: Acceso permitido, restricciones, redirecciones, UI

## Flujo de Usuario Proveedor

### **1. Inicio de Sesión**
```
Usuario Proveedor → Login → Dashboard → Redirección automática → /admin/documentos
```

### **2. Navegación**
```
Sidebar simplificado:
├── 📁 Gestión de Documentos (único enlace visible)
└── 🚪 Cerrar Sesión
```

### **3. Acciones Disponibles en Documentos**
```
/admin/documentos:
├── ✅ Ver lista completa
├── ✅ Subir nuevo documento
├── ✅ Ver detalles de documento
├── ✅ Descargar archivo
├── ✅ Editar información
└── ❌ Eliminar (botón oculto + validación backend)
```

### **4. Intentos de Acceso No Autorizado**
```
/admin/users → Redirección → /admin/documentos + mensaje warning
/admin/vehiculos → Redirección → /admin/documentos + mensaje warning
/admin/facturas → Redirección → /admin/documentos + mensaje warning
```

## Seguridad Implementada

### **🔒 Validación Doble**
- **Frontend**: Botones/enlaces ocultos condicionalmente
- **Backend**: Validaciones en controladores y middlewares

### **🛡️ Middleware en Capas**
- **Nivel 1**: `RestrictProveedorAccess` - Bloquea rutas no autorizadas
- **Nivel 2**: `checkDestroyPermission()` - Valida acciones específicas

### **📝 Logging y Monitoreo**
- **Errores registrados**: Intentos de acceso no autorizado
- **Información contextual**: Usuario, ruta, timestamp

### **🔄 Redirecciones Inteligentes**
- **Dashboard**: Automática a documentos para Proveedores
- **Rutas restringidas**: Redirección con mensaje informativo

## Compatibilidad

### ✅ **Roles Existentes Preservados**
- **Administradores**: Acceso completo sin cambios
- **Operadores**: Funcionalidad completa mantenida
- **Proveedores**: Nuevo control de acceso específico

### ✅ **Funcionalidad Existente**
- **Sin breaking changes**: Todo el sistema existente funciona igual
- **Nuevas restricciones**: Solo afectan a usuarios Proveedor
- **Interfaz adaptativa**: Se ajusta según el rol del usuario

## Verificación y Testing

### **Ejecutar Tests**
```bash
# Tests específicos de acceso de Proveedores
php artisan test tests/Feature/ProveedorDocumentosAccessTest.php

# Tests completos del sistema
php artisan test
```

### **Verificación Manual**

1. **Como Usuario Proveedor:**
   ```
   - Login → Debe redirigir a /admin/documentos
   - Sidebar → Solo debe mostrar "Gestión de Documentos"
   - Documentos → Todas las acciones excepto eliminar
   - Intentar /admin/users → Debe redirigir con warning
   ```

2. **Como Administrador:**
   ```
   - Login → Dashboard normal
   - Sidebar → Menú completo
   - Documentos → Todas las acciones incluido eliminar
   - Acceso completo → Todas las secciones admin
   ```

### **Monitoreo de Logs**
```bash
# Ver logs de acceso
tail -f storage/logs/laravel.log | grep "ProveedorDocumentosMiddleware\|RestrictProveedorAccess"
```

## Configuración Adicional

### **Variables de Entorno** (Opcional)
```env
# Personalizar mensajes de redirección
PROVEEDOR_REDIRECT_MESSAGE="Solo tiene acceso al módulo de documentos."
PROVEEDOR_WELCOME_MESSAGE="Bienvenido al módulo de gestión de documentos."
```

### **Personalización de Roles**
Para modificar qué roles tienen acceso a qué funciones, editar:
- `RestrictProveedorAccess.php` - Control de rutas
- `DocumentoController::checkDestroyPermission()` - Acciones específicas
- Vistas Blade - Elementos de interfaz condicionales

## Próximos Pasos Recomendados

1. **✅ Probar funcionalidad completa** con usuarios reales
2. **📊 Monitorear logs** para detectar intentos de acceso no autorizado
3. **🔄 Verificar redirecciones** funcionan correctamente
4. **🎨 Personalizar mensajes** según necesidades del negocio
5. **📈 Considerar métricas** de uso del módulo de documentos

## Soporte y Mantenimiento

- **Logs centralizados**: `storage/logs/laravel.log`
- **Configuración**: Middlewares en `app/Http/Kernel.php`
- **Rutas**: Definidas en `routes/web.php`
- **Tests**: Automatizados en `tests/Feature/`

La implementación está **lista para producción** y cumple con todos los requisitos especificados para el control de acceso de usuarios Proveedor al módulo de documentos.
