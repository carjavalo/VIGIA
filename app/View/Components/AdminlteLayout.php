<?php

namespace App\View\Components;

use Illuminate\View\Component;

class AdminlteLayout extends Component
{
    /**
     * Crear una nueva instancia del componente.
     *
     * @return void
     */
    public function __construct()
    {
        //
    }

    /**
     * Obtener la vista / contenido que representa el componente.
     *
     * @return \Illuminate\Contracts\View\View|\Closure|string
     */
    public function render()
    {
        return view('layouts.adminlte');
    }
} 