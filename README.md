# VeiHuv - Sistema de Gestión de Usuarios en Laravel 11

VeiHuv es una aplicación desarrollada en Laravel 11 que proporciona un sistema de gestión de usuarios con autenticación, registro de ingresos y administración de usuarios (CRUD).

## Características

- Sistema de autenticación completo (login, registro, recuperación de contraseña)
- Registro de ingresos (login) con fecha, hora, IP y navegador
- Administración de usuarios (CRUD)
- Interfaz moderna con Bootstrap
- Base de datos MySQL

## Requisitos

- PHP >= 8.2
- Composer
- MySQL
- Node.js y NPM

## Instalación

1. Clone el repositorio:
```
git clone <url-del-repositorio>
cd veihuv
```

2. Instale las dependencias de PHP:
```
composer install
```

3. Instale las dependencias de JavaScript:
```
npm install
```

4. Compile los assets:
```
npm run build
```

5. Copie el archivo de entorno y genere la clave de la aplicación:
```
cp .env.example .env
php artisan key:generate
```

6. Configure su base de datos en el archivo `.env`:
```
DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=veihuv
DB_USERNAME=root
DB_PASSWORD=
```

7. Cree la base de datos:
```
mysql -u root -p
CREATE DATABASE veihuv;
exit
```

8. Ejecute las migraciones:
```
php artisan migrate
```

9. Cree un usuario administrador:
```
php artisan tinker
\App\Models\User::create(['name' => 'Admin', 'email' => 'admin@example.com', 'password' => bcrypt('password')]);
exit
```

10. Inicie el servidor:
```
php artisan serve
```

## Uso

1. Acceda a `http://localhost:8000` en su navegador
2. Inicie sesión con las credenciales del administrador o regístrese como nuevo usuario
3. Explore las funcionalidades:
   - Dashboard principal
   - Historial de inicios de sesión
   - Administración de usuarios

## Estructura del Proyecto

- **app/Models/UserLogin.php**: Modelo para los registros de inicio de sesión
- **app/Http/Controllers/UserLoginController.php**: Controlador para el historial de inicios de sesión
- **app/Http/Controllers/Admin/UserController.php**: Controlador para la gestión de usuarios (CRUD)
- **resources/views/user/logins.blade.php**: Vista del historial de inicios de sesión
- **resources/views/admin/users/**: Vistas para la gestión de usuarios (CRUD)

## Licencia

Este proyecto está licenciado bajo [MIT License](LICENSE).
