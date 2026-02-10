<x-guest-layout>
    <div class="h-full flex flex-col justify-center">
        <div class="text-center mb-4">
            <h2 class="text-2xl font-bold text-gray-800">Iniciar Sesión</h2>
            <p class="text-gray-600 mt-1 text-sm">Ingresa tus credenciales para acceder al sistema</p>
        </div>

        <!-- Session Status -->
        <x-auth-session-status class="mb-3" :status="session('status')" />

        <form method="POST" action="{{ route('login') }}" class="space-y-4">
            @csrf

            <!-- Email Address -->
            <div>
                <x-input-label for="email" :value="__('Email')" class="text-gray-700 font-semibold text-sm" />
                <div class="relative mt-1">
                    <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                        <i class="fas fa-envelope text-gray-400"></i>
                    </div>
                    <x-text-input id="email" class="block mt-1 w-full pl-10 rounded-lg border-gray-300 shadow-sm py-2 text-sm" type="email" name="email" :value="old('email')" required autofocus autocomplete="username" />
                </div>
                <x-input-error :messages="$errors->get('email')" class="mt-1 text-xs" />
            </div>

            <!-- Password -->
            <div class="mt-3">
                <x-input-label for="password" :value="__('Contraseña')" class="text-gray-700 font-semibold text-sm" />
                <div class="relative mt-1">
                    <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                        <i class="fas fa-lock text-gray-400"></i>
                    </div>
                    <x-text-input id="password" class="block mt-1 w-full pl-10 rounded-lg border-gray-300 shadow-sm py-2 text-sm"
                                type="password"
                                name="password"
                                required autocomplete="current-password" />
                </div>
                <x-input-error :messages="$errors->get('password')" class="mt-1 text-xs" />
            </div>

            <!-- Remember Me -->
            <div class="block mt-3">
                <label for="remember_me" class="inline-flex items-center">
                    <input id="remember_me" type="checkbox" class="rounded border-gray-300 shadow-sm focus:ring-2" style="color: #2c4370; accent-color: #2c4370; --tw-ring-color: rgba(44, 67, 112, 0.5);" name="remember">
                    <span class="ms-2 text-xs text-gray-600">{{ __('Recordarme') }}</span>
                </label>
            </div>

            <div class="flex items-center justify-between mt-4">
                @if (Route::has('password.request'))
                    <a class="text-xs hover:underline" style="color: #2c4370;" href="{{ route('password.request') }}">
                        {{ __('¿Olvidaste tu contraseña?') }}
                    </a>
                @endif

                <x-primary-button class="ml-3 transition-colors py-2 px-4 rounded-lg font-semibold text-sm" style="background-color: #2c4370; border-color: #2c4370;" onmouseover="this.style.backgroundColor='#1f2e4d'" onmouseout="this.style.backgroundColor='#2c4370'">
                    <i class="fas fa-sign-in-alt mr-2"></i> {{ __('Ingresar') }}
                </x-primary-button>
            </div>
        </form>
    </div>
</x-guest-layout>
