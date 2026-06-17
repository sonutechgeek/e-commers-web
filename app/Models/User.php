<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Relations\HasMany;
use Illuminate\Database\Eloquent\Relations\HasOne;
use Illuminate\Foundation\Auth\User as Authenticatable;
use Illuminate\Notifications\Notifiable;
use Spatie\Permission\Traits\HasRoles;

/**
 * CONCEPT: Eloquent Model with Relationships, Accessors, Casts
 *
 * Relationships demonstrated:
 *  - hasOne  (Profile)          → One-to-One
 *  - hasMany (Posts, Orders)    → One-to-Many
 *  - HasRoles via Spatie        → Many-to-Many through pivot
 */
class User extends Authenticatable
{
    use HasFactory, Notifiable, HasRoles;

    protected $fillable = [
        'name', 'email', 'password', 'avatar', 'phone', 'is_active',
    ];

    protected $hidden = ['password', 'remember_token'];

    protected function casts(): array
    {
        return [
            'email_verified_at' => 'datetime',
            'password'          => 'hashed',
            'is_active'         => 'boolean',
        ];
    }

    // ─── Relationships ────────────────────────────────────────────────────────

    /** ONE-TO-ONE: User has one Profile */
    public function profile(): HasOne
    {
        return $this->hasOne(Profile::class);
    }

    /** ONE-TO-MANY: User has many Posts */
    public function posts(): HasMany
    {
        return $this->hasMany(Post::class);
    }

    /** ONE-TO-MANY: User has many Orders */
    public function orders(): HasMany
    {
        return $this->hasMany(Order::class);
    }

    /** ONE-TO-MANY: User has many Reviews */
    public function reviews(): HasMany
    {
        return $this->hasMany(Review::class);
    }

    /** ONE-TO-MANY: User has many CartItems */
    public function cartItems(): HasMany
    {
        return $this->hasMany(CartItem::class);
    }

    /** ONE-TO-MANY: User has many Comments */
    public function comments(): HasMany
    {
        return $this->hasMany(Comment::class);
    }

    /** ONE-TO-MANY: User (admin) creates Products */
    public function products(): HasMany
    {
        return $this->hasMany(Product::class);
    }

    // ─── Accessors (Laravel 10+ style) ───────────────────────────────────────

    /** Returns avatar URL or a default placeholder */
    public function getAvatarUrlAttribute(): string
    {
        return $this->avatar
            ? asset('storage/' . $this->avatar)
            : asset('images/default-avatar.png');
    }

    /** Returns formatted full name with title */
    public function getDisplayNameAttribute(): string
    {
        return ucwords($this->name);
    }

    // ─── Helpers ─────────────────────────────────────────────────────────────

    public function isAdmin(): bool
    {
        return $this->hasRole('admin');
    }

    public function getCartItemCount(): int
    {
        return $this->cartItems()->sum('quantity');
    }
}
