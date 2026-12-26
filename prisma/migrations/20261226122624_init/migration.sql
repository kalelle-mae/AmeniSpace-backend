-- CreateTable
CREATE TABLE `users` (
    `user_id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `first_name` VARCHAR(80) NOT NULL,
    `last_name` VARCHAR(80) NOT NULL,
    `email` VARCHAR(255) NOT NULL,
    `password_hash` VARCHAR(255) NULL,
    `platform_role` VARCHAR(20) NULL,
    `account_status` VARCHAR(20) NOT NULL DEFAULT 'pending',
    `email_verified_at` DATETIME(3) NULL,
    `created_at` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updated_at` DATETIME(3) NOT NULL,

    UNIQUE INDEX `users_email_key`(`email`),
    PRIMARY KEY (`user_id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `organizations` (
    `organization_id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `organization_name` VARCHAR(150) NOT NULL,
    `organization_type` VARCHAR(60) NOT NULL,
    `email` VARCHAR(255) NULL,
    `contact_number` VARCHAR(30) NULL,
    `status` VARCHAR(20) NOT NULL DEFAULT 'pending',
    `created_at` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updated_at` DATETIME(3) NOT NULL,

    PRIMARY KEY (`organization_id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `properties` (
    `property_id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `organization_id` BIGINT UNSIGNED NOT NULL,
    `property_name` VARCHAR(150) NOT NULL,
    `property_type` VARCHAR(60) NOT NULL,
    `description` TEXT NULL,
    `address_line` VARCHAR(255) NOT NULL,
    `city` VARCHAR(100) NOT NULL,
    `province` VARCHAR(100) NULL,
    `postal_code` VARCHAR(20) NULL,
    `country` VARCHAR(100) NOT NULL,
    `contact_email` VARCHAR(255) NULL,
    `contact_number` VARCHAR(30) NULL,
    `timezone` VARCHAR(60) NOT NULL DEFAULT 'Asia/Manila',
    `status` VARCHAR(20) NOT NULL DEFAULT 'active',
    `created_at` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updated_at` DATETIME(3) NOT NULL,

    PRIMARY KEY (`property_id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `property_users` (
    `property_user_id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `property_id` BIGINT UNSIGNED NOT NULL,
    `user_id` BIGINT UNSIGNED NOT NULL,
    `role` VARCHAR(20) NOT NULL,
    `unit_no` VARCHAR(50) NULL,
    `building` VARCHAR(100) NULL,
    `membership_reference` VARCHAR(100) NULL,
    `status` VARCHAR(20) NOT NULL DEFAULT 'pending',
    `valid_from` DATE NULL,
    `valid_until` DATE NULL,
    `created_at` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updated_at` DATETIME(3) NOT NULL,

    UNIQUE INDEX `property_users_property_id_user_id_key`(`property_id`, `user_id`),
    PRIMARY KEY (`property_user_id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `amenities` (
    `amenity_id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `property_id` BIGINT UNSIGNED NOT NULL,
    `amenity_name` VARCHAR(120) NOT NULL,
    `category` VARCHAR(80) NULL,
    `description` TEXT NULL,
    `image_url` VARCHAR(500) NULL,
    `default_capacity` INTEGER UNSIGNED NULL,
    `status` VARCHAR(20) NOT NULL DEFAULT 'available',
    `created_at` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updated_at` DATETIME(3) NOT NULL,

    UNIQUE INDEX `amenities_amenity_id_property_id_key`(`amenity_id`, `property_id`),
    PRIMARY KEY (`amenity_id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `amenity_rules` (
    `rule_id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `amenity_id` BIGINT UNSIGNED NOT NULL,
    `operating_start` VARCHAR(10) NULL,
    `operating_end` VARCHAR(10) NULL,
    `max_capacity` INTEGER UNSIGNED NULL,
    `min_duration_minutes` INTEGER UNSIGNED NULL,
    `max_duration_minutes` INTEGER UNSIGNED NULL,
    `advance_booking_days` INTEGER UNSIGNED NULL,
    `cancellation_cutoff_hours` INTEGER UNSIGNED NULL,
    `allow_non_residents` BOOLEAN NOT NULL DEFAULT false,
    `require_sponsor` BOOLEAN NOT NULL DEFAULT false,
    `rules_description` TEXT NULL,
    `effective_from` DATE NULL,
    `effective_until` DATE NULL,
    `created_at` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),

    PRIMARY KEY (`rule_id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `amenity_pricing` (
    `pricing_id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `amenity_id` BIGINT UNSIGNED NOT NULL,
    `min_people` INTEGER UNSIGNED NULL,
    `max_people` INTEGER UNSIGNED NULL,
    `price` DECIMAL(10, 2) NOT NULL,
    `currency_code` CHAR(3) NOT NULL DEFAULT 'PHP',
    `pricing_unit` VARCHAR(20) NOT NULL,
    `effective_from` DATE NULL,
    `effective_until` DATE NULL,
    `created_at` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),

    PRIMARY KEY (`pricing_id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `amenity_schedules` (
    `schedule_id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `amenity_id` BIGINT UNSIGNED NOT NULL,
    `schedule_date` DATE NOT NULL,
    `start_time` VARCHAR(10) NULL,
    `end_time` VARCHAR(10) NULL,
    `reason` VARCHAR(255) NULL,
    `status` VARCHAR(20) NOT NULL DEFAULT 'blocked',
    `created_by` BIGINT UNSIGNED NULL,
    `created_at` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),

    PRIMARY KEY (`schedule_id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `reservation_requests` (
    `reservation_id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `property_id` BIGINT UNSIGNED NOT NULL,
    `amenity_id` BIGINT UNSIGNED NOT NULL,
    `user_id` BIGINT UNSIGNED NOT NULL,
    `reservation_date` DATE NOT NULL,
    `start_time` VARCHAR(10) NOT NULL,
    `end_time` VARCHAR(10) NOT NULL,
    `number_of_people` INTEGER UNSIGNED NOT NULL,
    `total_amount` DECIMAL(10, 2) NOT NULL DEFAULT 0.00,
    `currency_code` CHAR(3) NOT NULL DEFAULT 'PHP',
    `status` VARCHAR(30) NOT NULL DEFAULT 'pending',
    `request_notes` TEXT NULL,
    `admin_remarks` TEXT NULL,
    `reviewed_by` BIGINT UNSIGNED NULL,
    `reviewed_at` DATETIME(3) NULL,
    `supervising_member_id` BIGINT UNSIGNED NULL,
    `created_at` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updated_at` DATETIME(3) NOT NULL,

    PRIMARY KEY (`reservation_id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `reservation_status_history` (
    `history_id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `reservation_id` BIGINT UNSIGNED NOT NULL,
    `changed_by` BIGINT UNSIGNED NULL,
    `previous_status` VARCHAR(40) NULL,
    `new_status` VARCHAR(40) NOT NULL,
    `remarks` TEXT NULL,
    `created_at` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),

    PRIMARY KEY (`history_id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `notifications` (
    `notification_id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    `user_id` BIGINT UNSIGNED NOT NULL,
    `property_id` BIGINT UNSIGNED NULL,
    `reservation_id` BIGINT UNSIGNED NULL,
    `title` VARCHAR(150) NOT NULL,
    `message` TEXT NOT NULL,
    `notification_type` VARCHAR(50) NULL,
    `is_read` BOOLEAN NOT NULL DEFAULT false,
    `created_at` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `read_at` DATETIME(3) NULL,

    PRIMARY KEY (`notification_id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- AddForeignKey
ALTER TABLE `properties` ADD CONSTRAINT `properties_organization_id_fkey` FOREIGN KEY (`organization_id`) REFERENCES `organizations`(`organization_id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `property_users` ADD CONSTRAINT `property_users_property_id_fkey` FOREIGN KEY (`property_id`) REFERENCES `properties`(`property_id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `property_users` ADD CONSTRAINT `property_users_user_id_fkey` FOREIGN KEY (`user_id`) REFERENCES `users`(`user_id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `amenities` ADD CONSTRAINT `amenities_property_id_fkey` FOREIGN KEY (`property_id`) REFERENCES `properties`(`property_id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `amenity_rules` ADD CONSTRAINT `amenity_rules_amenity_id_fkey` FOREIGN KEY (`amenity_id`) REFERENCES `amenities`(`amenity_id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `amenity_pricing` ADD CONSTRAINT `amenity_pricing_amenity_id_fkey` FOREIGN KEY (`amenity_id`) REFERENCES `amenities`(`amenity_id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `amenity_schedules` ADD CONSTRAINT `amenity_schedules_amenity_id_fkey` FOREIGN KEY (`amenity_id`) REFERENCES `amenities`(`amenity_id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `amenity_schedules` ADD CONSTRAINT `amenity_schedules_created_by_fkey` FOREIGN KEY (`created_by`) REFERENCES `users`(`user_id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `reservation_requests` ADD CONSTRAINT `reservation_requests_property_id_fkey` FOREIGN KEY (`property_id`) REFERENCES `properties`(`property_id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `reservation_requests` ADD CONSTRAINT `reservation_requests_amenity_id_fkey` FOREIGN KEY (`amenity_id`) REFERENCES `amenities`(`amenity_id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `reservation_requests` ADD CONSTRAINT `reservation_requests_user_id_fkey` FOREIGN KEY (`user_id`) REFERENCES `users`(`user_id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `reservation_requests` ADD CONSTRAINT `reservation_requests_reviewed_by_fkey` FOREIGN KEY (`reviewed_by`) REFERENCES `users`(`user_id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `reservation_status_history` ADD CONSTRAINT `reservation_status_history_reservation_id_fkey` FOREIGN KEY (`reservation_id`) REFERENCES `reservation_requests`(`reservation_id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `reservation_status_history` ADD CONSTRAINT `reservation_status_history_changed_by_fkey` FOREIGN KEY (`changed_by`) REFERENCES `users`(`user_id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `notifications` ADD CONSTRAINT `notifications_user_id_fkey` FOREIGN KEY (`user_id`) REFERENCES `users`(`user_id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `notifications` ADD CONSTRAINT `notifications_property_id_fkey` FOREIGN KEY (`property_id`) REFERENCES `properties`(`property_id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `notifications` ADD CONSTRAINT `notifications_reservation_id_fkey` FOREIGN KEY (`reservation_id`) REFERENCES `reservation_requests`(`reservation_id`) ON DELETE SET NULL ON UPDATE CASCADE;
