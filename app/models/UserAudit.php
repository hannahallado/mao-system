<?php

class UserAudit extends Model
{
    protected static string $table = 'user_audit';
    protected static bool $timestamps = false;  // Don't auto-add created_at/updated_at
    protected static array $fillable = [
        'user_id',
        'action',
        'old_values',
        'new_values',
        'actor_id',
        'reason',
        'created_at',
    ];

    /**
     * Valid action types
     */
    const ACTIONS = [
        'created' => 'User Created',
        'password_changed' => 'Password Changed',
        'sectors_assigned' => 'Sectors Assigned',
        'sectors_removed' => 'Sectors Removed',
        'deactivated' => 'User Deactivated',
        'reactivated' => 'User Reactivated',
        'email_changed' => 'Email Changed',
        'role_changed' => 'Role Changed',
    ];

    /**
     * Get human-readable label for action
     */
    public static function getActionLabel(string $action): string
    {
        return self::ACTIONS[$action] ?? ucfirst(str_replace('_', ' ', $action));
    }

    /**
     * Get audit history for a user (all actions performed ON the user)
     */
    public static function forUser(int $userId): array
    {
        return self::where(['user_id' => $userId], [], 'created_at DESC');
    }

    /**
     * Scope: Get actions performed BY a user (actor)
     * Static method for consistency with Model scopes
     */
    public static function scopeByActor()
    {
        return function(int $actorId) {
            return self::byActor($actorId);
        };
    }

    /**
     * Scope: Get audit history for a user
     * Static method for consistency with Model scopes
     */
    public static function scopeForUser()
    {
        return function(int $userId) {
            return self::forUser($userId);
        };
    }

    /**
     * Get actions performed BY a user (actor)
     */
    public static function byActor(int $actorId): array
    {
        return self::where(['actor_id' => $actorId], [], 'created_at DESC');
    }

    /**
     * Get specific action type for a user
     */
    public static function byAction(int $userId, string $action): array
    {
        return self::where([
            'user_id' => $userId,
            'action' => $action
        ], [], 'created_at DESC');
    }

    /**
     * Log a user action
     */
    public static function logAction(int $userId, string $action, int $actorId, ?array $oldValues = null, ?array $newValues = null, ?string $reason = null): int
    {
        // Ensure password hashes are never logged
        if ($oldValues) {
            unset($oldValues['password_hash']);
        }
        if ($newValues) {
            unset($newValues['password_hash']);
        }

        return self::insert([
            'user_id' => $userId,
            'action' => $action,
            'old_values' => $oldValues ? json_encode($oldValues) : null,
            'new_values' => $newValues ? json_encode($newValues) : null,
            'actor_id' => $actorId,
            'reason' => $reason,
            'created_at' => date('Y-m-d H:i:s'),
        ]);
    }

    /**
     * Get parsed old values
     */
    public function getOldValues(): ?array
    {
        return $this['old_values'] ? json_decode($this['old_values'], true) : null;
    }

    /**
     * Get parsed new values
     */
    public function getNewValues(): ?array
    {
        return $this['new_values'] ? json_decode($this['new_values'], true) : null;
    }

    /**
     * Get the user this audit entry is about
     */
    public function user(): ?array
    {
        return User::find($this['user_id']);
    }

    /**
     * Get the user who performed the action (actor)
     */
    public function actor(): ?array
    {
        return User::find($this['actor_id']);
    }

    /**
     * Format audit entry for display
     */
    public function format(): array
    {
        $user = $this->user();
        $actor = $this->actor();

        return [
            'id' => $this['id'],
            'user_id' => $this['user_id'],
            'user_name' => $user ? $user['full_name'] : 'Unknown User',
            'action' => $this['action'],
            'action_label' => self::getActionLabel($this['action']),
            'actor_id' => $this['actor_id'],
            'actor_name' => $actor ? $actor['full_name'] : 'System',
            'reason' => $this['reason'],
            'old_values' => $this->getOldValues(),
            'new_values' => $this->getNewValues(),
            'created_at' => $this['created_at'],
            'created_at_formatted' => date('M d, Y g:i A', strtotime($this['created_at'])),
        ];
    }
}
