# Solución para Error de Violación de Restricción Única en user_sessions

## Problema Original

El sistema VeiHuv Laravel presentaba el siguiente error durante el login de usuarios:

```
SQLSTATE[23000]: Integrity constraint violation: 1062 Duplicate entry 'U7C4huxIDGAWFHjX1ocm8nZdOJ0DKuos0zaHIGlG' for key 'user_sessions_session_id_unique'
```

### Causa Raíz

El error se producía por una condición de carrera en el flujo de autenticación:

1. El usuario se autentica exitosamente
2. Se dispara el evento `Login`
3. `LogAuthenticationEvents::handleLogin()` obtiene el `session_id` actual y crea un registro en `user_sessions`
4. Inmediatamente después, `AuthenticatedSessionController::store()` llama a `$request->session()->regenerate()`
5. Si hay múltiples requests concurrentes o el mismo usuario intenta loguearse rápidamente, puede intentar crear registros con el mismo `session_id`

## Solución Implementada

### 1. Mejoras en UserSession::createSession()

- **Verificación de duplicados**: Antes de crear una nueva sesión, verifica si ya existe una con el mismo `session_id`
- **Actualización de sesiones existentes**: Si existe una sesión activa, la actualiza en lugar de crear una nueva
- **Limpieza automática**: Elimina sesiones inactivas antes de crear nuevas
- **Manejo de errores robusto**: Captura errores de duplicados y regenera un nuevo `session_id` si es necesario

### 2. Limpieza Automática de Sesiones

- **Limpieza por usuario**: `cleanupInactiveSessions($userId)` marca como inactivas las sesiones sin actividad en las últimas 2 horas
- **Limpieza global**: `cleanupExpiredSessions()` para ejecutar en cron jobs
- **Eliminación de sesiones antiguas**: Elimina sesiones de más de 30 días

### 3. Mejoras en el Listener de Autenticación

- **Manejo de excepciones**: Captura errores sin interrumpir el proceso de login
- **Logging detallado**: Registra errores para debugging
- **Limpieza proactiva**: Ejecuta limpieza antes de crear nuevas sesiones

### 4. Optimizaciones de Base de Datos

- **Índices compuestos**: Mejoran el rendimiento de consultas frecuentes
- **Índices para limpieza**: Optimizan las operaciones de mantenimiento

## Archivos Modificados

### Modelos
- `app/Models/UserSession.php` - Lógica principal mejorada

### Listeners
- `app/Listeners/LogAuthenticationEvents.php` - Manejo robusto de eventos

### Controladores
- `app/Http/Controllers/Auth/AuthenticatedSessionController.php` - Orden optimizado de operaciones

### Migraciones
- `database/migrations/2025_06_25_171005_add_session_indexes_to_user_sessions_table.php` - Nuevos índices

### Comandos
- `app/Console/Commands/CleanupUserSessions.php` - Comando para limpieza manual

### Tests
- `tests/Feature/UserSessionDuplicateTest.php` - Tests de verificación

## Uso

### Comando de Limpieza Manual

```bash
# Limpieza interactiva
php artisan sessions:cleanup

# Limpieza automática (para cron)
php artisan sessions:cleanup --force
```

### Programar Limpieza Automática

Agregar al `app/Console/Kernel.php`:

```php
protected function schedule(Schedule $schedule)
{
    // Limpiar sesiones expiradas cada hora
    $schedule->command('sessions:cleanup --force')
             ->hourly()
             ->withoutOverlapping();
}
```

## Beneficios

1. **Eliminación de errores de duplicados**: No más violaciones de restricción única
2. **Mejor rendimiento**: Índices optimizados y limpieza automática
3. **Manejo robusto de errores**: El sistema continúa funcionando incluso si hay problemas con sesiones
4. **Seguridad mejorada**: Detección y limpieza de sesiones sospechosas
5. **Mantenimiento automático**: Limpieza programada de sesiones expiradas

## Monitoreo

El sistema ahora registra eventos detallados en los logs para monitoreo:

- Errores de creación de sesiones
- Sesiones duplicadas detectadas
- Limpieza automática ejecutada
- Sesiones concurrentes sospechosas

## Tests

Ejecutar tests de verificación:

```bash
php artisan test tests/Feature/UserSessionDuplicateTest.php
```

Los tests verifican:
- Manejo correcto de duplicados
- Creación de nuevas sesiones cuando las existentes están inactivas
- Limpieza automática antes de crear nuevas sesiones
- Manejo de intentos de login concurrentes
