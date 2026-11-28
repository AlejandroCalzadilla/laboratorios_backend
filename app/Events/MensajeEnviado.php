<?php

namespace App\Events;

use App\Models\Chat;
use Illuminate\Broadcasting\Channel;
use Illuminate\Broadcasting\InteractsWithSockets;
use Illuminate\Contracts\Broadcasting\ShouldBroadcastNow;
use Illuminate\Foundation\Events\Dispatchable;
use Illuminate\Queue\SerializesModels;

class MensajeEnviado implements ShouldBroadcastNow
{
    use Dispatchable, InteractsWithSockets, SerializesModels;

    public function __construct(public Chat $mensaje) {}

    public function broadcastOn(): array
    {
        return [
            new Channel('chat.' . $this->mensaje->receptor_ci),
        ];
    }

    public function broadcastAs(): string
    {
        return 'mensaje.enviado';
    }

    public function broadcastWith(): array
    {
        $emisor = $this->mensaje->emisor;
        return [
            'id'             => $this->mensaje->id,
            'contenido'      => $this->mensaje->contenido,
            'fecha_envio'    => $this->mensaje->fecha_envio,
            'estado_lectura' => (bool) $this->mensaje->estado_lectura,
            'emisor_ci'      => $this->mensaje->emisor_ci,
            'receptor_ci'    => $this->mensaje->receptor_ci,
            'remitente_id'   => $this->mensaje->emisor_ci,
            'destinatario_id'=> $this->mensaje->receptor_ci,
            'remitente'      => $emisor ? [
                'ci'        => $emisor->ci,
                'id'        => $emisor->ci,
                'nombres'   => $emisor->nombres,
                'apellidos' => $emisor->apellidos,
            ] : null,
        ];
    }
}
