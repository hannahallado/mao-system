

SET @avatar_column_exists = (
    SELECT COUNT(*)
    FROM information_schema.columns
    WHERE table_schema = DATABASE()
      AND table_name = 'users'
      AND column_name = 'avatar'
);

SET @avatar_column_ddl = IF(
    @avatar_column_exists = 0,
    'ALTER TABLE `users` ADD COLUMN `avatar` varchar(120) DEFAULT NULL AFTER `email`',
    'SELECT ''users.avatar already exists'''
);

PREPARE avatar_column_stmt FROM @avatar_column_ddl;
EXECUTE avatar_column_stmt;
DEALLOCATE PREPARE avatar_column_stmt;
