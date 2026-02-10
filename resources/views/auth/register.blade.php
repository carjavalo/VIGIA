<x-guest-layout>
    <div class="h-full flex flex-col justify-center">
        <div class="text-center mb-3">
            <h2 class="text-2xl font-bold text-gray-800">Crear Cuenta</h2>
            <p class="text-gray-600 mt-1 text-sm">Completa el formulario para registrarte</p>
        </div>

        <form method="POST" action="{{ route('register') }}" class="space-y-3">
            @csrf

            <!-- Nombre -->
            <div>
                <x-input-label for="nombre" :value="__('Nombre')" class="text-gray-700 font-semibold text-sm" />
                <div class="relative mt-1">
                    <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                        <i class="fas fa-user text-gray-400"></i>
                    </div>
                    <x-text-input id="nombre" class="block mt-1 w-full pl-10 rounded-lg border-gray-300 shadow-sm py-1.5 text-sm" type="text" name="nombre" :value="old('nombre')" required autofocus autocomplete="given-name" />
                </div>
                <x-input-error :messages="$errors->get('nombre')" class="mt-1 text-xs" />
            </div>

            <!-- Filas para apellidos -->
            <div class="grid grid-cols-1 md:grid-cols-2 gap-3">
                <!-- Apellido1 -->
                <div>
                    <x-input-label for="apellido1" :value="__('Primer Apellido')" class="text-gray-700 font-semibold text-sm" />
                    <div class="relative mt-1">
                        <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                            <i class="fas fa-user-tag text-gray-400"></i>
                        </div>
                        <x-text-input id="apellido1" class="block mt-1 w-full pl-10 rounded-lg border-gray-300 shadow-sm py-1.5 text-sm" type="text" name="apellido1" :value="old('apellido1')" required autocomplete="family-name" />
                    </div>
                    <x-input-error :messages="$errors->get('apellido1')" class="mt-1 text-xs" />
                </div>

                <!-- Apellido2 -->
                <div>
                    <x-input-label for="apellido2" :value="__('Segundo Apellido')" class="text-gray-700 font-semibold text-sm" />
                    <div class="relative mt-1">
                        <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                            <i class="fas fa-user-tag text-gray-400"></i>
                        </div>
                        <x-text-input id="apellido2" class="block mt-1 w-full pl-10 rounded-lg border-gray-300 shadow-sm py-1.5 text-sm" type="text" name="apellido2" :value="old('apellido2')" autocomplete="additional-name" />
                    </div>
                    <x-input-error :messages="$errors->get('apellido2')" class="mt-1 text-xs" />
                </div>
            </div>

            <!-- Email Address -->
            <div>
                <x-input-label for="email" :value="__('Email')" class="text-gray-700 font-semibold text-sm" />
                <div class="relative mt-1">
                    <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                        <i class="fas fa-envelope text-gray-400"></i>
                    </div>
                    <x-text-input id="email" class="block mt-1 w-full pl-10 rounded-lg border-gray-300 shadow-sm py-1.5 text-sm" type="email" name="email" :value="old('email')" required autocomplete="username" />
                </div>
                <x-input-error :messages="$errors->get('email')" class="mt-1 text-xs" />
            </div>

            <!-- Contraseñas -->
            <div class="grid grid-cols-1 md:grid-cols-2 gap-3">
                <!-- Password -->
                <div>
                    <x-input-label for="password" :value="__('Contraseña')" class="text-gray-700 font-semibold text-sm" />
                    <div class="relative mt-1">
                        <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                            <i class="fas fa-lock text-gray-400"></i>
                        </div>
                        <x-text-input id="password" class="block mt-1 w-full pl-10 rounded-lg border-gray-300 shadow-sm py-1.5 text-sm"
                                    type="password"
                                    name="password"
                                    required autocomplete="new-password" />
                    </div>
                    <x-input-error :messages="$errors->get('password')" class="mt-1 text-xs" />
                </div>

                <!-- Confirm Password -->
                <div>
                    <x-input-label for="password_confirmation" :value="__('Confirmar Contraseña')" class="text-gray-700 font-semibold text-sm" />
                    <div class="relative mt-1">
                        <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                            <i class="fas fa-lock text-gray-400"></i>
                        </div>
                        <x-text-input id="password_confirmation" class="block mt-1 w-full pl-10 rounded-lg border-gray-300 shadow-sm py-1.5 text-sm"
                                    type="password"
                                    name="password_confirmation" required autocomplete="new-password" />
                    </div>
                    <x-input-error :messages="$errors->get('password_confirmation')" class="mt-1 text-xs" />
                </div>
            </div>

            <div class="flex items-center justify-between mt-4">
                <a class="text-xs text-blue-600 hover:text-blue-800 hover:underline" href="{{ route('login') }}">
                    {{ __('¿Ya estás registrado?') }}
                </a>

                <x-primary-button class="bg-blue-600 hover:bg-blue-700 transition-colors py-2 px-4 rounded-lg font-semibold text-sm">
                    <i class="fas fa-user-plus mr-2"></i> {{ __('Registrarse') }}
                </x-primary-button>
            </div>
        </form>
    </div>
</x-guest-layout>
