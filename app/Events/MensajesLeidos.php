<?php

namespace App\Events;

use Illuminate\Broadcasting\Channel;
use Illuminate\Broadcasting\InteractsWithSockets;
use Illuminate\Contracts\Broadcasting\ShouldBroadcastNow;
use Illuminate\Foundation\Events\Dispatchable;
use Illuminate\Queue\SerializesModels;

class MensajesLeidos implements ShouldBroadcastNow
{
    use Dispatchable, InteractsWithSockets, SerializesModels;

    public function __construct(
        public string $remitenteOriginalCi,
        public string $lectorCi
    ) {}

    public function broadcastOn(): array
    {
        return [
            new Channel('chat.' . $this->remitenteOriginalCi),
        ];
    }

    public function broadcastAs(): string
    {
        return 'mensajes.leidos';
    }
}
