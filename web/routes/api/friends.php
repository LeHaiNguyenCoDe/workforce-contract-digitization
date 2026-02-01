<?php

use App\Http\Controllers\Api\FriendController;
use Illuminate\Support\Facades\Route;

/*
|--------------------------------------------------------------------------
| Friends Routes
|--------------------------------------------------------------------------
*/

Route::get('/', [FriendController::class, 'index']);
Route::get('pending', [FriendController::class, 'pending']);
Route::get('sent', [FriendController::class, 'sent']);
Route::get('search', [FriendController::class, 'search']);

Route::post('request', [FriendController::class, 'sendRequest']);
Route::post('accept/{id}', [FriendController::class, 'accept']);
Route::post('reject/{id}', [FriendController::class, 'reject']);
Route::post('cancel/{id}', [FriendController::class, 'cancel']);
Route::post('block/{id}', [FriendController::class, 'block']);
Route::delete('unfriend/{id}', [FriendController::class, 'unfriend']);
