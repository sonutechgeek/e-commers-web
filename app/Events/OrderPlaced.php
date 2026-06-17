<?php

namespace App\Events;

use App\Models\Order;
use Illuminate\Foundation\Events\Dispatchable;
use Illuminate\Queue\SerializesModels;

/**
 * CONCEPT: Events decouple actions from side effects.
 * When an order is placed, fire this event.
 * Listeners (SendOrderConfirmationEmail) react to it independently.
 *
 * Usage: OrderPlaced::dispatch($order);
 */
class OrderPlaced
{
    use Dispatchable, SerializesModels;

    public function __construct(public readonly Order $order)
    {
    }
}
