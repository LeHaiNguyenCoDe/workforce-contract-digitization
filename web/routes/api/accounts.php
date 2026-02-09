<?php

use App\Http\Controllers\Modules\Admin\AccountController;
use Illuminate\Support\Facades\Route;

/*
|--------------------------------------------------------------------------
| Account Management Routes
|--------------------------------------------------------------------------
| API routes for account management operations
*/

Route::prefix('accounts')->group(function () {
    Route::get('/', [AccountController::class, 'index']);
    Route::post('/', [AccountController::class, 'store']);
    Route::get('{id}', [AccountController::class, 'show']);
    Route::put('{id}', [AccountController::class, 'update']);
    Route::delete('{id}', [AccountController::class, 'destroy']);
    
    // Import operations
    Route::post('validate-import', [AccountController::class, 'validateImportAccount']);
    Route::post('import', [AccountController::class, 'importAccount']);
});
