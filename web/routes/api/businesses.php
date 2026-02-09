<?php

use App\Http\Controllers\Modules\Admin\BusinessController;
use Illuminate\Support\Facades\Route;

/*
|--------------------------------------------------------------------------
| Business Management Routes
|--------------------------------------------------------------------------
| API routes for business unit management and relationships
*/

Route::prefix('businesses')->group(function () {
    Route::get('/', [BusinessController::class, 'index']);
    Route::post('/', [BusinessController::class, 'store']);
    Route::get('{id}', [BusinessController::class, 'show']);
    Route::put('{id}', [BusinessController::class, 'update']);
    Route::delete('{id}', [BusinessController::class, 'destroy']);
    
    // Relationship operations
    Route::post('by-group', [BusinessController::class, 'getBusinessesByGroup']);
    Route::post('by-department', [BusinessController::class, 'getBusinessesByManagerialDepartment']);
    Route::post('suppliers', [BusinessController::class, 'getSuppliersByBusiness']);
    Route::post('assign-supplier', [BusinessController::class, 'assignSupplier']);
    Route::post('remove-supplier', [BusinessController::class, 'removeSupplier']);
});
