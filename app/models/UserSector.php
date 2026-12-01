<?php

class UserSector extends Model
{
    protected static string $table = 'user_sectors';
    protected static bool $timestamps = false;  // Don't auto-add created_at/updated_at
    protected static array $fillable = [
        'user_id',
        'sector_id',
        'assigned_by',
        'assigned_at',
        'removed_at',
        'removal_reason',
    ];

    /**
     * Get active sector assignments only (removed_at IS NULL)
     */
    public static function active($userId = null): array
    {
        if ($userId === null) {
            return self::raw('SELECT * FROM ' . self::ident('user_sectors') . ' WHERE removed_at IS NULL ORDER BY assigned_at DESC');
        } else {
            return self::raw('SELECT * FROM ' . self::ident('user_sectors') . ' WHERE user_id = ? AND removed_at IS NULL ORDER BY assigned_at DESC', [$userId]);
        }
    }

    /**
     * Get removed/historical sector assignments
     */
    public static function removed($userId = null): array
    {
        if ($userId === null) {
            return self::raw('SELECT * FROM ' . self::ident('user_sectors') . ' WHERE removed_at IS NOT NULL ORDER BY removed_at DESC');
        } else {
            return self::raw('SELECT * FROM ' . self::ident('user_sectors') . ' WHERE user_id = ? AND removed_at IS NOT NULL ORDER BY removed_at DESC', [$userId]);
        }
    }

    /**
     * Get all assignments for a user (active and historical)
     */
    public static function forUser(int $userId): array
    {
        return self::raw('SELECT * FROM ' . self::ident('user_sectors') . ' WHERE user_id = ? ORDER BY assigned_at DESC', [$userId]);
    }

    /**
     * Scope: Get active sector assignments only (removed_at IS NULL)
     * Static method for consistency with Model scopes
     */
    public static function scopeActive()
    {
        return function($userId = null) {
            return self::active($userId);
        };
    }

    /**
     * Scope: Get removed/historical sector assignments
     * Static method for consistency with Model scopes
     */
    public static function scopeRemoved()
    {
        return function($userId = null) {
            return self::removed($userId);
        };
    }

    /**
     * Scope: Get assignments for a specific user
     * Static method for consistency with Model scopes
     */
    public static function scopeForUser()
    {
        return function(int $userId) {
            return self::forUser($userId);
        };
    }

    /**
     * Scope: Get assignments for a specific sector
     * Static method for consistency with Model scopes
     */
    public static function scopeForSector()
    {
        return function(int $sectorId) {
            return self::forSector($sectorId);
        };
    }

    /**
     * Get all users assigned to a specific sector
     */
    public static function forSector(int $sectorId): array
    {
        return self::raw('SELECT * FROM ' . self::ident('user_sectors') . ' WHERE sector_id = ? AND removed_at IS NULL ORDER BY assigned_at DESC', [$sectorId]);
    }

    /**
     * Check if assignment is currently active
     */
    public function isActive(): bool
    {
        return $this['removed_at'] === null;
    }

    /**
     * Mark assignment as removed
     */
    public function deactivate(string $reason = ''): void
    {
        self::update($this['id'], [
            'removed_at' => date('Y-m-d H:i:s'),
            'removal_reason' => $reason,
        ]);
    }

    /**
     * Get the user object for this assignment
     */
    public function user(): ?array
    {
        return User::find($this['user_id']);
    }

    /**
     * Get the sector object for this assignment
     */
    public function sector(): ?array
    {
        return Sector::find($this['sector_id']);
    }

    /**
     * Get the user who made this assignment
     */
    public function assignedByUser(): ?array
    {
        if (!$this['assigned_by']) {
            return null;
        }
        return User::find($this['assigned_by']);
    }

    /**
     * Helper to safely identify table/column names
     */
    private static function ident(string $name): string
    {
        if (!preg_match('/^[A-Za-z_][A-Za-z0-9_]*$/', $name)) {
            throw new InvalidArgumentException("Invalid identifier: $name");
        }
        return '`' . $name . '`';
    }
}
