<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

/**
 * CONCEPT: One-to-One Inverse Relationship
 * Profile belongsTo User
 * CONCEPT: JSON casting for structured data
 */
class Profile extends Model
{
    protected $fillable = [
        'user_id', 'bio', 'address', 'city', 'country',
        'date_of_birth', 'website', 'social_links',
    ];

    protected function casts(): array
    {
        return [
            'social_links'  => 'array',  // JSON column → PHP array automatically
            'date_of_birth' => 'date',
        ];
    }

    // ─── Relationships ────────────────────────────────────────────────────────

    /** Inverse One-to-One */
    public function user(): BelongsTo
    {
        return $this->belongsTo(User::class);
    }

    // ─── Accessors ────────────────────────────────────────────────────────────

    public function getAgeAttribute(): ?int
    {
        return $this->date_of_birth?->age;
    }
}
