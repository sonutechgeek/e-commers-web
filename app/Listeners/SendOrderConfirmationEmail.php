<?php

namespace App\Listeners;

use App\Events\OrderPlaced;
use App\Notifications\OrderPlacedNotification;
use Illuminate\Contracts\Queue\ShouldQueue;

/**
 * CONCEPT: Queued Listener - runs asynchronously via queue worker
 * ShouldQueue makes this run in background, not blocking the HTTP response
 *
 * To process: php artisan queue:work
 */
class SendOrderConfirmationEmail implements ShouldQueue
{
    public string $queue = 'notifications';

    public function handle(OrderPlaced $event): void
    {
        $event->order->user->notify(
            new OrderPlacedNotification($event->order)
        );
    }
}
