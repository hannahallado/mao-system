<?php
class User extends Model
{
    protected static string $table = 'users';
    protected static array $fillable = [
        'full_name', 'username', 'email', 'password_hash', 'password_status', 'role', 'sector', 'is_active', 'last_login_at',
        'deactivation_reason', 'deactivated_at', 'deactivated_by',
    ];

    /**
     * Get all sector assignments for this user (active only)
     */
    public function userSectors(): array
    {
        return UserSector::where(['user_id' => $this->id, 'removed_at' => null]);
    }

    /**
     * Get all sector assignments and history for this user
     */
    public function userSectorsHistory(): array
    {
        return UserSector::where(['user_id' => $this->id]);
    }

    /**
     * Get all audit logs for actions performed on this user
     */
    public function auditLogs(): array
    {
        return UserAudit::where(['user_id' => $this->id], 'created_at DESC');
    }

    /**
     * Get all audit logs where this user was the actor
     */
    public function actedOnAudits(): array
    {
        return UserAudit::where(['actor_id' => $this->id], 'created_at DESC');
    }

    /**
     * Get the user who deactivated this account
     */
    public function deactivatedBy(): ?array
    {
        if (!$this->deactivated_by) {
            return null;
        }
        return self::find($this->deactivated_by);
    }

    /**
     * Scope: Get only active users
     */
    public static function active(): array
    {
        return self::where(
            'is_active = 1 OR deactivated_at IS NULL',
            [],
            'id DESC'
        );
    }

    /**
     * Scope: Get only inactive users
     */
    public static function inactive(): array
    {
        return self::where(
            'is_active = 0 AND deactivated_at IS NOT NULL',
            [],
            'id DESC'
        );
    }

    /**
     * Scope: Get only technician role users
     */
    public static function technicians(): array
    {
        return self::where(['role' => 'technician']);
    }

    /**
     * Scope: Get only agriculturist role users
     */
    public static function agriculturists(): array
    {
        return self::where(['role' => 'agriculturist']);
    }

    /**
     * Get active sector assignments for this user
     */
    public function getActiveSectors(): array
    {
        return UserSector::where(
            'user_id = ? AND removed_at IS NULL',
            [$this->id]
        );
    }

    /**
     * Get array of active sector IDs for this user
     */
    public function getSectorIds(): array
    {
        $sectors = $this->getActiveSectors();
        return array_column($sectors, 'sector_id');
    }

    /**
     * Check if user has 2 or more sectors
     */
    public function hasMultipleSectors(): bool
    {
        return count($this->getSectorIds()) >= 2;
    }

    /**
     * Check if user account is deactivated
     */
    public function isDeactivated(): bool
    {
        return $this->is_active === 0 || $this->deactivated_at !== null;
    }

    /**
     * Deactivate this user account
     */
    public function deactivate(string $reason, int $deactivatedBy): void
    {
        self::update($this->id, [
            'is_active' => 0,
            'deactivated_at' => date('Y-m-d H:i:s'),
            'deactivated_by' => $deactivatedBy,
            'deactivation_reason' => $reason,
        ]);

        // Reload instance with updated data
        $updated = self::find($this->id);
        if ($updated) {
            foreach ($updated as $key => $value) {
                $this->$key = $value;
            }
        }
    }

    /**
     * Reactivate this user account
     */
    public function reactivate(): void
    {
        self::update($this->id, [
            'is_active' => 1,
            'deactivated_at' => null,
            'deactivated_by' => null,
            'deactivation_reason' => null,
        ]);

        // Reload instance with updated data
        $updated = self::find($this->id);
        if ($updated) {
            foreach ($updated as $key => $value) {
                $this->$key = $value;
            }
        }
    }

    /**
     * Check if user can manage other users (agriculturist only)
     */
    public function canManageUsers(): bool
    {
        return $this->role === 'agriculturist';
    }
}
