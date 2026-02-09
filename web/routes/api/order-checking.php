<?php

use App\Http\Controllers\Modules\Admin\CheckingController;
use Illuminate\Support\Facades\Route;

/*
|--------------------------------------------------------------------------
| Order Checking Routes
|--------------------------------------------------------------------------
| API routes for order checking and approval workflow
*/

Route::prefix('order-checking')->group(function () {
    Route::get('/', [CheckingController::class, 'index']);
    Route::post('/', [CheckingController::class, 'store']);
    Route::get('{id}', [CheckingController::class, 'show']);
    Route::put('{id}', [CheckingController::class, 'update']);
    
    // Approval workflow
    Route::post('{id}/approve', [CheckingController::class, 'approve']);
    Route::post('{id}/reject', [CheckingController::class, 'reject']);
    Route::get('pending', [CheckingController::class, 'getPending']);
    Route::post('by-status', [CheckingController::class, 'getByStatus']);
});
