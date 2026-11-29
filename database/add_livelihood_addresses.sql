ALTER TABLE `farming_profiles`
  ADD COLUMN `farm_barangay_id` int(10) UNSIGNED DEFAULT NULL AFTER `id`,
  ADD COLUMN `farm_address_detail` varchar(150) DEFAULT NULL AFTER `farm_barangay_id`,
  ADD KEY `idx_farming_profiles_barangay` (`farm_barangay_id`),
  ADD CONSTRAINT `fk_farming_profiles_barangay` FOREIGN KEY (`farm_barangay_id`) REFERENCES `barangays` (`id`);

ALTER TABLE `fishery_profiles`
  ADD COLUMN `fishery_barangay_id` int(10) UNSIGNED DEFAULT NULL AFTER `id`,
  ADD COLUMN `fishery_address_detail` varchar(150) DEFAULT NULL AFTER `fishery_barangay_id`,
  ADD KEY `idx_fishery_profiles_barangay` (`fishery_barangay_id`),
  ADD CONSTRAINT `fk_fishery_profiles_barangay` FOREIGN KEY (`fishery_barangay_id`) REFERENCES `barangays` (`id`);
