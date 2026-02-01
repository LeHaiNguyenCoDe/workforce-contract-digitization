<?php

namespace App\Services;

use App\Exceptions\BusinessLogicException;
use App\Exceptions\NotFoundException;
use App\Models\Cart;
use App\Models\CartItem;
use App\Models\Order;
use App\Models\OrderItem;
use App\Repositories\Contracts\OrderRepositoryInterface;
use Illuminate\Contracts\Pagination\LengthAwarePaginator;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Str;

class OrderService
{
    public function __construct(
        private OrderRepositoryInterface $orderRepository
    ) {
    }

    /**
     * Get orders by user
     *
     * @param  int|null  $userId
     * @param  int  $perPage
     * @return LengthAwarePaginator
     */
    public function getByUserId(?int $userId, int $perPage = 10): LengthAwarePaginator
    {
        return $this->orderRepository->getByUserId($userId, $perPage);
    }

    /**
     * Get order details
     *
     * @param  int  $id
     * @return Order
     * @throws NotFoundException
     */
    public function getById(int $id): Order
    {
        $order = $this->orderRepository->findById($id);

        if (!$order) {
            throw new NotFoundException("Order with ID {$id} not found");
        }

        $order->load('items.product');

        return $order;
    }

    /**
     * Create order from cart
     *
     * @param  array  $data
     * @param  Cart|null  $cart
     * @param  int|null  $userId
     * @return Order
     * @throws BusinessLogicException
     */
    public function createFromCart(array $data, ?Cart $cart, ?int $userId): Order
    {
        if (!$cart || $cart->items->isEmpty()) {
            throw new BusinessLogicException('Cart is empty');
        }

        $order = null;

        DB::transaction(function () use (&$order, $cart, $data, $userId) {
            $total = $this->calculateCartTotal($cart);

            $order = $this->orderRepository->create([
                'user_id' => $userId,
                'code' => Str::upper(Str::random(8)),
                'full_name' => $data['full_name'],
                'phone' => $data['phone'],
                'email' => $data['email'] ?? null,
                'address_line' => $data['address_line'],
                'ward' => $data['ward'] ?? null,
                'district' => $data['district'] ?? null,
                'province' => $data['province'] ?? null,
                'payment_method' => $data['payment_method'],
                'status' => Order::STATUS_PENDING,
                'total_amount' => $total, // Use total directly
                'note' => $data['note'] ?? null,
            ]);

            $this->createOrderItems($order, $cart);

            $cart->items()->delete();
        });

        return $this->orderRepository->findById($order->id)->load('items.product');
    }

    /**
     * Calculate cart total
     *
     * @param  Cart  $cart
     * @return int
     */
    private function calculateCartTotal(Cart $cart): int
    {
        $total = 0;
        foreach ($cart->items as $item) {
            $total += $item->qty * $item->price;
        }
        return $total;
    }

    /**
     * Create order items from cart items
     *
     * @param  Order  $order
     * @param  Cart  $cart
     * @return void
     */
    private function createOrderItems(Order $order, Cart $cart): void
    {
        foreach ($cart->items as $item) {
            OrderItem::create([
                'order_id' => $order->id,
                'product_id' => $item->product_id,
                'product_variant_id' => $item->product_variant_id,
                'qty' => $item->qty,
                'price' => $item->price,
                'subtotal' => $item->qty * $item->price,
            ]);
        }
    }

    /**
     * Resolve cart from request
     *
     * @param  Request  $request
     * @return Cart|null
     */
    public function resolveCart(Request $request): ?Cart
    {
        $user = Auth::user();

        if ($user) {
            return Cart::with('items.product')->where('user_id', $user->id)->first();
        }

        $sessionId = $request->session()->getId();
        return Cart::with('items.product')->where('session_id', $sessionId)->first();
    }
}

