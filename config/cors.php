<?php

return [

    /*
    |--------------------------------------------------------------------------
    | Cross-Origin Resource Sharing (CORS) Configuration
    |--------------------------------------------------------------------------
    */

    'paths' => ['api/*', 'sanctum/csrf-cookie'],

    'allowed_methods' => ['*'],

    'allowed_origins' => ['*'],

    'allowed_origins_patterns' => [
        '#.*\.ngrok-free\.app$#',
        '#.*\.ngrok\.app$#',
        '#.*\.ngrok\.io$#',
    ],

    'allowed_headers' => [
        '*',
        'ngrok-skip-browser-warning',
        'Authorization',
        'Content-Type',
        'X-Requested-With',
        'Accept',
        'X-Usuario-Ci',
        'X-Usuario-Id',
        'X-Evento',
    ],

    'exposed_headers' => ['*'],

    'max_age' => 86400,

    'supports_credentials' => false,

];