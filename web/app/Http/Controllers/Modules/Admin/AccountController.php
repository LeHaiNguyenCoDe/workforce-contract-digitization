<?php

namespace App\Http\Controllers\Modules\Admin;

use App\Http\Controllers\Controller;
use App\Services\Admin\AccountService;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class AccountController extends Controller
{
    public function __construct(
        private AccountService $accountService
    ) {}

    /**
     * Get all accounts
     */
    public function index(Request $request): JsonResponse
    {
        $filters = $request->only(['search', 'status', 'type']);
        $perPage = $request->input('per_page', 15);

        $accounts = $this->accountService->getAccounts($filters, $perPage);

        return response()->json($accounts);
    }

    /**
     * Get account by ID
     */
    public function show(int $id): JsonResponse
    {
        $account = $this->accountService->getAccountById($id);
        return response()->json($account);
    }

    /**
     * Create new account
     */
    public function store(Request $request): JsonResponse
    {
        try {
            $account = $this->accountService->createAccount($request->all());
            return response()->json($account, 201);
        } catch (\Illuminate\Validation\ValidationException $e) {
            return response()->json(['errors' => $e->errors()], 422);
        }
    }

    /**
     * Update account
     */
    public function update(Request $request, int $id): JsonResponse
    {
        try {
            $account = $this->accountService->updateAccount($id, $request->all());
            return response()->json($account);
        } catch (\Illuminate\Validation\ValidationException $e) {
            return response()->json(['errors' => $e->errors()], 422);
        }
    }

    /**
     * Delete account
     */
    public function destroy(int $id): JsonResponse
    {
        $this->accountService->deleteAccount($id);
        return response()->json(['message' => 'Account deleted successfully']);
    }

    /**
     * Validate import data
     */
    public function validateImportAccount(Request $request): JsonResponse
    {
        $data = $request->input('data', []);
        $errors = $this->accountService->validateImportData($data);

        if (!empty($errors)) {
            return response()->json([
                'valid' => false,
                'errors' => $errors
            ], 422);
        }

        return response()->json(['valid' => true]);
    }

    /**
     * Import accounts
     */
    public function importAccount(Request $request): JsonResponse
    {
        $data = $request->input('data', []);
        $results = $this->accountService->importAccounts($data);

        return response()->json($results);
    }
}
