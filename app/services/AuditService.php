<?php
/** Writes audit_logs rows (create / update / archive / override). Never throws into the request. */
class AuditService
{
    /**
     * Log a generic audit event to the audit_logs table.
     * 
     * @param string $action The type of action (e.g., 'created', 'updated')
     * @param string $table The table name affected
     * @param int $recordId The record ID affected
     * @param array|null $old The old values before the change
     * @param array|null $new The new values after the change
     * @param string|null $note Optional note about the action
     */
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

    /** Only the fields that changed: ['field' => value] for old and new. */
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

    /**
     * Helper method to format old_values and new_values for JSON encoding.
     * Ensures arrays are JSON-encoded properly and consistent format.
     *
     * @param array|null $values The values to format
     * @return string|null JSON-encoded string or null if values is empty/null
     */
    private static function formatAuditValues(?array $values): ?string
    {
        if (empty($values)) {
            return null;
        }
        return json_encode($values, JSON_UNESCAPED_UNICODE);
    }

    /**
     * Log user creation event to UserAudit table.
     * Records the new user data without storing sensitive information like passwords.
     *
     * @param int $userId The ID of the newly created user
     * @param int $actorId The ID of the user/admin who created this user
     * @param array $userData Optional user data to store (excludes password_hash)
     */
    public static function logUserCreation(int $userId, int $actorId, array $userData = []): void
    {
        try {
            // Remove sensitive data from userData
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

    /**
     * Log password change event to UserAudit table.
     * Never stores actual passwords in the audit log.
     *
     * @param int $userId The ID of the user whose password changed
     * @param int $actorId The ID of the user/admin who performed the change
     * @param string|null $reason The reason for the password change (e.g., 'Admin reset', 'Self-initiated')
     */
    public static function logPasswordChange(int $userId, int $actorId, ?string $reason = null): void
    {
        try {
            UserAudit::insert([
                'user_id'    => $userId,
                'action'     => 'password_changed',
                'old_values' => null,
                'new_values' => null,  // Never log password values
                'actor_id'   => $actorId,
                'reason'     => $reason,
                'created_at' => date('Y-m-d H:i:s'),
            ]);
        } catch (Throwable $e) {
            error_log('[audit:password_change] ' . $e->getMessage() . PHP_EOL, 3, BASE_PATH . '/storage/logs/app.log');
        }
    }

    /**
     * Log sector assignment changes for a user.
     * Records both old and new sector assignments for audit trail.
     *
     * @param int $userId The ID of the user whose sectors changed
     * @param int $actorId The ID of the user/admin who made the assignment
     * @param array $newSectorIds Array of new sector IDs assigned to the user
     * @param array $oldSectorIds Array of old sector IDs (before change)
     */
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

    /**
     * Log user deactivation event to UserAudit table.
     * Records why the user was deactivated and by whom.
     *
     * @param int $userId The ID of the user being deactivated
     * @param int $actorId The ID of the user/admin who deactivated the user
     * @param string $reason The reason for deactivation (required)
     */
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

    /**
     * Log user reactivation event to UserAudit table.
     * Records why the user was reactivated and by whom.
     *
     * @param int $userId The ID of the user being reactivated
     * @param int $actorId The ID of the user/admin who reactivated the user
     * @param string|null $reason Optional reason for reactivation
     */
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

    /**
     * Retrieve audit log history for a specific user.
     * Returns all audit events related to the user, most recent first.
     *
     * @param int $userId The user ID to retrieve audit history for
     * @param int $limit Maximum number of records to return (default: 50)
     * @return array Array of audit log entries
     */
    public static function getAuditLog(int $userId, int $limit = 50): array
    {
        try {
            $limit = max(1, min((int) $limit, 1000)); // Clamp between 1 and 1000
            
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
