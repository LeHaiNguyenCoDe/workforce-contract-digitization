<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class GuestChatSession extends Model
{
    use HasFactory;

    protected $fillable = [
        'session_token',
        'guest_name',
        'guest_contact',
        'contact_type',
        'conversation_id',
        'assigned_staff_id',
        'status',
        'last_activity_at',
    ];

    protected $casts = [
        'last_activity_at' => 'datetime',
    ];

    /**
     * Get the conversation associated with this session.
     */
    public function conversation(): BelongsTo
    {
        return $this->belongsTo(Conversation::class);
    }

    /**
     * Get the staff member assigned to this session.
     */
    public function assignedStaff(): BelongsTo
    {
        return $this->belongsTo(User::class, 'assigned_staff_id');
    }

    /**
     * Scope: Get active sessions.
     */
    public function scopeActive($query)
    {
        return $query->where('status', 'active');
    }

    /**
     * Scope: Get closed sessions.
     */
    public function scopeClosed($query)
    {
        return $query->where('status', 'closed');
    }
}
