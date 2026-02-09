<?php

namespace App\Services\Admin;

use App\Repositories\Contracts\AccountRepositoryInterface;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Validator;

class AccountService
{
    public function __construct(
        private AccountRepositoryInterface $accountRepository
    ) {}

    /**
     * Get all accounts with filters
     */
    public function getAccounts(array $filters = [], int $perPage = 15)
    {
        return $this->accountRepository->getAll($filters, $perPage);
    }

    /**
     * Get account by ID
     */
    public function getAccountById(int $id)
    {
        return $this->accountRepository->findById($id);
    }

    /**
     * Create new account
     */
    public function createAccount(array $data)
    {
        $validator = Validator::make($data, [
            'name' => 'required|string|max:255',
            'email' => 'required|email|unique:accounts,email',
            'code' => 'nullable|string|max:50|unique:accounts,code',
            'type' => 'required|string|in:admin,user,manager',
            'status' => 'nullable|string|in:active,inactive',
        ]);

        if ($validator->fails()) {
            throw new \Illuminate\Validation\ValidationException($validator);
        }

        return $this->accountRepository->create($data);
    }

    /**
     * Update account
     */
    public function updateAccount(int $id, array $data)
    {
        $validator = Validator::make($data, [
            'name' => 'sometimes|string|max:255',
            'email' => 'sometimes|email|unique:accounts,email,' . $id,
            'code' => 'nullable|string|max:50|unique:accounts,code,' . $id,
            'type' => 'sometimes|string|in:admin,user,manager',
            'status' => 'nullable|string|in:active,inactive',
        ]);

        if ($validator->fails()) {
            throw new \Illuminate\Validation\ValidationException($validator);
        }

        return $this->accountRepository->update($id, $data);
    }

    /**
     * Delete account
     */
    public function deleteAccount(int $id): bool
    {
        return $this->accountRepository->delete($id);
    }

    /**
     * Import accounts from array
     */
    public function importAccounts(array $accounts): array
    {
        // Validate import data first
        $validationErrors = $this->accountRepository->validateImportData($accounts);
        
        if (!empty($validationErrors)) {
            return [
                'success' => false,
                'errors' => $validationErrors,
                'message' => 'Validation failed for some rows'
            ];
        }

        // Perform import in transaction
        return DB::transaction(function () use ($accounts) {
            $results = $this->accountRepository->importAccounts($accounts);
            
            return [
                'success' => true,
                'imported' => $results['success'],
                'failed' => $results['failed'],
                'errors' => $results['errors']
            ];
        });
    }

    /**
     * Validate import data
     */
    public function validateImportData(array $data): array
    {
        return $this->accountRepository->validateImportData($data);
    }
}
