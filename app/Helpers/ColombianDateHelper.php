<?php

namespace App\Helpers;

use Carbon\Carbon;

class ColombianDateHelper
{
    /**
     * Formatear fecha en formato colombiano (DD/MM/YYYY)
     */
    public static function formatDate($date): string
    {
        if (!$date) {
            return '';
        }
        
        if (is_string($date)) {
            $date = Carbon::parse($date);
        }
        
        return $date->toColombianDateFormat();
    }
    
    /**
     * Formatear fecha y hora en formato colombiano (DD/MM/YYYY HH:MM)
     */
    public static function formatDateTime($date): string
    {
        if (!$date) {
            return '';
        }
        
        if (is_string($date)) {
            $date = Carbon::parse($date);
        }
        
        return $date->toColombianDateTimeFormat();
    }
    
    /**
     * Formatear hora en formato colombiano (HH:MM)
     */
    public static function formatTime($date): string
    {
        if (!$date) {
            return '';
        }
        
        if (is_string($date)) {
            $date = Carbon::parse($date);
        }
        
        return $date->toColombianTimeFormat();
    }
    
    /**
     * Obtener fecha actual en zona horaria colombiana
     */
    public static function now(): Carbon
    {
        return Carbon::now('America/Bogota');
    }
    
    /**
     * Obtener fecha de hoy en zona horaria colombiana
     */
    public static function today(): Carbon
    {
        return Carbon::today('America/Bogota');
    }
    
    /**
     * Convertir fecha UTC a zona horaria colombiana
     */
    public static function toColombianTimezone($date): Carbon
    {
        if (!$date) {
            return Carbon::now('America/Bogota');
        }
        
        if (is_string($date)) {
            $date = Carbon::parse($date);
        }
        
        return $date->setTimezone('America/Bogota');
    }
    
    /**
     * Formatear fecha relativa en español (hace X tiempo)
     */
    public static function diffForHumans($date): string
    {
        if (!$date) {
            return '';
        }
        
        if (is_string($date)) {
            $date = Carbon::parse($date);
        }
        
        // Asegurar que esté en zona horaria colombiana
        $date = $date->setTimezone('America/Bogota');
        
        return $date->diffForHumans();
    }
    
    /**
     * Obtener nombre del día en español
     */
    public static function getDayName($date): string
    {
        if (!$date) {
            return '';
        }
        
        if (is_string($date)) {
            $date = Carbon::parse($date);
        }
        
        return $date->locale('es_CO')->dayName;
    }
    
    /**
     * Obtener nombre del mes en español
     */
    public static function getMonthName($date): string
    {
        if (!$date) {
            return '';
        }
        
        if (is_string($date)) {
            $date = Carbon::parse($date);
        }
        
        return $date->locale('es_CO')->monthName;
    }
    
    /**
     * Validar si una fecha está en el futuro (zona horaria colombiana)
     */
    public static function isFuture($date): bool
    {
        if (!$date) {
            return false;
        }
        
        if (is_string($date)) {
            $date = Carbon::parse($date);
        }
        
        return $date->setTimezone('America/Bogota')->isFuture();
    }
    
    /**
     * Validar si una fecha está en el pasado (zona horaria colombiana)
     */
    public static function isPast($date): bool
    {
        if (!$date) {
            return false;
        }
        
        if (is_string($date)) {
            $date = Carbon::parse($date);
        }
        
        return $date->setTimezone('America/Bogota')->isPast();
    }
    
    /**
     * Crear fecha desde formato colombiano (DD/MM/YYYY)
     */
    public static function createFromColombianFormat($dateString): ?Carbon
    {
        if (!$dateString) {
            return null;
        }
        
        try {
            return Carbon::createFromFormat('d/m/Y', $dateString, 'America/Bogota');
        } catch (\Exception $e) {
            return null;
        }
    }
    
    /**
     * Crear fecha y hora desde formato colombiano (DD/MM/YYYY HH:MM)
     */
    public static function createFromColombianDateTimeFormat($dateTimeString): ?Carbon
    {
        if (!$dateTimeString) {
            return null;
        }
        
        try {
            return Carbon::createFromFormat('d/m/Y H:i', $dateTimeString, 'America/Bogota');
        } catch (\Exception $e) {
            return null;
        }
    }
    
    /**
     * Obtener rango de fechas para filtros (inicio y fin del día en zona horaria colombiana)
     */
    public static function getDateRange($startDate, $endDate): array
    {
        $start = $startDate ? Carbon::parse($startDate)->setTimezone('America/Bogota')->startOfDay() : null;
        $end = $endDate ? Carbon::parse($endDate)->setTimezone('America/Bogota')->endOfDay() : null;

        return [$start, $end];
    }

    /**
     * Formatear número con formato colombiano (2 decimales)
     * Ejemplo: 1234.56 -> "1.234,56"
     */
    public static function formatNumber($number, $decimals = 2): string
    {
        if (!is_numeric($number)) {
            return '0,00';
        }

        return number_format($number, $decimals, ',', '.');
    }

    /**
     * Formatear moneda con formato colombiano (2 decimales)
     * Ejemplo: 1234.56 -> "$1.234,56"
     */
    public static function formatCurrency($amount, $decimals = 2): string
    {
        if (!is_numeric($amount)) {
            return '$0,00';
        }

        return '$' . number_format($amount, $decimals, ',', '.');
    }

    /**
     * Formatear porcentaje con formato colombiano
     * Ejemplo: 0.1234 -> "12,34%"
     */
    public static function formatPercentage($percentage, $decimals = 2): string
    {
        if (!is_numeric($percentage)) {
            return '0,00%';
        }

        return number_format($percentage, $decimals, ',', '.') . '%';
    }
}
