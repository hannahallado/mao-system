SET @damage_fishery_asset_column_exists = (
    SELECT COUNT(*)
    FROM information_schema.columns
    WHERE table_schema = DATABASE()
      AND table_name = 'damage_reports'
      AND column_name = 'fishery_asset_id'
);

SET @damage_fishery_asset_column_ddl = IF(
    @damage_fishery_asset_column_exists = 0,
    'ALTER TABLE `damage_reports` ADD COLUMN `fishery_asset_id` int(10) UNSIGNED DEFAULT NULL AFTER `farm_id`',
    'SET @damage_fishery_asset_column_already_exists = 1'
);

PREPARE damage_fishery_asset_column_stmt FROM @damage_fishery_asset_column_ddl;
EXECUTE damage_fishery_asset_column_stmt;
DEALLOCATE PREPARE damage_fishery_asset_column_stmt;

SET @damage_fishery_asset_index_exists = (
    SELECT COUNT(*)
    FROM information_schema.statistics
    WHERE table_schema = DATABASE()
      AND table_name = 'damage_reports'
      AND index_name = 'idx_dm_fishery_asset'
);

SET @damage_fishery_asset_index_ddl = IF(
    @damage_fishery_asset_index_exists = 0,
    'ALTER TABLE `damage_reports` ADD KEY `idx_dm_fishery_asset` (`fishery_asset_id`)',
    'SET @damage_fishery_asset_index_already_exists = 1'
);

PREPARE damage_fishery_asset_index_stmt FROM @damage_fishery_asset_index_ddl;
EXECUTE damage_fishery_asset_index_stmt;
DEALLOCATE PREPARE damage_fishery_asset_index_stmt;

SET @damage_fishery_asset_fk_exists = (
    SELECT COUNT(*)
    FROM information_schema.table_constraints
    WHERE constraint_schema = DATABASE()
      AND table_name = 'damage_reports'
      AND constraint_name = 'fk_dm_fishery_asset'
      AND constraint_type = 'FOREIGN KEY'
);

SET @damage_fishery_asset_fk_ddl = IF(
    @damage_fishery_asset_fk_exists = 0,
    'ALTER TABLE `damage_reports` ADD CONSTRAINT `fk_dm_fishery_asset` FOREIGN KEY (`fishery_asset_id`) REFERENCES `fishery_assets` (`id`)',
    'SET @damage_fishery_asset_fk_already_exists = 1'
);

PREPARE damage_fishery_asset_fk_stmt FROM @damage_fishery_asset_fk_ddl;
EXECUTE damage_fishery_asset_fk_stmt;
DEALLOCATE PREPARE damage_fishery_asset_fk_stmt;
