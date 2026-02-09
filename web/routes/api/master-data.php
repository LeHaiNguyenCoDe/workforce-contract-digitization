<?php

use App\Http\Controllers\Modules\Admin\MasterDataController;
use Illuminate\Support\Facades\Route;

/*
|--------------------------------------------------------------------------
| Master Data Routes
|--------------------------------------------------------------------------
| API routes for master data management (materials, menu types, etc.)
*/

Route::prefix('master-data')->group(function () {
    Route::get('/', [MasterDataController::class, 'index']);
    Route::post('/', [MasterDataController::class, 'store']);
    Route::get('{id}', [MasterDataController::class, 'show']);
    Route::put('{id}', [MasterDataController::class, 'update']);
    Route::delete('{id}', [MasterDataController::class, 'destroy']);
    
    // Import operations
    Route::post('import', [MasterDataController::class, 'import']);
    
    // Type-specific endpoints
    Route::get('material-types', [MasterDataController::class, 'getMaterialTypes']);
    Route::get('menu-types', [MasterDataController::class, 'getMenuTypes']);
});
