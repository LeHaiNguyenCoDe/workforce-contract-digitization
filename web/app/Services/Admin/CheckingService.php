<?php

namespace App\Services\Admin;

use App\Repositories\Contracts\CheckOrderRepositoryInterface;
use Illuminate\Support\Facades\Validator;

class CheckingService
{
    public function __construct(
        private CheckOrderRepositoryInterface $checkOrderRepository
    ) {}

    /**
     * Get all check orders with filters
     */
    public function getCheckOrders(array $filters = [], int $perPage = 15)
    {
        return $this->checkOrderRepository->getAll($filters, $perPage);
    }

    /**
     * Get check order by ID
     */
    public function getCheckOrderById(int $id)
    {
        return $this->checkOrderRepository->findById($id);
    }

    /**
     * Create new check order
     */
    public function createCheckOrder(array $data)
    {
        $validator = Validator::make($data, [
            'order_id' => 'required|integer|exists:orders,id',
            'checker_id' => 'nullable|integer|exists:users,id',
            'notes' => 'nullable|string',
        ]);

        if ($validator->fails()) {
            throw new \Illuminate\Validation\ValidationException($validator);
        }

        $data['status'] = 'pending';
        $data['checker_id'] = $data['checker_id'] ?? auth()->id();

        return $this->checkOrderRepository->create($data);
    }

    /**
     * Update check order
     */
    public function updateCheckOrder(int $id, array $data)
    {
        $validator = Validator::make($data, [
            'notes' => 'nullable|string',
            'status' => 'nullable|in:pending,approved,rejected',
        ]);

        if ($validator->fails()) {
            throw new \Illuminate\Validation\ValidationException($validator);
        }

        return $this->checkOrderRepository->update($id, $data);
    }

    /**
     * Approve check order
     */
    public function approveCheckOrder(int $id, array $data = []): bool
    {
        $validator = Validator::make($data, [
            'notes' => 'nullable|string',
        ]);

        if ($validator->fails()) {
            throw new \Illuminate\Validation\ValidationException($validator);
        }

        return $this->checkOrderRepository->approve($id, $data);
    }

    /**
     * Reject check order
     */
    public function rejectCheckOrder(int $id, string $reason): bool
    {
        if (empty($reason)) {
            throw new \InvalidArgumentException('Rejection reason is required');
        }

        return $this->checkOrderRepository->reject($id, $reason);
    }

    /**
     * Get pending check orders
     */
    public function getPendingCheckOrders()
    {
        return $this->checkOrderRepository->getPending();
    }

    /**
     * Get check orders by status
     */
    public function getCheckOrdersByStatus(string $status)
    {
        if (!in_array($status, ['pending', 'approved', 'rejected'])) {
            throw new \InvalidArgumentException('Invalid status');
        }

        return $this->checkOrderRepository->getByStatus($status);
    }
}
