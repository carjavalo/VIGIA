<?php

namespace App\Services;

use Carbon\Carbon;

class DateTimeService
{
    /**
     * Formatea una fecha según el formato español colombiano.
     * 
     * @param mixed $date La fecha a formatear (string, timestamp, Carbon)
     * @param string $format El formato de salida
     * @return string La fecha formateada
     */
    public static function formatDate($date, $format = 'd/m/Y')
    {
        if (empty($date)) {
            return 'N/A';
        }
        
        $carbon = self::carbonize($date);
        
        return $carbon->format($format);
    }
    
    /**
     * Formatea una fecha y hora según el formato español colombiano.
     * 
     * @param mixed $date La fecha a formatear (string, timestamp, Carbon)
     * @param string $format El formato de salida
     * @return string La fecha y hora formateada
     */
    public static function formatDateTime($date, $format = 'd/m/Y h:i A')
    {
        if (empty($date)) {
            return 'N/A';
        }
        
        $carbon = self::carbonize($date);
        
        return $carbon->format($format);
    }
    
    /**
     * Formatea una hora según el formato español colombiano.
     * 
     * @param mixed $date La fecha a formatear (string, timestamp, Carbon)
     * @param string $format El formato de salida
     * @return string La hora formateada
     */
    public static function formatTime($date, $format = 'h:i A')
    {
        if (empty($date)) {
            return 'N/A';
        }
        
        $carbon = self::carbonize($date);
        
        return $carbon->format($format);
    }
    
    /**
     * Convierte una fecha en una instancia de Carbon.
     * 
     * @param mixed $date La fecha a convertir
     * @return Carbon La instancia de Carbon
     */
    private static function carbonize($date)
    {
        if ($date instanceof Carbon) {
            return $date;
        }
        
        // Si es una fecha en formato de base de datos
        if (is_string($date)) {
            return Carbon::parse($date);
        }
        
        // Si es un timestamp
        if (is_numeric($date)) {
            return Carbon::createFromTimestamp($date);
        }
        
        // Si es un objeto que puede convertirse a string
        return Carbon::parse((string) $date);
    }
    
    /**
     * Nombres de los meses en español.
     * 
     * @return array Lista de meses en español
     */
    public static function getSpanishMonths()
    {
        return [
            'Enero', 'Febrero', 'Marzo', 'Abril', 'Mayo', 'Junio',
            'Julio', 'Agosto', 'Septiembre', 'Octubre', 'Noviembre', 'Diciembre'
        ];
    }
    
    /**
     * Nombres cortos de los meses en español.
     * 
     * @return array Lista de meses cortos en español
     */
    public static function getSpanishShortMonths()
    {
        return [
            'Ene', 'Feb', 'Mar', 'Abr', 'May', 'Jun',
            'Jul', 'Ago', 'Sep', 'Oct', 'Nov', 'Dic'
        ];
    }
    
    /**
     * Nombres de los días de la semana en español.
     * 
     * @return array Lista de días en español
     */
    public static function getSpanishDays()
    {
        return [
            'Domingo', 'Lunes', 'Martes', 'Miércoles', 
            'Jueves', 'Viernes', 'Sábado'
        ];
    }
    
    /**
     * Nombres cortos de los días de la semana en español.
     * 
     * @return array Lista de días cortos en español
     */
    public static function getSpanishShortDays()
    {
        return ['Dom', 'Lun', 'Mar', 'Mié', 'Jue', 'Vie', 'Sáb'];
    }
} 