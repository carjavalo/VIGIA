<x-guest-layout>
    <div class="h-full flex flex-col justify-center">
        <div class="text-center mb-4">
            <h2 class="text-2xl font-bold text-gray-800">Restablecer Contraseña</h2>
            <p class="text-gray-600 mt-1 text-sm">Crea una nueva contraseña segura para tu cuenta</p>
        </div>

        <form method="POST" action="{{ route('password.store') }}" class="space-y-3">
            @csrf

            <!-- Password Reset Token -->
            <input type="hidden" name="token" value="{{ $request->route('token') }}">

            <!-- Email Address -->
            <div>
                <x-input-label for="email" :value="__('Email')" class="text-gray-700 font-semibold text-sm" />
                <div class="relative mt-1">
                    <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                        <i class="fas fa-envelope text-gray-400"></i>
                    </div>
                    <x-text-input id="email" class="block mt-1 w-full pl-10 rounded-lg border-gray-300 shadow-sm py-2 text-sm" type="email" name="email" :value="old('email', $request->email)" required autofocus autocomplete="username" />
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
                    <x-text-input id="password" class="block mt-1 w-full pl-10 rounded-lg border-gray-300 shadow-sm py-2 text-sm" type="password" name="password" required autocomplete="new-password" />
                </div>
                <x-input-error :messages="$errors->get('password')" class="mt-1 text-xs" />
            </div>

            <!-- Confirm Password -->
            <div class="mt-3">
                <x-input-label for="password_confirmation" :value="__('Confirmar Contraseña')" class="text-gray-700 font-semibold text-sm" />
                <div class="relative mt-1">
                    <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                        <i class="fas fa-lock text-gray-400"></i>
                    </div>
                    <x-text-input id="password_confirmation" class="block mt-1 w-full pl-10 rounded-lg border-gray-300 shadow-sm py-2 text-sm"
                                  type="password"
                                  name="password_confirmation" required autocomplete="new-password" />
                </div>
                <x-input-error :messages="$errors->get('password_confirmation')" class="mt-1 text-xs" />
            </div>

            <div class="flex items-center justify-between mt-4">
                <a href="{{ route('login') }}" class="inline-flex items-center text-xs text-blue-600 hover:text-blue-800 hover:underline">
                    <i class="fas fa-arrow-left mr-1"></i> {{ __('Volver al inicio de sesión') }}
                </a>

                <x-primary-button class="ml-3 bg-blue-600 hover:bg-blue-700 transition-colors py-2 px-4 rounded-lg font-semibold text-sm">
                    <i class="fas fa-key mr-2"></i> {{ __('Restablecer Contraseña') }}
                </x-primary-button>
            </div>
        </form>
    </div>
</x-guest-layout>
