<?php

namespace App\Notifications;

use App\Models\Order;
use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Notifications\Messages\MailMessage;
use Illuminate\Notifications\Notification;

/**
 * CONCEPT: Notifications - multi-channel (mail, database, SMS, etc.)
 * Sent via: $user->notify(new OrderPlacedNotification($order));
 * or:       Notification::send($users, new OrderPlacedNotification($order));
 */
class OrderPlacedNotification extends Notification implements ShouldQueue
{
    use Queueable;

    public function __construct(public readonly Order $order)
    {
    }

    public function via(object $notifiable): array
    {
        return ['mail', 'database'];
    }

    public function toMail(object $notifiable): MailMessage
    {
        return (new MailMessage)
            ->subject("Order Confirmed: #{$this->order->order_number}")
            ->greeting("Hello {$notifiable->name}!")
            ->line("Your order **#{$this->order->order_number}** has been placed successfully.")
            ->line("**Total Amount:** ₹{$this->order->total_amount}")
            ->line("**Payment Method:** {$this->order->payment_method}")
            ->action('View Order', route('user.orders.show', $this->order))
            ->line('Thank you for shopping with LaravelMaster!');
    }

    public function toArray(object $notifiable): array
    {
        return [
            'order_id'     => $this->order->id,
            'order_number' => $this->order->order_number,
            'total_amount' => $this->order->total_amount,
            'message'      => "Your order #{$this->order->order_number} has been placed.",
        ];
    }
}
