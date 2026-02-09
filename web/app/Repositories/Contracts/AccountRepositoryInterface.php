<?php

namespace App\Repositories\Contracts;

interface AccountRepositoryInterface
{
    /**
     * Get all accounts with pagination
     */
    public function getAll(array $filters = [], int $perPage = 15);

    /**
     * Find account by ID
     */
    public function findById(int $id);

    /**
     * Create new account
     */
    public function create(array $data);

    /**
     * Update account
     */
    public function update(int $id, array $data);

    /**
     * Delete account
     */
    public function delete(int $id): bool;

    /**
     * Import accounts from array
     */
    public function importAccounts(array $accounts): array;

    /**
     * Validate import data
     */
    public function validateImportData(array $data): array;
}
