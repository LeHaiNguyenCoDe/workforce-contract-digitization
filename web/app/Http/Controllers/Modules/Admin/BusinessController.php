<?php

namespace App\Http\Controllers\Modules\Admin;

use App\Http\Controllers\Controller;
use App\Services\Admin\BusinessService;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class BusinessController extends Controller
{
    public function __construct(
        private BusinessService $businessService
    ) {}

    /**
     * Get all businesses
     */
    public function index(Request $request): JsonResponse
    {
        $filters = $request->only(['search', 'group_id', 'managerial_department_id']);
        $perPage = $request->input('per_page', 15);

        $businesses = $this->businessService->getBusinesses($filters, $perPage);

        return response()->json($businesses);
    }

    /**
     * Get business by ID
     */
    public function show(int $id): JsonResponse
    {
        $business = $this->businessService->getBusinessById($id);
        return response()->json($business);
    }

    /**
     * Create new business
     */
    public function store(Request $request): JsonResponse
    {
        try {
            $business = $this->businessService->createBusiness($request->all());
            return response()->json($business, 201);
        } catch (\Illuminate\Validation\ValidationException $e) {
            return response()->json(['errors' => $e->errors()], 422);
        }
    }

    /**
     * Update business
     */
    public function update(Request $request, int $id): JsonResponse
    {
        try {
            $business = $this->businessService->updateBusiness($id, $request->all());
            return response()->json($business);
        } catch (\Illuminate\Validation\ValidationException $e) {
            return response()->json(['errors' => $e->errors()], 422);
        }
    }

    /**
     * Delete business
     */
    public function destroy(int $id): JsonResponse
    {
        $this->businessService->deleteBusiness($id);
        return response()->json(['message' => 'Business deleted successfully']);
    }

    /**
     * Get businesses by group
     */
    public function getBusinessesByGroup(Request $request): JsonResponse
    {
        $groupId = $request->input('group_id');
        $businesses = $this->businessService->getBusinessesByGroup($groupId);
        return response()->json($businesses);
    }

    /**
     * Get businesses by managerial department
     */
    public function getBusinessesByManagerialDepartment(Request $request): JsonResponse
    {
        $departmentId = $request->input('managerial_department_id');
        $businesses = $this->businessService->getBusinessesByManagerialDepartment($departmentId);
        return response()->json($businesses);
    }

    /**
     * Get suppliers by business
     */
    public function getSuppliersByBusiness(Request $request): JsonResponse
    {
        $businessId = $request->input('business_id');
        $suppliers = $this->businessService->getSuppliersByBusiness($businessId);
        return response()->json($suppliers);
    }

    /**
     * Assign supplier to business
     */
    public function assignSupplier(Request $request): JsonResponse
    {
        try {
            $businessId = $request->input('business_id');
            $supplierId = $request->input('supplier_id');
            $data = $request->except(['business_id', 'supplier_id']);
            
            $business = $this->businessService->assignSupplier($businessId, $supplierId, $data);
            return response()->json($business);
        } catch (\Illuminate\Validation\ValidationException $e) {
            return response()->json(['errors' => $e->errors()], 422);
        }
    }

    /**
     * Remove supplier from business
     */
    public function removeSupplier(Request $request): JsonResponse
    {
        $businessId = $request->input('business_id');
        $supplierId = $request->input('supplier_id');
        
        $this->businessService->removeSupplier($businessId, $supplierId);
        return response()->json(['message' => 'Supplier removed successfully']);
    }
}
