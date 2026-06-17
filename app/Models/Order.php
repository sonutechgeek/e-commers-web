<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Builder;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;
use Illuminate\Support\Str;

/**
 * CONCEPT: Complex relationships - Order belongsTo User and Coupon
 * CONCEPT: Auto-generating order numbers via boot
 * CONCEPT: Status constants + scope filtering
 */
class Order extends Model
{
    use HasFactory;

    const STATUS_PENDING    = 'pending';
    const STATUS_PROCESSING = 'processing';
    const STATUS_SHIPPED    = 'shipped';
    const STATUS_DELIVERED  = 'delivered';
    const STATUS_CANCELLED  = 'cancelled';

    protected $fillable = [
        'order_number', 'user_id', 'coupon_id', 'status',
        'subtotal', 'discount_amount', 'shipping_amount', 'total_amount',
        'shipping_address', 'payment_method', 'payment_status',
        'transaction_id', 'notes',
    ];

    protected function casts(): array
    {
        return [
            'shipping_address' => 'array',
            'subtotal'         => 'decimal:2',
            'discount_amount'  => 'decimal:2',
            'shipping_amount'  => 'decimal:2',
            'total_amount'     => 'decimal:2',
        ];
    }

    protected static function boot(): void
    {
        parent::boot();
        static::creating(function (Order $order) {
            $order->order_number = 'ORD-' . strtoupper(Str::random(10));
        });
    }

    // ─── Relationships ────────────────────────────────────────────────────────

    public function user(): BelongsTo
    {
        return $this->belongsTo(User::class);
    }

    public function coupon(): BelongsTo
    {
        return $this->belongsTo(Coupon::class);
    }

    public function items(): HasMany
    {
        return $this->hasMany(OrderItem::class);
    }

    // ─── Scopes ───────────────────────────────────────────────────────────────

    public function scopeByStatus(Builder $query, string $status): Builder
    {
        return $query->where('status', $status);
    }

    public function scopePaid(Builder $query): Builder
    {
        return $query->where('payment_status', 'paid');
    }

    // ─── Accessors ────────────────────────────────────────────────────────────

    public function getStatusBadgeClassAttribute(): string
    {
        return match($this->status) {
            'pending'    => 'badge bg-warning',
            'processing' => 'badge bg-info',
            'shipped'    => 'badge bg-primary',
            'delivered'  => 'badge bg-success',
            'cancelled'  => 'badge bg-danger',
            default      => 'badge bg-secondary',
        };
    }

    public function getItemCountAttribute(): int
    {
        return $this->items()->sum('quantity');
    }

    public static function getStatuses(): array
    {
        return [
            self::STATUS_PENDING    => 'Pending',
            self::STATUS_PROCESSING => 'Processing',
            self::STATUS_SHIPPED    => 'Shipped',
            self::STATUS_DELIVERED  => 'Delivered',
            self::STATUS_CANCELLED  => 'Cancelled',
        ];
    }
}
