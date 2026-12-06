<?php

class AuditService
{


    public static function log(string $action, string $table, int $recordId, ?array $old = null, ?array $new = null, ?string $note = null): void
    {
        try {
            Model::query(
                'INSERT INTO audit_logs (user_id, action, table_name, record_id, old_values, new_values, note, created_at)
                 VALUES (?, ?, ?, ?, ?, ?, ?, ?)',
                [
                    Auth::id(), $action, $table, $recordId,
                    $old ? json_encode($old, JSON_UNESCAPED_UNICODE) : null,
                    $new ? json_encode($new, JSON_UNESCAPED_UNICODE) : null,
                    $note, date('Y-m-d H:i:s'),
                ]
            );
        } catch (Throwable $e) {
            error_log('[audit] ' . $e->getMessage() . PHP_EOL, 3, BASE_PATH . '/storage/logs/app.log');
        }
    }


    public static function diff(array $old, array $new, array $fields): array
    {
        $o = $n = [];
        foreach ($fields as $f) {
            if ((string) ($old[$f] ?? '') !== (string) ($new[$f] ?? '')) {
                $o[$f] = $old[$f] ?? null;
                $n[$f] = $new[$f] ?? null;
            }
        }
        return [$o, $n];
    }


    private static function formatAuditValues(?array $values): ?string
    {
        if (empty($values)) {
            return null;
        }
        return json_encode($values, JSON_UNESCAPED_UNICODE);
    }


    public static function logUserCreation(int $userId, int $actorId, array $userData = []): void
    {
        try {

            unset($userData['password_hash'], $userData['password']);

            $newValues = !empty($userData) ? self::formatAuditValues($userData) : null;

            UserAudit::insert([
                'user_id'   => $userId,
                'action'    => 'created',
                'old_values' => null,
                'new_values' => $newValues,
                'actor_id'  => $actorId,
                'reason'    => null,
                'created_at' => date('Y-m-d H:i:s'),
            ]);
        } catch (Throwable $e) {
            error_log('[audit:user_creation] ' . $e->getMessage() . PHP_EOL, 3, BASE_PATH . '/storage/logs/app.log');
        }
    }


    public static function logPasswordChange(int $userId, int $actorId, ?string $reason = null): void
    {
        try {
            UserAudit::insert([
                'user_id'    => $userId,
                'action'     => 'password_changed',
                'old_values' => null,
                'new_values' => null,
                'actor_id'   => $actorId,
                'reason'     => $reason,
                'created_at' => date('Y-m-d H:i:s'),
            ]);
        } catch (Throwable $e) {
            error_log('[audit:password_change] ' . $e->getMessage() . PHP_EOL, 3, BASE_PATH . '/storage/logs/app.log');
        }
    }


    public static function logSectorAssignment(int $userId, int $actorId, array $newSectorIds = [], array $oldSectorIds = []): void
    {
        try {
            $oldValues = !empty($oldSectorIds) ? self::formatAuditValues(['sector_ids' => $oldSectorIds]) : null;
            $newValues = !empty($newSectorIds) ? self::formatAuditValues(['sector_ids' => $newSectorIds]) : null;

            UserAudit::insert([
                'user_id'    => $userId,
                'action'     => 'sectors_assigned',
                'old_values' => $oldValues,
                'new_values' => $newValues,
                'actor_id'   => $actorId,
                'reason'     => null,
                'created_at' => date('Y-m-d H:i:s'),
            ]);
        } catch (Throwable $e) {
            error_log('[audit:sector_assignment] ' . $e->getMessage() . PHP_EOL, 3, BASE_PATH . '/storage/logs/app.log');
        }
    }


    public static function logUserDeactivation(int $userId, int $actorId, string $reason): void
    {
        try {
            UserAudit::insert([
                'user_id'    => $userId,
                'action'     => 'deactivated',
                'old_values' => self::formatAuditValues(['is_active' => 1]),
                'new_values' => self::formatAuditValues(['is_active' => 0]),
                'actor_id'   => $actorId,
                'reason'     => $reason,
                'created_at' => date('Y-m-d H:i:s'),
            ]);
        } catch (Throwable $e) {
            error_log('[audit:user_deactivation] ' . $e->getMessage() . PHP_EOL, 3, BASE_PATH . '/storage/logs/app.log');
        }
    }


    public static function logUserReactivation(int $userId, int $actorId, ?string $reason = null): void
    {
        try {
            UserAudit::insert([
                'user_id'    => $userId,
                'action'     => 'reactivated',
                'old_values' => self::formatAuditValues(['is_active' => 0]),
                'new_values' => self::formatAuditValues(['is_active' => 1]),
                'actor_id'   => $actorId,
                'reason'     => $reason,
                'created_at' => date('Y-m-d H:i:s'),
            ]);
        } catch (Throwable $e) {
            error_log('[audit:user_reactivation] ' . $e->getMessage() . PHP_EOL, 3, BASE_PATH . '/storage/logs/app.log');
        }
    }


    public static function getAuditLog(int $userId, int $limit = 50): array
    {
        try {
            $limit = max(1, min((int) $limit, 1000));

            return UserAudit::query(
                'SELECT * FROM user_audit
                 WHERE user_id = ?
                 ORDER BY created_at DESC
                 LIMIT ?',
                [$userId, $limit]
            )->fetchAll();
        } catch (Throwable $e) {
            error_log('[audit:get_audit_log] ' . $e->getMessage() . PHP_EOL, 3, BASE_PATH . '/storage/logs/app.log');
            return [];
        }
    }
}
