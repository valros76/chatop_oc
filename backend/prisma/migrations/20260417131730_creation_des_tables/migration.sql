-- CreateTable
CREATE TABLE `messages` (
    `id` INTEGER UNSIGNED NOT NULL AUTO_INCREMENT,
    `content` TEXT NOT NULL,
    `send_date` DATETIME(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0),
    `modification_date` DATETIME(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0),
    `from_id` INTEGER UNSIGNED NOT NULL,
    `to_id` INTEGER UNSIGNED NOT NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `rentals` (
    `id` INTEGER UNSIGNED NOT NULL AUTO_INCREMENT,
    `title` VARCHAR(3500) NOT NULL,
    `description` TEXT NOT NULL,
    `surface` INTEGER UNSIGNED NOT NULL DEFAULT 1,
    `price` INTEGER UNSIGNED NOT NULL DEFAULT 1,
    `payment_frequency` VARCHAR(255) NOT NULL DEFAULT 'mois',
    `img_location` TEXT NOT NULL,
    `add_date` DATETIME(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0),
    `modification_date` DATETIME(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0),
    `owner_id` INTEGER UNSIGNED NOT NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `users` (
    `id` INTEGER UNSIGNED NOT NULL AUTO_INCREMENT,
    `username` VARCHAR(255) NOT NULL,
    `email` VARCHAR(750) NOT NULL,
    `password` MEDIUMTEXT NOT NULL,
    `is_owner` BOOLEAN NOT NULL DEFAULT false,
    `inscription_date` DATETIME(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0),
    `modification_date` DATETIME(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0),

    UNIQUE INDEX `users_email_key`(`email`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- AddForeignKey
ALTER TABLE `messages` ADD CONSTRAINT `messages_from_id_fkey` FOREIGN KEY (`from_id`) REFERENCES `users`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `messages` ADD CONSTRAINT `messages_to_id_fkey` FOREIGN KEY (`to_id`) REFERENCES `users`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `rentals` ADD CONSTRAINT `rentals_owner_id_fkey` FOREIGN KEY (`owner_id`) REFERENCES `users`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
