<?php

namespace App\Services\Admin;

use App\Repositories\Contracts\MasterDataRepositoryInterface;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Validator;

class MasterDataService
{
    public function __construct(
        private MasterDataRepositoryInterface $masterDataRepository
    ) {}

    /**
     * Get master data by type
     */
    public function getMasterDataByType(string $type, array $filters = [])
    {
        return $this->masterDataRepository->getAllByType($type, $filters);
    }

    /**
     * Get master data item by ID
     */
    public function getMasterDataById(int $id)
    {
        return $this->masterDataRepository->findById($id);
    }

    /**
     * Create master data item
     */
    public function createMasterData(string $type, array $data)
    {
        $validator = Validator::make($data, [
            'name' => 'required|string|max:255',
            'code' => 'required|string|max:50|unique:master_data,code',
            'sort_order' => 'nullable|integer',
            'status' => 'nullable|string|in:active,inactive',
        ]);

        if ($validator->fails()) {
            throw new \Illuminate\Validation\ValidationException($validator);
        }

        return $this->masterDataRepository->create($type, $data);
    }

    /**
     * Update master data item
     */
    public function updateMasterData(int $id, array $data)
    {
        $validator = Validator::make($data, [
            'name' => 'sometimes|string|max:255',
            'code' => 'sometimes|string|max:50|unique:master_data,code,' . $id,
            'sort_order' => 'nullable|integer',
            'status' => 'nullable|string|in:active,inactive',
        ]);

        if ($validator->fails()) {
            throw new \Illuminate\Validation\ValidationException($validator);
        }

        return $this->masterDataRepository->update($id, $data);
    }

    /**
     * Delete master data item
     */
    public function deleteMasterData(int $id): bool
    {
        return $this->masterDataRepository->delete($id);
    }

    /**
     * Import master data
     */
    public function importMasterData(string $type, array $data): array
    {
        return DB::transaction(function () use ($type, $data) {
            $results = $this->masterDataRepository->import($type, $data);
            
            return [
                'success' => true,
                'type' => $type,
                'imported' => $results['success'],
                'failed' => $results['failed'],
                'errors' => $results['errors']
            ];
        });
    }

    /**
     * Get material types
     */
    public function getMaterialTypes()
    {
        return $this->masterDataRepository->getMaterialTypes();
    }

    /**
     * Get menu types
     */
    public function getMenuTypes()
    {
        return $this->masterDataRepository->getMenuTypes();
    }
}
