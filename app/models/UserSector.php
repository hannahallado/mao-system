<?php

class UserSector extends Model
{
    protected static string $table = 'user_sectors';
    protected static bool $timestamps = false;
    protected static array $fillable = [
        'user_id',
        'sector_id',
        'assigned_by',
        'assigned_at',
        'removed_at',
        'removal_reason',
    ];


    public static function active($userId = null): array
    {
        if ($userId === null) {
            return self::raw('SELECT * FROM ' . self::ident('user_sectors') . ' WHERE removed_at IS NULL ORDER BY assigned_at DESC');
        } else {
            return self::raw('SELECT * FROM ' . self::ident('user_sectors') . ' WHERE user_id = ? AND removed_at IS NULL ORDER BY assigned_at DESC', [$userId]);
        }
    }


    public static function removed($userId = null): array
    {
        if ($userId === null) {
            return self::raw('SELECT * FROM ' . self::ident('user_sectors') . ' WHERE removed_at IS NOT NULL ORDER BY removed_at DESC');
        } else {
            return self::raw('SELECT * FROM ' . self::ident('user_sectors') . ' WHERE user_id = ? AND removed_at IS NOT NULL ORDER BY removed_at DESC', [$userId]);
        }
    }


    public static function forUser(int $userId): array
    {
        return self::raw('SELECT * FROM ' . self::ident('user_sectors') . ' WHERE user_id = ? ORDER BY assigned_at DESC', [$userId]);
    }


    public static function scopeActive()
    {
        return function($userId = null) {
            return self::active($userId);
        };
    }


    public static function scopeRemoved()
    {
        return function($userId = null) {
            return self::removed($userId);
        };
    }


    public static function scopeForUser()
    {
        return function(int $userId) {
            return self::forUser($userId);
        };
    }


    public static function scopeForSector()
    {
        return function(int $sectorId) {
            return self::forSector($sectorId);
        };
    }


    public static function forSector(int $sectorId): array
    {
        return self::raw('SELECT * FROM ' . self::ident('user_sectors') . ' WHERE sector_id = ? AND removed_at IS NULL ORDER BY assigned_at DESC', [$sectorId]);
    }


    public function isActive(): bool
    {
        return $this['removed_at'] === null;
    }


    public function deactivate(string $reason = ''): void
    {
        self::update($this['id'], [
            'removed_at' => date('Y-m-d H:i:s'),
            'removal_reason' => $reason,
        ]);
    }


    public function user(): ?array
    {
        return User::find($this['user_id']);
    }


    public function sector(): ?array
    {
        return Sector::find($this['sector_id']);
    }


    public function assignedByUser(): ?array
    {
        if (!$this['assigned_by']) {
            return null;
        }
        return User::find($this['assigned_by']);
    }


    private static function ident(string $name): string
    {
        if (!preg_match('/^[A-Za-z_][A-Za-z0-9_]*$/', $name)) {
            throw new InvalidArgumentException("Invalid identifier: $name");
        }
        return '`' . $name . '`';
    }
}
