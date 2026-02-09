<?php

namespace App\Services\Admin;

use App\Repositories\Contracts\BusinessRepositoryInterface;
use Illuminate\Support\Facades\Validator;

class BusinessService
{
    public function __construct(
        private BusinessRepositoryInterface $businessRepository
    ) {}

    /**
     * Get all businesses with filters
     */
    public function getBusinesses(array $filters = [], int $perPage = 15)
    {
        return $this->businessRepository->getAll($filters, $perPage);
    }

    /**
     * Get business by ID
     */
    public function getBusinessById(int $id)
    {
        return $this->businessRepository->findById($id);
    }

    /**
     * Create new business
     */
    public function createBusiness(array $data)
    {
        $validator = Validator::make($data, [
            'name' => 'required|string|max:255',
            'code' => 'required|string|max:50|unique:businesses,code',
            'group_id' => 'nullable|integer|exists:groups,id',
            'managerial_department_id' => 'nullable|integer|exists:managerial_departments,id',
        ]);

        if ($validator->fails()) {
            throw new \Illuminate\Validation\ValidationException($validator);
        }

        return $this->businessRepository->create($data);
    }

    /**
     * Update business
     */
    public function updateBusiness(int $id, array $data)
    {
        $validator = Validator::make($data, [
            'name' => 'sometimes|string|max:255',
            'code' => 'sometimes|string|max:50|unique:businesses,code,' . $id,
            'group_id' => 'nullable|integer|exists:groups,id',
            'managerial_department_id' => 'nullable|integer|exists:managerial_departments,id',
        ]);

        if ($validator->fails()) {
            throw new \Illuminate\Validation\ValidationException($validator);
        }

        return $this->businessRepository->update($id, $data);
    }

    /**
     * Delete business
     */
    public function deleteBusiness(int $id): bool
    {
        return $this->businessRepository->delete($id);
    }

    /**
     * Get businesses by group
     */
    public function getBusinessesByGroup(int $groupId)
    {
        return $this->businessRepository->getByGroup($groupId);
    }

    /**
     * Get businesses by managerial department
     */
    public function getBusinessesByManagerialDepartment(int $departmentId)
    {
        return $this->businessRepository->getByManagerialDepartment($departmentId);
    }

    /**
     * Get suppliers for a business
     */
    public function getSuppliersByBusiness(int $businessId)
    {
        return $this->businessRepository->getSuppliersByBusiness($businessId);
    }

    /**
     * Assign supplier to business
     */
    public function assignSupplier(int $businessId, int $supplierId, array $data = [])
    {
        $validator = Validator::make(['business_id' => $businessId, 'supplier_id' => $supplierId], [
            'business_id' => 'required|integer|exists:businesses,id',
            'supplier_id' => 'required|integer|exists:suppliers,id',
        ]);

        if ($validator->fails()) {
            throw new \Illuminate\Validation\ValidationException($validator);
        }

        return $this->businessRepository->assignSupplier($businessId, $supplierId, $data);
    }

    /**
     * Remove supplier from business
     */
    public function removeSupplier(int $businessId, int $supplierId): bool
    {
        return $this->businessRepository->removeSupplier($businessId, $supplierId);
    }
}
