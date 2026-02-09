<?php

namespace App\Http\Controllers\Modules\Admin;

use App\Http\Controllers\Controller;
use App\Services\Admin\CheckingService;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class CheckingController extends Controller
{
    public function __construct(
        private CheckingService $checkingService
    ) {}

    /**
     * Get all check orders
     */
    public function index(Request $request): JsonResponse
    {
        $filters = $request->only(['status', 'order_id', 'checker_id', 'date_from', 'date_to']);
        $perPage = $request->input('per_page', 15);

        $checkOrders = $this->checkingService->getCheckOrders($filters, $perPage);

        return response()->json($checkOrders);
    }

    /**
     * Get check order by ID
     */
    public function show(int $id): JsonResponse
    {
        $checkOrder = $this->checkingService->getCheckOrderById($id);
        return response()->json($checkOrder);
    }

    /**
     * Create new check order
     */
    public function store(Request $request): JsonResponse
    {
        try {
            $checkOrder = $this->checkingService->createCheckOrder($request->all());
            return response()->json($checkOrder, 201);
        } catch (\Illuminate\Validation\ValidationException $e) {
            return response()->json(['errors' => $e->errors()], 422);
        }
    }

    /**
     * Update check order
     */
    public function update(Request $request, int $id): JsonResponse
    {
        try {
            $checkOrder = $this->checkingService->updateCheckOrder($id, $request->all());
            return response()->json($checkOrder);
        } catch (\Illuminate\Validation\ValidationException $e) {
            return response()->json(['errors' => $e->errors()], 422);
        }
    }

    /**
     * Approve check order
     */
    public function approve(Request $request, int $id): JsonResponse
    {
        try {
            $this->checkingService->approveCheckOrder($id, $request->only(['notes']));
            return response()->json(['message' => 'Check order approved successfully']);
        } catch (\Illuminate\Validation\ValidationException $e) {
            return response()->json(['errors' => $e->errors()], 422);
        }
    }

    /**
     * Reject check order
     */
    public function reject(Request $request, int $id): JsonResponse
    {
        $reason = $request->input('reason');
        
        if (empty($reason)) {
            return response()->json(['errors' => ['reason' => ['Rejection reason is required']]], 422);
        }

        $this->checkingService->rejectCheckOrder($id, $reason);
        return response()->json(['message' => 'Check order rejected successfully']);
    }

    /**
     * Get pending check orders
     */
    public function getPending(): JsonResponse
    {
        $pendingOrders = $this->checkingService->getPendingCheckOrders();
        return response()->json($pendingOrders);
    }

    /**
     * Get check orders by status
     */
    public function getByStatus(Request $request): JsonResponse
    {
        $status = $request->input('status');
        
        try {
            $checkOrders = $this->checkingService->getCheckOrdersByStatus($status);
            return response()->json($checkOrders);
        } catch (\InvalidArgumentException $e) {
            return response()->json(['error' => $e->getMessage()], 400);
        }
    }
}
