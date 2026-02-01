<?php

use App\Http\Controllers\Api\ChatController;
use Illuminate\Support\Facades\Route;

/*
|--------------------------------------------------------------------------
| Chat Routes
|--------------------------------------------------------------------------
*/

Route::prefix('conversations')->group(function () {
    Route::get('/', [ChatController::class, 'index']);
    Route::post('private', [ChatController::class, 'startPrivateChat']);
    Route::post('group', [ChatController::class, 'createGroup']);
    Route::get('{id}', [ChatController::class, 'show']);
    Route::delete('{id}', [ChatController::class, 'deleteConversation']);
    Route::post('{id}/leave', [ChatController::class, 'leave']);

    // Messages
    Route::get('{id}/messages', [ChatController::class, 'getMessages']);
    Route::post('{id}/messages', [ChatController::class, 'sendMessage']);
    Route::post('{id}/read', [ChatController::class, 'markAsRead']);
    Route::get('{id}/attachments', [ChatController::class, 'getAttachments']);
    Route::get('{id}/search', [ChatController::class, 'search']);

    // Members
    Route::post('{id}/members', [ChatController::class, 'addMembers']);
    Route::delete('{id}/members/{userId}', [ChatController::class, 'removeMember']);

    // Settings & Blocking
    Route::put('{id}/settings', [ChatController::class, 'updateSettings']);
    Route::post('{id}/block', [ChatController::class, 'block']);
    Route::post('{id}/unblock', [ChatController::class, 'unblock']);

    // Calls (WebRTC)
    Route::post('{id}/call', [ChatController::class, 'initiateCall']);
    Route::post('{id}/signal', [ChatController::class, 'sendCallSignal']);
    Route::put('{id}/call-status', [ChatController::class, 'updateCallStatus']);
});

Route::delete('messages/{id}', [ChatController::class, 'deleteMessage']);
