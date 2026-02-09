<?php

namespace App\Repositories;

use App\Models\Account;
use App\Repositories\Contracts\AccountRepositoryInterface;
use Illuminate\Database\Eloquent\ModelNotFoundException;

class AccountRepository implements AccountRepositoryInterface
{
    public function getAll(array $filters = [], int $perPage = 15)
    {
        $query = Account::query();

        if (!empty($filters['search'])) {
            $query->where(function ($q) use ($filters) {
                $q->where('name', 'like', "%{$filters['search']}%")
                    ->orWhere('email', 'like', "%{$filters['search']}%")
                    ->orWhere('code', 'like', "%{$filters['search']}%");
            });
        }

        if (!empty($filters['status'])) {
            $query->where('status', $filters['status']);
        }

        if (!empty($filters['type'])) {
            $query->where('type', $filters['type']);
        }

        return $query->orderBy('created_at', 'desc')->paginate($perPage);
    }

    public function findById(int $id)
    {
        return Account::findOrFail($id);
    }

    public function create(array $data)
    {
        return Account::create($data);
    }

    public function update(int $id, array $data)
    {
        $account = $this->findById($id);
        $account->update($data);
        return $account->fresh();
    }

    public function delete(int $id): bool
    {
        $account = $this->findById($id);
        return $account->delete();
    }

    public function importAccounts(array $accounts): array
    {
        $results = ['success' => 0, 'failed' => 0, 'errors' => []];

        foreach ($accounts as $index => $accountData) {
            try {
                $this->create($accountData);
                $results['success']++;
            } catch (\Exception $e) {
                $results['failed']++;
                $results['errors'][] = [
                    'row' => $index + 1,
                    'message' => $e->getMessage(),
                    'data' => $accountData
                ];
            }
        }

        return $results;
    }

    public function validateImportData(array $data): array
    {
        $errors = [];

        foreach ($data as $index => $row) {
            $rowErrors = [];

            if (empty($row['name'])) {
                $rowErrors[] = 'Name is required';
            }

            if (empty($row['email'])) {
                $rowErrors[] = 'Email is required';
            } elseif (!filter_var($row['email'], FILTER_VALIDATE_EMAIL)) {
                $rowErrors[] = 'Invalid email format';
            }

            if (!empty($rowErrors)) {
                $errors[$index + 1] = $rowErrors;
            }
        }

        return $errors;
    }
}
