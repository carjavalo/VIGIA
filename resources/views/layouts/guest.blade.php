<!DOCTYPE html>
<html lang="{{ str_replace('_', '-', app()->getLocale()) }}">
    <head>
        <meta charset="utf-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <meta name="csrf-token" content="{{ csrf_token() }}">

        <!--<title>{{ config('app.name', 'Vigia') }}</title>-->
        <title>Vigia</title>

        <!-- Fonts -->
        <link rel="preconnect" href="https://fonts.bunny.net">
        <link href="https://fonts.bunny.net/css?family=figtree:400,500,600&display=swap" rel="stylesheet" />
        <!-- Font Awesome -->
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
        <!-- AOS - Animate On Scroll -->
        <link href="https://unpkg.com/aos@2.3.1/dist/aos.css" rel="stylesheet">

        <!-- Scripts -->
        @vite(['resources/css/app.css', 'resources/js/app.js'])
        <script src="https://unpkg.com/aos@2.3.1/dist/aos.js"></script>

        <style>
            body {
                background-image: url('{{ asset('images/huv2.jpg') }}');
                background-size: cover;
                background-position: center;
                background-repeat: no-repeat;
                background-attachment: fixed;
                height: 100vh;
                overflow: hidden;
            }
            body::before {
                content: "";
                position: absolute;
                top: 0;
                left: 0;
                width: 100%;
                height: 100%;
                background-color: rgba(0, 0, 0, 0.6);
                z-index: -1;
            }
            .login-container {
                display: flex;
                max-width: 1000px;
                max-height: 80vh;
                margin: 0 auto;
                border-radius: 15px;
                overflow: hidden;
                box-shadow: 0 15px 30px rgba(0, 0, 0, 0.5);
                height: 520px;
            }
            .info-panel {
                flex: 1;
                background-color: rgba(44, 67, 112, 0.9);
                padding: 1.5rem;
                color: white;
                display: flex;
                flex-direction: column;
                justify-content: center;
                position: relative;
                overflow: hidden;
                height: 100%;
            }
            .form-panel {
                flex: 1;
                background-color: rgba(255, 255, 255, 0.95);
                padding: 1.5rem;
                border-radius: 0 15px 15px 0;
                display: flex;
                flex-direction: column;
                justify-content: center;
                height: 100%;
                overflow-y: auto;
            }
            .logo-container {
                text-align: center;
                margin-bottom: 1rem;
            }
            .app-name {
                font-size: 2.2rem;
                font-weight: 700;
                margin-bottom: 0.15rem;
                background: linear-gradient(90deg, #0f1829, #1f2e4d);
                -webkit-background-clip: text;
                -webkit-text-fill-color: transparent;
                text-shadow: 0px 2px 4px rgba(0, 0, 0, 0.3);
            }
            .app-subtitle {
                font-size: 0.9rem;
                font-weight: 400;
                margin-bottom: 0.75rem;
                color: #e2e8f0;
            }
            .feature-card {
                background-color: rgba(255, 255, 255, 0.1);
                border-radius: 8px;
                padding: 0.75rem;
                margin-bottom: 0.5rem;
                border-left: 4px solid #2c4370;
                transition: transform 0.3s ease, box-shadow 0.3s ease;
            }
            .feature-card:hover {
                transform: translateY(-3px);
                box-shadow: 0 7px 14px rgba(0, 0, 0, 0.2);
            }
            .feature-title {
                font-size: 0.9rem;
                font-weight: 700;
                margin-bottom: 0.15rem;
                color: #0f1829;
            }
            .feature-description {
                font-size: 0.75rem;
                color: #e2e8f0;
                line-height: 1.2;
            }
            .vigia-logo {
                max-width: 50%;
                margin: 0 auto 0.75rem;
                display: block;
                max-height: 100px;
                object-fit: contain;
            }
            
            @media (max-width: 768px) {
                .login-container {
                    flex-direction: column;
                    max-height: 90vh;
                }
                .form-panel, .info-panel {
                    border-radius: 15px;
                    max-height: 45vh;
                }
            }
            
            .floating-shapes {
                position: absolute;
                width: 100%;
                height: 100%;
                top: 0;
                left: 0;
                overflow: hidden;
                z-index: -1;
            }
            .shape {
                position: absolute;
                background: rgba(255, 255, 255, 0.12);
                border-radius: 50%;
                animation: float 15s infinite linear;
            }
            
            @keyframes float {
                0% {
                    transform: translateY(0) rotate(0deg);
                }
                100% {
                    transform: translateY(-100vh) rotate(360deg);
                }
            }
            
            .footer-text {
                font-size: 0.75rem;
                margin-top: 0.5rem;
            }
        </style>
    </head>
    <body class="font-sans text-gray-900 antialiased">
        <div class="min-h-screen flex flex-col justify-center items-center py-2 sm:py-4 relative">
            <div class="login-container w-full sm:max-w-6xl">
                <!-- Panel de información (izquierda) -->
                <div class="info-panel" data-aos="fade-right">
                    <div class="floating-shapes">
                        <div class="shape" style="width: 40px; height: 40px; left: 10%; top: 20%; animation-duration: 25s;"></div>
                        <div class="shape" style="width: 60px; height: 60px; left: 20%; top: 80%; animation-duration: 30s;"></div>
                        <div class="shape" style="width: 25px; height: 25px; left: 70%; top: 40%; animation-duration: 20s;"></div>
                        <div class="shape" style="width: 35px; height: 35px; left: 80%; top: 60%; animation-duration: 15s;"></div>
                    </div>
                    
                    <div class="logo-container">
                        <img src="{{ asset('images/lgoanimado.gif') }}" alt="VIGIA Logo" class="vigia-logo" data-aos="zoom-in">
                        <h1 class="app-name" data-aos="fade-up" data-aos-delay="100">VIGIA</h1>
                        <p class="app-subtitle" data-aos="fade-up" data-aos-delay="150">Vehículos, Insumos Gestión Integral Automatizada</p>
                    </div>
                    
                    <div class="features-container">
                        <div class="feature-card" data-aos="fade-up" data-aos-delay="200">
                            <div class="feature-title"><i class="fas fa-car mr-1"></i> Gestión de Vehículos</div>
                            <p class="feature-description">Control y seguimiento de la flota vehicular.</p>
                        </div>
                        
                        <div class="feature-card" data-aos="fade-up" data-aos-delay="250">
                            <div class="feature-title"><i class="fas fa-boxes mr-1"></i> Control de Insumos</div>
                            <p class="feature-description">Administración eficiente de inventario.</p>
                        </div>
                        
                        <div class="feature-card" data-aos="fade-up" data-aos-delay="300">
                            <div class="feature-title"><i class="fas fa-chart-line mr-1"></i> Reportes</div>
                            <p class="feature-description">Generación de informes detallados.</p>
                        </div>
                    </div>
                </div>
                
                <!-- Panel del formulario (derecha) -->
                <div class="form-panel" data-aos="fade-left">
                    {{ $slot }}
                    
                    @if (Route::has('register') && Route::current()->getName() == 'login')
                        <div class="text-center mt-4 pt-3 border-t">
                            <p class="text-sm text-gray-600">¿No tienes una cuenta?</p>
                            <a href="{{ route('register') }}" class="inline-flex items-center px-4 py-2 mt-2 border border-transparent rounded-md font-semibold text-xs text-white uppercase tracking-widest focus:outline-none focus:ring-2 focus:ring-offset-2 transition ease-in-out duration-150" style="background-color: #2c4370; --tw-ring-color: rgba(44, 67, 112, 0.5);" onmouseover="this.style.backgroundColor='#1f2e4d'" onmouseout="this.style.backgroundColor='#2c4370'">
                                <i class="fas fa-user-plus mr-2"></i> Registrarse
                            </a>
                        </div>
                    @endif
                </div>
            </div>
            
            <div class="mt-4 text-center">
                <p class="text-white text-sm footer-text">Hospital Universitario del Valle &copy; {{ date('Y') }}</p>
            </div>
        </div>
        
        <script>
            document.addEventListener('DOMContentLoaded', function() {
                AOS.init({
                    duration: 800,
                    easing: 'ease-in-out',
                    once: true
                });
            });
        </script>
    </body>
</html>
