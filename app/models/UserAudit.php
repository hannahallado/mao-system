<?php

class UserAudit extends Model
{
    protected static string $table = 'user_audit';
    protected static bool $timestamps = false;
    protected static array $fillable = [
        'user_id',
        'action',
        'old_values',
        'new_values',
        'actor_id',
        'reason',
        'created_at',
    ];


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


    public static function getActionLabel(string $action): string
    {
        return self::ACTIONS[$action] ?? ucfirst(str_replace('_', ' ', $action));
    }


    public static function forUser(int $userId): array
    {
        return self::where(['user_id' => $userId], [], 'created_at DESC');
    }


    public static function scopeByActor()
    {
        return function(int $actorId) {
            return self::byActor($actorId);
        };
    }


    public static function scopeForUser()
    {
        return function(int $userId) {
            return self::forUser($userId);
        };
    }


    public static function byActor(int $actorId): array
    {
        return self::where(['actor_id' => $actorId], [], 'created_at DESC');
    }


    public static function byAction(int $userId, string $action): array
    {
        return self::where([
            'user_id' => $userId,
            'action' => $action
        ], [], 'created_at DESC');
    }


    public static function logAction(int $userId, string $action, int $actorId, ?array $oldValues = null, ?array $newValues = null, ?string $reason = null): int
    {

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


    public function getOldValues(): ?array
    {
        return $this['old_values'] ? json_decode($this['old_values'], true) : null;
    }


    public function getNewValues(): ?array
    {
        return $this['new_values'] ? json_decode($this['new_values'], true) : null;
    }


    public function user(): ?array
    {
        return User::find($this['user_id']);
    }


    public function actor(): ?array
    {
        return User::find($this['actor_id']);
    }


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
