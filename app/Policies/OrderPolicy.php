<?php

namespace App\Policies;

use App\Models\Order;
use App\Models\User;

class OrderPolicy
{
    public function viewAny(User $user): bool { return true; }

    public function view(User $user, Order $order): bool
    {
        return $user->isAdmin() || $user->id === $order->user_id;
    }

    public function create(User $user): bool { return auth()->check(); }

    public function update(User $user, Order $order): bool
    {
        return $user->isAdmin();
    }

    public function cancel(User $user, Order $order): bool
    {
        return $user->id === $order->user_id && $order->status === Order::STATUS_PENDING;
    }

    public function delete(User $user, Order $order): bool { return $user->isAdmin(); }
    public function restore(User $user, Order $order): bool { return $user->isAdmin(); }
    public function forceDelete(User $user, Order $order): bool { return $user->isAdmin(); }
}
