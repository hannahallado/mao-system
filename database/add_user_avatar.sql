-- Add avatar column to users table
-- Run once: phpMyAdmin > db_mao_system > SQL > paste > Go
ALTER TABLE `users`
    ADD COLUMN `avatar` varchar(120) DEFAULT NULL AFTER `email`;
