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

        // Macro para respuestas de error
        Response::macro('apiError', function ($message = 'Ocurrió un error', $errores = null,$status = 500) {
            return Response::json([
                'success' => false,
                'message' => $message,
                'errores' => $errores
            ], $status);
        });
    }
}