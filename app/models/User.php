<?php
class User extends Model
{
    protected static string $table = 'users';
    protected static array $fillable = [
        'full_name', 'username', 'email', 'password_hash', 'password_status', 'role', 'sector', 'avatar', 'is_active', 'last_login_at',
        'deactivation_reason', 'deactivated_at', 'deactivated_by',
    ];


    public function userSectors(): array
    {
        return UserSector::where(['user_id' => $this->id, 'removed_at' => null]);
    }


    public function userSectorsHistory(): array
    {
        return UserSector::where(['user_id' => $this->id]);
    }


    public function auditLogs(): array
    {
        return UserAudit::where(['user_id' => $this->id], 'created_at DESC');
    }


    public function actedOnAudits(): array
    {
        return UserAudit::where(['actor_id' => $this->id], 'created_at DESC');
    }


    public function deactivatedBy(): ?array
    {
        if (!$this->deactivated_by) {
            return null;
        }
        return self::find($this->deactivated_by);
    }


    public static function active(): array
    {
        return self::where(
            'is_active = 1 OR deactivated_at IS NULL',
            [],
            'id DESC'
        );
    }


    public static function inactive(): array
    {
        return self::where(
            'is_active = 0 AND deactivated_at IS NOT NULL',
            [],
            'id DESC'
        );
    }


    public static function technicians(): array
    {
        return self::where(['role' => 'technician']);
    }


    public static function agriculturists(): array
    {
        return self::where(['role' => 'agriculturist']);
    }


    public function getActiveSectors(): array
    {
        return UserSector::where(
            'user_id = ? AND removed_at IS NULL',
            [$this->id]
        );
    }


    public function getSectorIds(): array
    {
        $sectors = $this->getActiveSectors();
        return array_column($sectors, 'sector_id');
    }


    public function hasMultipleSectors(): bool
    {
        return count($this->getSectorIds()) >= 2;
    }


    public function isDeactivated(): bool
    {
        return $this->is_active === 0 || $this->deactivated_at !== null;
    }


    public function deactivate(string $reason, int $deactivatedBy): void
    {
        self::update($this->id, [
            'is_active' => 0,
            'deactivated_at' => date('Y-m-d H:i:s'),
            'deactivated_by' => $deactivatedBy,
            'deactivation_reason' => $reason,
        ]);


        $updated = self::find($this->id);
        if ($updated) {
            foreach ($updated as $key => $value) {
                $this->$key = $value;
            }
        }
    }


    public function reactivate(): void
    {
        self::update($this->id, [
            'is_active' => 1,
            'deactivated_at' => null,
            'deactivated_by' => null,
            'deactivation_reason' => null,
        ]);


        $updated = self::find($this->id);
        if ($updated) {
            foreach ($updated as $key => $value) {
                $this->$key = $value;
            }
        }
    }


    public function canManageUsers(): bool
    {
        return $this->role === 'agriculturist';
    }
}
