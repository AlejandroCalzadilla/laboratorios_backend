<?php

namespace App\Providers;

use Illuminate\Support\ServiceProvider;
use Illuminate\Support\Facades\Response;

class AppServiceProvider extends ServiceProvider
{
    public function register(): void
    {
        //
    }

    public function boot(): void
    {
        // Macro para respuestas exitosas
        Response::macro('apiSuccess', function ($data = null,$message = 'Operación exitosa', $status = 200) {
            return Response::json([
                'success' => true,
                'message' => $message,
                'data'    => $data
            ], $status);
        });

        // Macro para respuestas de error (sanitiza mensajes técnicos de SQL/PostgreSQL)
        Response::macro('apiError', function ($message = 'Ocurrió un error', $errores = null, $status = 500) {
            $texto = (string) ($message ?? '');
            if (preg_match('/SQLSTATE\[|Connection:\s*pgsql|duplicate key|foreign key|exclusion constraint|check constraint/i', $texto)) {
                if (str_contains($texto, 'idx_periodo_gestion_semestre')) {
                    $texto = 'Ya existe un período registrado para esa gestión y semestre.';
                } elseif (str_contains($texto, '23505') || stripos($texto, 'duplicate key') !== false) {
                    $texto = 'Ya existe un registro con los mismos datos. Verifica que no esté duplicado.';
                } elseif (str_contains($texto, '23503') || stripos($texto, 'foreign key') !== false) {
                    $texto = 'No se puede completar la operación porque el registro está vinculado a otros datos del sistema.';
                } elseif (str_contains($texto, '23P01') || stripos($texto, 'exclusion') !== false) {
                    $texto = 'Existe un conflicto de horario con otro registro activo.';
                } elseif (str_contains($texto, '23514') || stripos($texto, 'check constraint') !== false) {
                    $texto = 'Los datos enviados no cumplen las reglas de validación permitidas.';
                } else {
                    $texto = 'Ocurrió un error al procesar la solicitud. Intenta nuevamente.';
                }
            }

            return Response::json([
                'success' => false,
                'message' => $texto,
                'errores' => $errores
            ], $status);
        });
    }
}