<?php

use App\Http\Controllers\Api\NotificationController;
use Illuminate\Support\Facades\Route;

/*
|--------------------------------------------------------------------------
| Notification Routes
|--------------------------------------------------------------------------
*/

Route::get('/', [NotificationController::class, 'index']);
Route::get('/unread-count', [NotificationController::class, 'unreadCount']);
Route::post('/mark-as-read/{id}', [NotificationController::class, 'markAsRead']);
Route::post('/mark-all-as-read', [NotificationController::class, 'markAllAsRead']);
Route::delete('/{id}', [NotificationController::class, 'destroy']);
Route::delete('/', [NotificationController::class, 'destroyAll']);
