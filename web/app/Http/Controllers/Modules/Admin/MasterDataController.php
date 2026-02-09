<?php

namespace App\Http\Controllers\Modules\Admin;

use App\Http\Controllers\Controller;
use App\Services\Admin\MasterDataService;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class MasterDataController extends Controller
{
    public function __construct(
        private MasterDataService $masterDataService
    ) {}

    /**
     * Get master data by type
     */
    public function index(Request $request): JsonResponse
    {
        $type = $request->input('type');
        $filters = $request->only(['search', 'status']);

        $masterData = $this->masterDataService->getMasterDataByType($type, $filters);

        return response()->json($masterData);
    }

    /**
     * Get master data item by ID
     */
    public function show(int $id): JsonResponse
    {
        $masterData = $this->masterDataService->getMasterDataById($id);
        return response()->json($masterData);
    }

    /**
     * Create master data item
     */
    public function store(Request $request): JsonResponse
    {
        try {
            $type = $request->input('type');
            $data = $request->except(['type']);
            
            $masterData = $this->masterDataService->createMasterData($type, $data);
            return response()->json($masterData, 201);
        } catch (\Illuminate\Validation\ValidationException $e) {
            return response()->json(['errors' => $e->errors()], 422);
        }
    }

    /**
     * Update master data item
     */
    public function update(Request $request, int $id): JsonResponse
    {
        try {
            $masterData = $this->masterDataService->updateMasterData($id, $request->all());
            return response()->json($masterData);
        } catch (\Illuminate\Validation\ValidationException $e) {
            return response()->json(['errors' => $e->errors()], 422);
        }
    }

    /**
     * Delete master data item
     */
    public function destroy(int $id): JsonResponse
    {
        $this->masterDataService->deleteMasterData($id);
        return response()->json(['message' => 'Master data deleted successfully']);
    }

    /**
     * Import master data
     */
    public function import(Request $request): JsonResponse
    {
        $type = $request->input('type');
        $data = $request->input('data', []);
        
        $results = $this->masterDataService->importMasterData($type, $data);
        
        return response()->json($results);
    }

    /**
     * Get material types
     */
    public function getMaterialTypes(): JsonResponse
    {
        $materialTypes = $this->masterDataService->getMaterialTypes();
        return response()->json($materialTypes);
    }

    /**
     * Get menu types
     */
    public function getMenuTypes(): JsonResponse
    {
        $menuTypes = $this->masterDataService->getMenuTypes();
        return response()->json($menuTypes);
    }
}
