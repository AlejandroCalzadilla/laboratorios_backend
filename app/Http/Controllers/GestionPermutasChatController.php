<?php

namespace App\Http\Controllers;

use App\Services\GestionPermutasChatService;
use DomainException;
use Illuminate\Http\Request;

class GestionPermutasChatController
{
    public function __construct(
        private GestionPermutasChatService $service
    ) {}

    private function actorCi(Request $request, string $alt = 'usuario_id'): string
    {
        $ci = $request->header('X-Usuario-Ci')
            ?? $request->header('X-Usuario-Id')
            ?? $request->input('usuario_ci')
            ?? $request->input($alt)
            ?? $request->query('usuario_ci')
            ?? $request->query($alt);

        if (!$ci) {
            throw new DomainException('No se especificó el usuario autenticado.', 422);
        }
        return (string) $ci;
    }

    public function indexPermutas(Request $request)
    {
        try {
            $permutas = $this->service->listarPermutas($this->actorCi($request), $request->query('tipo'));
            return response()->json(['success' => true, 'data' => $permutas]);
        } catch (DomainException $e) {
            return response()->json(['success' => false, 'message' => $e->getMessage()], $e->getCode() ?: 403);
        }
    }

    public function misHorarios(Request $request)
    {
        try {
            $horarios = $this->service->listarHorariosUsuario($this->actorCi($request), $request->query('fecha_ausencia'));
            return response()->json(['success' => true, 'data' => $horarios]);
        } catch (DomainException $e) {
            return response()->json(['success' => false, 'message' => $e->getMessage()], 403);
        }
    }

    public function auxiliaresDisponibles(Request $request)
    {
        try {
            $lista = $this->service->listarAuxiliaresDisponibles($this->actorCi($request));
            return response()->json(['success' => true, 'data' => $lista]);
        } catch (DomainException $e) {
            return response()->json(['success' => false, 'message' => $e->getMessage()], 403);
        }
    }

    public function storePermuta(Request $request)
    {
        $v = $request->validate([
            'fecha_permuta'      => 'required|date',
            'motivo'             => 'nullable|string|max:500',
            'horario_origen_id'  => 'required|integer|exists:horario_auxiliares,id',
            'horario_destino_id' => 'required|integer|exists:horario_auxiliares,id|different:horario_origen_id',
        ]);

        try {
            $p = $this->service->solicitarPermuta($this->actorCi($request), $v);
            return response()->json(['success' => true, 'message' => 'Solicitud de permuta enviada.', 'data' => $p], 201);
        } catch (DomainException $e) {
            return response()->json(['success' => false, 'message' => $e->getMessage()], $e->getCode() ?: 422);
        }
    }

    public function responderPermuta(Request $request, int $id)
    {
        $v = $request->validate(['estado' => 'required|in:ACEPTADA,RECHAZADA']);
        try {
            $p = $this->service->responderPermuta($id, $this->actorCi($request), $v['estado']);
            return response()->json(['success' => true, 'message' => 'Permuta actualizada.', 'data' => $p]);
        } catch (DomainException $e) {
            return response()->json(['success' => false, 'message' => $e->getMessage()], $e->getCode() ?: 422);
        }
    }

    public function bandejaChat(Request $request)
    {
        try {
            return response()->json(['success' => true, 'data' => $this->service->obtenerBandeja($this->actorCi($request))]);
        } catch (DomainException $e) {
            return response()->json(['success' => false, 'message' => $e->getMessage()], 403);
        }
    }

    public function conversacionChat(Request $request, string $contactoCi)
    {
        try {
            $msgs = $this->service->abrirConversacion($this->actorCi($request), $contactoCi);
            return response()->json(['success' => true, 'data' => $msgs]);
        } catch (DomainException $e) {
            return response()->json(['success' => false, 'message' => $e->getMessage()], 403);
        }
    }

    public function enviarMensaje(Request $request)
    {
        $v = $request->validate([
            'receptor_ci'     => 'required_without:destinatario_id|string|exists:Usuario,ci',
            'destinatario_id' => 'required_without:receptor_ci|string|exists:Usuario,ci',
            'contenido'       => 'required|string|max:2000',
        ]);

        try {
            $dest = (string) ($v['receptor_ci'] ?? $v['destinatario_id']);
            $msg = $this->service->enviarMensaje($this->actorCi($request, 'remitente_id'), $dest, $v['contenido']);
            return response()->json(['success' => true, 'message' => 'Mensaje enviado.', 'data' => $msg], 201);
        } catch (DomainException $e) {
            return response()->json(['success' => false, 'message' => $e->getMessage()], 422);
        }
    }

    public function marcarLeido(Request $request, string $contactoCi)
    {
        $this->service->marcarLeido($this->actorCi($request), $contactoCi);
        return response()->json(['success' => true, 'message' => 'Mensajes marcados como leídos.']);
    }
}
