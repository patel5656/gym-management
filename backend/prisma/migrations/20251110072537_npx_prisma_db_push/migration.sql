/*
  Warnings:

  - You are about to drop the column `check_in` on the `attendance` table. All the data in the column will be lost.
  - You are about to drop the column `check_out` on the `attendance` table. All the data in the column will be lost.
  - You are about to drop the column `date` on the `attendance` table. All the data in the column will be lost.
  - You are about to drop the column `member_id` on the `attendance` table. All the data in the column will be lost.
  - You are about to alter the column `status` on the `attendance` table. The data in that column could be lost. The data in that column will be cast from `Enum(EnumId(15))` to `Enum(EnumId(4))`.
  - You are about to drop the column `created_at` on the `booking` table. All the data in the column will be lost.
  - You are about to drop the column `member_id` on the `booking` table. All the data in the column will be lost.
  - You are about to drop the column `plan_id` on the `booking` table. All the data in the column will be lost.
  - You are about to drop the column `status` on the `booking` table. All the data in the column will be lost.
  - You are about to drop the column `updated_at` on the `booking` table. All the data in the column will be lost.
  - You are about to drop the column `branch_image` on the `branch` table. All the data in the column will be lost.
  - You are about to drop the column `created_at` on the `branch` table. All the data in the column will be lost.
  - You are about to drop the column `manager` on the `branch` table. All the data in the column will be lost.
  - You are about to drop the column `updated_at` on the `branch` table. All the data in the column will be lost.
  - The primary key for the `invoice` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - You are about to drop the column `branch_id` on the `invoice` table. All the data in the column will be lost.
  - You are about to drop the column `created_at` on the `invoice` table. All the data in the column will be lost.
  - You are about to drop the column `customer_name` on the `invoice` table. All the data in the column will be lost.
  - You are about to drop the column `due_date` on the `invoice` table. All the data in the column will be lost.
  - You are about to drop the column `email` on the `invoice` table. All the data in the column will be lost.
  - You are about to drop the column `invoice_date` on the `invoice` table. All the data in the column will be lost.
  - You are about to drop the column `invoice_number` on the `invoice` table. All the data in the column will be lost.
  - You are about to drop the column `member_id` on the `invoice` table. All the data in the column will be lost.
  - You are about to drop the column `phone` on the `invoice` table. All the data in the column will be lost.
  - You are about to drop the column `tax_amount` on the `invoice` table. All the data in the column will be lost.
  - You are about to drop the column `total_amount` on the `invoice` table. All the data in the column will be lost.
  - You are about to drop the column `updated_at` on the `invoice` table. All the data in the column will be lost.
  - You are about to alter the column `status` on the `invoice` table. The data in that column could be lost. The data in that column will be cast from `Enum(EnumId(11))` to `VarChar(191)`.
  - You are about to alter the column `subtotal` on the `invoice` table. The data in that column could be lost. The data in that column will be cast from `Decimal(12,2)` to `Decimal(10,2)`.
  - You are about to drop the column `branch_id` on the `member` table. All the data in the column will be lost.
  - You are about to drop the column `fat_percent` on the `member` table. All the data in the column will be lost.
  - You are about to drop the column `group_id` on the `member` table. All the data in the column will be lost.
  - You are about to drop the column `member_code` on the `member` table. All the data in the column will be lost.
  - You are about to drop the column `membership_status` on the `member` table. All the data in the column will be lost.
  - You are about to drop the column `middle_name` on the `member` table. All the data in the column will be lost.
  - You are about to drop the column `plan` on the `member` table. All the data in the column will be lost.
  - You are about to drop the column `user_id` on the `member` table. All the data in the column will be lost.
  - You are about to alter the column `status` on the `member` table. The data in that column could be lost. The data in that column will be cast from `Enum(EnumId(5))` to `VarChar(191)`.
  - You are about to alter the column `weight` on the `member` table. The data in that column could be lost. The data in that column will be cast from `Decimal(5,2)` to `Double`.
  - You are about to alter the column `height` on the `member` table. The data in that column could be lost. The data in that column will be cast from `Decimal(5,2)` to `Double`.
  - You are about to alter the column `chest` on the `member` table. The data in that column could be lost. The data in that column will be cast from `Decimal(5,2)` to `Double`.
  - You are about to alter the column `waist` on the `member` table. The data in that column could be lost. The data in that column will be cast from `Decimal(5,2)` to `Double`.
  - You are about to alter the column `arms` on the `member` table. The data in that column could be lost. The data in that column will be cast from `Decimal(5,2)` to `Double`.
  - You are about to alter the column `thigh` on the `member` table. The data in that column could be lost. The data in that column will be cast from `Decimal(5,2)` to `Double`.
  - The primary key for the `membershipplan` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - You are about to drop the column `created_at` on the `membershipplan` table. All the data in the column will be lost.
  - You are about to drop the column `description` on the `membershipplan` table. All the data in the column will be lost.
  - You are about to drop the column `features` on the `membershipplan` table. All the data in the column will be lost.
  - You are about to drop the column `name` on the `membershipplan` table. All the data in the column will be lost.
  - You are about to drop the column `price` on the `membershipplan` table. All the data in the column will be lost.
  - You are about to drop the column `updated_at` on the `membershipplan` table. All the data in the column will be lost.
  - You are about to drop the column `created_at` on the `notification` table. All the data in the column will be lost.
  - You are about to drop the column `staff_id` on the `notification` table. All the data in the column will be lost.
  - You are about to drop the column `status` on the `notification` table. All the data in the column will be lost.
  - You are about to drop the column `title` on the `notification` table. All the data in the column will be lost.
  - The primary key for the `payment` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - You are about to drop the column `created_at` on the `payment` table. All the data in the column will be lost.
  - You are about to drop the column `invoice_id` on the `payment` table. All the data in the column will be lost.
  - You are about to drop the column `invoice_no` on the `payment` table. All the data in the column will be lost.
  - You are about to drop the column `member_id` on the `payment` table. All the data in the column will be lost.
  - You are about to drop the column `payment_description` on the `payment` table. All the data in the column will be lost.
  - You are about to drop the column `receipt_url` on the `payment` table. All the data in the column will be lost.
  - You are about to drop the column `updated_at` on the `payment` table. All the data in the column will be lost.
  - You are about to alter the column `method` on the `payment` table. The data in that column could be lost. The data in that column will be cast from `Enum(EnumId(0))` to `VarChar(191)`.
  - You are about to alter the column `status` on the `payment` table. The data in that column could be lost. The data in that column will be cast from `Enum(EnumId(8))` to `VarChar(191)`.
  - You are about to drop the column `role` on the `staff` table. All the data in the column will be lost.
  - You are about to drop the column `user_id` on the `staff` table. All the data in the column will be lost.
  - You are about to alter the column `status` on the `staff` table. The data in that column could be lost. The data in that column will be cast from `Enum(EnumId(10))` to `VarChar(191)`.
  - You are about to alter the column `salary_type` on the `staff` table. The data in that column could be lost. The data in that column will be cast from `Enum(EnumId(20))` to `VarChar(191)`.
  - You are about to alter the column `fixed_salary` on the `staff` table. The data in that column could be lost. The data in that column will be cast from `Decimal(10,2)` to `Double`.
  - You are about to alter the column `hourly_rate` on the `staff` table. The data in that column could be lost. The data in that column will be cast from `Decimal(10,2)` to `Double`.
  - You are about to alter the column `commission_rate_percent` on the `staff` table. The data in that column could be lost. The data in that column will be cast from `Decimal(5,2)` to `Double`.
  - You are about to drop the column `check_in` on the `staffattendance` table. All the data in the column will be lost.
  - You are about to drop the column `check_out` on the `staffattendance` table. All the data in the column will be lost.
  - You are about to drop the column `shift` on the `staffattendance` table. All the data in the column will be lost.
  - You are about to drop the column `staff_id` on the `staffattendance` table. All the data in the column will be lost.
  - The values [MANUAL,SYSTEM] on the enum `StaffAttendance_mode` will be removed. If these variants are still used in the database, this will fail.
  - You are about to alter the column `status` on the `staffattendance` table. The data in that column could be lost. The data in that column will be cast from `Enum(EnumId(24))` to `VarChar(191)`.
  - You are about to drop the column `created_at` on the `user` table. All the data in the column will be lost.
  - You are about to drop the column `dob` on the `user` table. All the data in the column will be lost.
  - You are about to drop the column `first_name` on the `user` table. All the data in the column will be lost.
  - You are about to drop the column `gender` on the `user` table. All the data in the column will be lost.
  - You are about to drop the column `last_name` on the `user` table. All the data in the column will be lost.
  - You are about to drop the column `name` on the `user` table. All the data in the column will be lost.
  - You are about to drop the column `phone` on the `user` table. All the data in the column will be lost.
  - You are about to drop the column `profile_photo` on the `user` table. All the data in the column will be lost.
  - You are about to drop the column `status` on the `user` table. All the data in the column will be lost.
  - You are about to drop the column `updated_at` on the `user` table. All the data in the column will be lost.
  - You are about to drop the column `username` on the `user` table. All the data in the column will be lost.
  - You are about to alter the column `role` on the `user` table. The data in that column could be lost. The data in that column will be cast from `VarChar(255)` to `Enum(EnumId(0))`.
  - You are about to drop the `campaign` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `class` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `dutyroster` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `groups` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `housekeepingattendance` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `invoiceitem` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `maintenance` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `membership` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `permission` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `plan` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `role` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `rolepermission` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `salaryrecord` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `session` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `shiftallocation` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `task` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `walkinregistration` table. If the table is not empty, all the data it contains will be lost.
  - A unique constraint covering the columns `[attendanceId]` on the table `Attendance` will be added. If there are existing duplicate values, this will fail.
  - A unique constraint covering the columns `[sessionId]` on the table `Booking` will be added. If there are existing duplicate values, this will fail.
  - A unique constraint covering the columns `[invoiceId]` on the table `Invoice` will be added. If there are existing duplicate values, this will fail.
  - A unique constraint covering the columns `[memberId]` on the table `Member` will be added. If there are existing duplicate values, this will fail.
  - A unique constraint covering the columns `[email]` on the table `Member` will be added. If there are existing duplicate values, this will fail.
  - A unique constraint covering the columns `[username]` on the table `Member` will be added. If there are existing duplicate values, this will fail.
  - A unique constraint covering the columns `[paymentId]` on the table `Payment` will be added. If there are existing duplicate values, this will fail.
  - A unique constraint covering the columns `[email]` on the table `Staff` will be added. If there are existing duplicate values, this will fail.
  - A unique constraint covering the columns `[username]` on the table `Staff` will be added. If there are existing duplicate values, this will fail.
  - Added the required column `branchId` to the `Attendance` table without a default value. This is not possible if the table is not empty.
  - Added the required column `checkInTime` to the `Attendance` table without a default value. This is not possible if the table is not empty.
  - Added the required column `memberId` to the `Attendance` table without a default value. This is not possible if the table is not empty.
  - Added the required column `updatedAt` to the `Attendance` table without a default value. This is not possible if the table is not empty.
  - Added the required column `endTime` to the `Booking` table without a default value. This is not possible if the table is not empty.
  - Added the required column `memberId` to the `Booking` table without a default value. This is not possible if the table is not empty.
  - Added the required column `sessionDate` to the `Booking` table without a default value. This is not possible if the table is not empty.
  - Added the required column `startTime` to the `Booking` table without a default value. This is not possible if the table is not empty.
  - Added the required column `type` to the `Booking` table without a default value. This is not possible if the table is not empty.
  - Added the required column `updatedAt` to the `Booking` table without a default value. This is not possible if the table is not empty.
  - Added the required column `managerName` to the `Branch` table without a default value. This is not possible if the table is not empty.
  - Added the required column `updatedAt` to the `Branch` table without a default value. This is not possible if the table is not empty.
  - Made the column `code` on table `branch` required. This step will fail if there are existing NULL values in that column.
  - Made the column `address` on table `branch` required. This step will fail if there are existing NULL values in that column.
  - Made the column `username` on table `branch` required. This step will fail if there are existing NULL values in that column.
  - Made the column `password` on table `branch` required. This step will fail if there are existing NULL values in that column.
  - Made the column `status` on table `branch` required. This step will fail if there are existing NULL values in that column.
  - Added the required column `customerName` to the `Invoice` table without a default value. This is not possible if the table is not empty.
  - Added the required column `date` to the `Invoice` table without a default value. This is not possible if the table is not empty.
  - Added the required column `invoiceId` to the `Invoice` table without a default value. This is not possible if the table is not empty.
  - Added the required column `total` to the `Invoice` table without a default value. This is not possible if the table is not empty.
  - Added the required column `updatedAt` to the `Invoice` table without a default value. This is not possible if the table is not empty.
  - Made the column `discount` on table `invoice` required. This step will fail if there are existing NULL values in that column.
  - Added the required column `email` to the `Member` table without a default value. This is not possible if the table is not empty.
  - Added the required column `firstName` to the `Member` table without a default value. This is not possible if the table is not empty.
  - Added the required column `lastName` to the `Member` table without a default value. This is not possible if the table is not empty.
  - Added the required column `memberId` to the `Member` table without a default value. This is not possible if the table is not empty.
  - Added the required column `updatedAt` to the `Member` table without a default value. This is not possible if the table is not empty.
  - Added the required column `plan_name` to the `MembershipPlan` table without a default value. This is not possible if the table is not empty.
  - Added the required column `price_cents` to the `MembershipPlan` table without a default value. This is not possible if the table is not empty.
  - Added the required column `updatedAt` to the `MembershipPlan` table without a default value. This is not possible if the table is not empty.
  - Added the required column `text` to the `Notification` table without a default value. This is not possible if the table is not empty.
  - Added the required column `type` to the `Notification` table without a default value. This is not possible if the table is not empty.
  - Added the required column `updatedAt` to the `Notification` table without a default value. This is not possible if the table is not empty.
  - Added the required column `date` to the `Payment` table without a default value. This is not possible if the table is not empty.
  - Added the required column `invoiceId` to the `Payment` table without a default value. This is not possible if the table is not empty.
  - Added the required column `paymentId` to the `Payment` table without a default value. This is not possible if the table is not empty.
  - Added the required column `updatedAt` to the `Payment` table without a default value. This is not possible if the table is not empty.
  - Added the required column `email` to the `Staff` table without a default value. This is not possible if the table is not empty.
  - Added the required column `first_name` to the `Staff` table without a default value. This is not possible if the table is not empty.
  - Added the required column `last_name` to the `Staff` table without a default value. This is not possible if the table is not empty.
  - Added the required column `updatedAt` to the `Staff` table without a default value. This is not possible if the table is not empty.
  - Made the column `role_id` on table `staff` required. This step will fail if there are existing NULL values in that column.
  - Added the required column `staffId` to the `StaffAttendance` table without a default value. This is not possible if the table is not empty.
  - Added the required column `updatedAt` to the `StaffAttendance` table without a default value. This is not possible if the table is not empty.
  - Added the required column `firstName` to the `User` table without a default value. This is not possible if the table is not empty.
  - Added the required column `lastName` to the `User` table without a default value. This is not possible if the table is not empty.
  - Added the required column `updatedAt` to the `User` table without a default value. This is not possible if the table is not empty.
  - Made the column `email` on table `user` required. This step will fail if there are existing NULL values in that column.
  - Made the column `password` on table `user` required. This step will fail if there are existing NULL values in that column.

*/
-- DropForeignKey
ALTER TABLE `attendance` DROP FOREIGN KEY `attendance_member_id_fkey`;

-- DropForeignKey
ALTER TABLE `booking` DROP FOREIGN KEY `fk_booking_member`;

-- DropForeignKey
ALTER TABLE `booking` DROP FOREIGN KEY `fk_booking_plan`;

-- DropForeignKey
ALTER TABLE `class` DROP FOREIGN KEY `class_branch_id_fkey`;

-- DropForeignKey
ALTER TABLE `class` DROP FOREIGN KEY `class_trainer_id_fkey`;

-- DropForeignKey
ALTER TABLE `dutyroster` DROP FOREIGN KEY `dutyroster_staff_id_fkey`;

-- DropForeignKey
ALTER TABLE `housekeepingattendance` DROP FOREIGN KEY `housekeepingAttendance_staff_id_fkey`;

-- DropForeignKey
ALTER TABLE `invoice` DROP FOREIGN KEY `invoice_branch_id_fkey`;

-- DropForeignKey
ALTER TABLE `invoice` DROP FOREIGN KEY `invoice_member_id_fkey`;

-- DropForeignKey
ALTER TABLE `invoiceitem` DROP FOREIGN KEY `invoiceItem_invoice_id_fkey`;

-- DropForeignKey
ALTER TABLE `member` DROP FOREIGN KEY `member_branch_id_fkey`;

-- DropForeignKey
ALTER TABLE `member` DROP FOREIGN KEY `member_group_id_fkey`;

-- DropForeignKey
ALTER TABLE `member` DROP FOREIGN KEY `member_user_id_fkey`;

-- DropForeignKey
ALTER TABLE `membership` DROP FOREIGN KEY `membership_member_id_fkey`;

-- DropForeignKey
ALTER TABLE `membership` DROP FOREIGN KEY `membership_plan_id_fkey`;

-- DropForeignKey
ALTER TABLE `notification` DROP FOREIGN KEY `notification_staff_id_fkey`;

-- DropForeignKey
ALTER TABLE `payment` DROP FOREIGN KEY `payment_invoice_id_fkey`;

-- DropForeignKey
ALTER TABLE `payment` DROP FOREIGN KEY `payment_member_id_fkey`;

-- DropForeignKey
ALTER TABLE `rolepermission` DROP FOREIGN KEY `rolepermission_permission_id_fkey`;

-- DropForeignKey
ALTER TABLE `rolepermission` DROP FOREIGN KEY `rolepermission_role_id_fkey`;

-- DropForeignKey
ALTER TABLE `salaryrecord` DROP FOREIGN KEY `salaryrecord_staff_id_fkey`;

-- DropForeignKey
ALTER TABLE `session` DROP FOREIGN KEY `session_class_id_fkey`;

-- DropForeignKey
ALTER TABLE `session` DROP FOREIGN KEY `session_trainer_id_fkey`;

-- DropForeignKey
ALTER TABLE `shiftallocation` DROP FOREIGN KEY `shiftallocation_staff_id_fkey`;

-- DropForeignKey
ALTER TABLE `staff` DROP FOREIGN KEY `staff_branch_id_fkey`;

-- DropForeignKey
ALTER TABLE `staff` DROP FOREIGN KEY `staff_role_id_fkey`;

-- DropForeignKey
ALTER TABLE `staff` DROP FOREIGN KEY `staff_user_id_fkey`;

-- DropForeignKey
ALTER TABLE `staffattendance` DROP FOREIGN KEY `staffattendance_staff_id_fkey`;

-- DropForeignKey
ALTER TABLE `task` DROP FOREIGN KEY `task_staff_id_fkey`;

-- DropForeignKey
ALTER TABLE `walkinregistration` DROP FOREIGN KEY `walkInRegistration_membership_plan_id_fkey`;

-- DropIndex
DROP INDEX `attendance_member_id_idx` ON `attendance`;

-- DropIndex
DROP INDEX `fk_booking_member` ON `booking`;

-- DropIndex
DROP INDEX `fk_booking_plan` ON `booking`;

-- DropIndex
DROP INDEX `invoice_branch_id_idx` ON `invoice`;

-- DropIndex
DROP INDEX `invoice_invoice_number_key` ON `invoice`;

-- DropIndex
DROP INDEX `invoice_member_id_idx` ON `invoice`;

-- DropIndex
DROP INDEX `member_branch_id_idx` ON `member`;

-- DropIndex
DROP INDEX `member_group_id_idx` ON `member`;

-- DropIndex
DROP INDEX `member_member_code_key` ON `member`;

-- DropIndex
DROP INDEX `member_user_id_fkey` ON `member`;

-- DropIndex
DROP INDEX `notification_staff_id_idx` ON `notification`;

-- DropIndex
DROP INDEX `payment_invoice_id_idx` ON `payment`;

-- DropIndex
DROP INDEX `payment_member_id_idx` ON `payment`;

-- DropIndex
DROP INDEX `staff_user_id_fkey` ON `staff`;

-- DropIndex
DROP INDEX `staffattendance_staff_id_idx` ON `staffattendance`;

-- DropIndex
DROP INDEX `User_phone_key` ON `user`;

-- DropIndex
DROP INDEX `User_username_key` ON `user`;

-- AlterTable
ALTER TABLE `attendance` DROP COLUMN `check_in`,
    DROP COLUMN `check_out`,
    DROP COLUMN `date`,
    DROP COLUMN `member_id`,
    ADD COLUMN `attendanceId` INTEGER NULL,
    ADD COLUMN `branchId` INTEGER NOT NULL,
    ADD COLUMN `checkInTime` DATETIME(3) NOT NULL,
    ADD COLUMN `checkOutTime` DATETIME(3) NULL,
    ADD COLUMN `classScheduleId` VARCHAR(191) NULL,
    ADD COLUMN `classType` VARCHAR(191) NULL,
    ADD COLUMN `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    ADD COLUMN `deviceInfo` VARCHAR(191) NULL,
    ADD COLUMN `expiresAt` DATETIME(3) NULL,
    ADD COLUMN `groupClassPurchaseId` INTEGER NULL,
    ADD COLUMN `issuedAt` DATETIME(3) NULL,
    ADD COLUMN `memberId` INTEGER NOT NULL,
    ADD COLUMN `mode` ENUM('QR', 'Manual') NOT NULL DEFAULT 'QR',
    ADD COLUMN `nonce` VARCHAR(191) NULL,
    ADD COLUMN `personalTrainingPurchaseId` INTEGER NULL,
    ADD COLUMN `purpose` VARCHAR(191) NULL DEFAULT 'gym_checkin',
    ADD COLUMN `updatedAt` DATETIME(3) NOT NULL,
    MODIFY `status` ENUM('Present', 'Late', 'Absent', 'No_Show') NOT NULL DEFAULT 'Present';

-- AlterTable
ALTER TABLE `booking` DROP COLUMN `created_at`,
    DROP COLUMN `member_id`,
    DROP COLUMN `plan_id`,
    DROP COLUMN `status`,
    DROP COLUMN `updated_at`,
    ADD COLUMN `bookingStatus` ENUM('Booked', 'Completed', 'Canceled', 'Confirmed', 'Cancelled') NOT NULL DEFAULT 'Booked',
    ADD COLUMN `branchId` INTEGER NULL,
    ADD COLUMN `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    ADD COLUMN `endTime` VARCHAR(191) NOT NULL,
    ADD COLUMN `groupClassId` INTEGER NULL,
    ADD COLUMN `memberId` INTEGER NOT NULL,
    ADD COLUMN `notes` VARCHAR(191) NULL,
    ADD COLUMN `paymentStatus` ENUM('Pending', 'Completed', 'Paid', 'Unpaid', 'Refunded') NOT NULL DEFAULT 'Pending',
    ADD COLUMN `sessionDate` DATETIME(3) NOT NULL,
    ADD COLUMN `sessionId` VARCHAR(191) NULL,
    ADD COLUMN `sessionPrice` DECIMAL(10, 2) NOT NULL DEFAULT 0,
    ADD COLUMN `startTime` VARCHAR(191) NOT NULL,
    ADD COLUMN `trainerId` INTEGER NULL,
    ADD COLUMN `type` ENUM('group', 'pt') NOT NULL,
    ADD COLUMN `updatedAt` DATETIME(3) NOT NULL;

-- AlterTable
ALTER TABLE `branch` DROP COLUMN `branch_image`,
    DROP COLUMN `created_at`,
    DROP COLUMN `manager`,
    DROP COLUMN `updated_at`,
    ADD COLUMN `avatar` VARCHAR(191) NULL,
    ADD COLUMN `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    ADD COLUMN `managerName` VARCHAR(191) NOT NULL,
    ADD COLUMN `managerRole` VARCHAR(191) NOT NULL DEFAULT 'Branch Manager',
    ADD COLUMN `updatedAt` DATETIME(3) NOT NULL,
    MODIFY `code` VARCHAR(191) NOT NULL,
    MODIFY `address` VARCHAR(191) NOT NULL,
    MODIFY `username` VARCHAR(191) NOT NULL,
    MODIFY `password` VARCHAR(191) NOT NULL,
    MODIFY `status` ENUM('Active', 'Inactive', 'Maintenance') NOT NULL DEFAULT 'Active';

-- AlterTable
ALTER TABLE `invoice` DROP PRIMARY KEY,
    DROP COLUMN `branch_id`,
    DROP COLUMN `created_at`,
    DROP COLUMN `customer_name`,
    DROP COLUMN `due_date`,
    DROP COLUMN `email`,
    DROP COLUMN `invoice_date`,
    DROP COLUMN `invoice_number`,
    DROP COLUMN `member_id`,
    DROP COLUMN `phone`,
    DROP COLUMN `tax_amount`,
    DROP COLUMN `total_amount`,
    DROP COLUMN `updated_at`,
    ADD COLUMN `branchId` INTEGER NULL,
    ADD COLUMN `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    ADD COLUMN `customerEmail` VARCHAR(191) NULL,
    ADD COLUMN `customerName` VARCHAR(191) NOT NULL,
    ADD COLUMN `customerPhone` VARCHAR(191) NULL,
    ADD COLUMN `date` DATETIME(3) NOT NULL,
    ADD COLUMN `dueDate` DATETIME(3) NULL,
    ADD COLUMN `invoiceId` VARCHAR(191) NOT NULL,
    ADD COLUMN `memberId` INTEGER NULL,
    ADD COLUMN `paymentLink` VARCHAR(191) NULL,
    ADD COLUMN `tax` DECIMAL(10, 2) NOT NULL DEFAULT 0,
    ADD COLUMN `total` DECIMAL(10, 2) NOT NULL,
    ADD COLUMN `updatedAt` DATETIME(3) NOT NULL,
    MODIFY `id` VARCHAR(191) NOT NULL,
    MODIFY `status` VARCHAR(191) NOT NULL DEFAULT 'Unpaid',
    MODIFY `discount` DECIMAL(10, 2) NOT NULL DEFAULT 0,
    MODIFY `subtotal` DECIMAL(10, 2) NOT NULL,
    ADD PRIMARY KEY (`id`);

-- AlterTable
ALTER TABLE `member` DROP COLUMN `branch_id`,
    DROP COLUMN `fat_percent`,
    DROP COLUMN `group_id`,
    DROP COLUMN `member_code`,
    DROP COLUMN `membership_status`,
    DROP COLUMN `middle_name`,
    DROP COLUMN `plan`,
    DROP COLUMN `user_id`,
    ADD COLUMN `address` VARCHAR(191) NULL,
    ADD COLUMN `branchId` INTEGER NULL,
    ADD COLUMN `city` VARCHAR(191) NULL,
    ADD COLUMN `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    ADD COLUMN `dateOfBirth` DATETIME(3) NULL,
    ADD COLUMN `email` VARCHAR(191) NOT NULL,
    ADD COLUMN `expireDate` DATETIME(3) NULL,
    ADD COLUMN `fat` DOUBLE NULL,
    ADD COLUMN `firstName` VARCHAR(191) NOT NULL,
    ADD COLUMN `gender` VARCHAR(191) NULL,
    ADD COLUMN `interestedIn` VARCHAR(191) NULL,
    ADD COLUMN `joiningDate` DATETIME(3) NULL,
    ADD COLUMN `lastName` VARCHAR(191) NOT NULL,
    ADD COLUMN `memberId` VARCHAR(191) NOT NULL,
    ADD COLUMN `membershipStatus` VARCHAR(191) NOT NULL DEFAULT 'Active',
    ADD COLUMN `notes` VARCHAR(191) NULL,
    ADD COLUMN `password` VARCHAR(191) NULL,
    ADD COLUMN `phone` VARCHAR(191) NULL,
    ADD COLUMN `photo` VARCHAR(191) NULL,
    ADD COLUMN `planId` VARCHAR(191) NULL,
    ADD COLUMN `preferredTime` DATETIME(3) NULL,
    ADD COLUMN `profilePicture` VARCHAR(191) NULL,
    ADD COLUMN `registeredAt` DATETIME(3) NULL,
    ADD COLUMN `state` VARCHAR(191) NULL,
    ADD COLUMN `type` VARCHAR(191) NOT NULL DEFAULT 'Member',
    ADD COLUMN `updatedAt` DATETIME(3) NOT NULL,
    ADD COLUMN `username` VARCHAR(191) NULL,
    ADD COLUMN `zipCode` VARCHAR(191) NULL,
    MODIFY `status` VARCHAR(191) NOT NULL DEFAULT 'Active',
    MODIFY `weight` DOUBLE NULL,
    MODIFY `height` DOUBLE NULL,
    MODIFY `chest` DOUBLE NULL,
    MODIFY `waist` DOUBLE NULL,
    MODIFY `arms` DOUBLE NULL,
    MODIFY `thigh` DOUBLE NULL;

-- AlterTable
ALTER TABLE `membershipplan` DROP PRIMARY KEY,
    DROP COLUMN `created_at`,
    DROP COLUMN `description`,
    DROP COLUMN `features`,
    DROP COLUMN `name`,
    DROP COLUMN `price`,
    DROP COLUMN `updated_at`,
    ADD COLUMN `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    ADD COLUMN `currency` VARCHAR(191) NOT NULL DEFAULT 'INR',
    ADD COLUMN `imageUrl` VARCHAR(191) NULL,
    ADD COLUMN `plan_description` VARCHAR(191) NULL,
    ADD COLUMN `plan_name` VARCHAR(191) NOT NULL,
    ADD COLUMN `price_cents` INTEGER NOT NULL,
    ADD COLUMN `updatedAt` DATETIME(3) NOT NULL,
    MODIFY `id` VARCHAR(191) NOT NULL,
    ADD PRIMARY KEY (`id`);

-- AlterTable
ALTER TABLE `notification` DROP COLUMN `created_at`,
    DROP COLUMN `staff_id`,
    DROP COLUMN `status`,
    DROP COLUMN `title`,
    ADD COLUMN `branchId` INTEGER NULL,
    ADD COLUMN `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    ADD COLUMN `text` VARCHAR(191) NOT NULL,
    ADD COLUMN `type` VARCHAR(191) NOT NULL,
    ADD COLUMN `updatedAt` DATETIME(3) NOT NULL;

-- AlterTable
ALTER TABLE `payment` DROP PRIMARY KEY,
    DROP COLUMN `created_at`,
    DROP COLUMN `invoice_id`,
    DROP COLUMN `invoice_no`,
    DROP COLUMN `member_id`,
    DROP COLUMN `payment_description`,
    DROP COLUMN `receipt_url`,
    DROP COLUMN `updated_at`,
    ADD COLUMN `branchId` INTEGER NULL,
    ADD COLUMN `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    ADD COLUMN `date` DATETIME(3) NOT NULL,
    ADD COLUMN `fee` DECIMAL(10, 2) NOT NULL DEFAULT 0,
    ADD COLUMN `invoiceId` VARCHAR(191) NOT NULL,
    ADD COLUMN `paymentId` VARCHAR(191) NOT NULL,
    ADD COLUMN `updatedAt` DATETIME(3) NOT NULL,
    MODIFY `id` VARCHAR(191) NOT NULL,
    MODIFY `method` VARCHAR(191) NOT NULL,
    MODIFY `status` VARCHAR(191) NOT NULL DEFAULT 'captured',
    ADD PRIMARY KEY (`id`);

-- AlterTable
ALTER TABLE `staff` DROP COLUMN `role`,
    DROP COLUMN `user_id`,
    ADD COLUMN `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    ADD COLUMN `dob` DATETIME(3) NULL,
    ADD COLUMN `email` VARCHAR(191) NOT NULL,
    ADD COLUMN `first_name` VARCHAR(191) NOT NULL,
    ADD COLUMN `gender` VARCHAR(191) NULL,
    ADD COLUMN `last_name` VARCHAR(191) NOT NULL,
    ADD COLUMN `password` VARCHAR(191) NULL,
    ADD COLUMN `phone` VARCHAR(191) NULL,
    ADD COLUMN `profile_photo` VARCHAR(191) NULL,
    ADD COLUMN `updatedAt` DATETIME(3) NOT NULL,
    ADD COLUMN `username` VARCHAR(191) NULL,
    MODIFY `status` VARCHAR(191) NOT NULL DEFAULT 'Active',
    MODIFY `join_date` DATETIME(3) NULL,
    MODIFY `salary_type` VARCHAR(191) NULL,
    MODIFY `fixed_salary` DOUBLE NULL,
    MODIFY `hourly_rate` DOUBLE NULL,
    MODIFY `commission_rate_percent` DOUBLE NULL,
    MODIFY `role_id` VARCHAR(191) NOT NULL;

-- AlterTable
ALTER TABLE `staffattendance` DROP COLUMN `check_in`,
    DROP COLUMN `check_out`,
    DROP COLUMN `shift`,
    DROP COLUMN `staff_id`,
    ADD COLUMN `branchId` INTEGER NULL,
    ADD COLUMN `checkInTime` DATETIME(3) NULL,
    ADD COLUMN `checkOutTime` DATETIME(3) NULL,
    ADD COLUMN `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    ADD COLUMN `deviceInfo` VARCHAR(191) NULL,
    ADD COLUMN `expiresAt` DATETIME(3) NULL,
    ADD COLUMN `issuedAt` DATETIME(3) NULL,
    ADD COLUMN `nonce` VARCHAR(191) NULL,
    ADD COLUMN `purpose` VARCHAR(191) NULL,
    ADD COLUMN `staffId` INTEGER NOT NULL,
    ADD COLUMN `updatedAt` DATETIME(3) NOT NULL,
    MODIFY `mode` ENUM('QR', 'Manual') NOT NULL DEFAULT 'QR',
    MODIFY `status` VARCHAR(191) NOT NULL;

-- AlterTable
ALTER TABLE `user` DROP COLUMN `created_at`,
    DROP COLUMN `dob`,
    DROP COLUMN `first_name`,
    DROP COLUMN `gender`,
    DROP COLUMN `last_name`,
    DROP COLUMN `name`,
    DROP COLUMN `phone`,
    DROP COLUMN `profile_photo`,
    DROP COLUMN `status`,
    DROP COLUMN `updated_at`,
    DROP COLUMN `username`,
    ADD COLUMN `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    ADD COLUMN `firstName` VARCHAR(191) NOT NULL,
    ADD COLUMN `lastName` VARCHAR(191) NOT NULL,
    ADD COLUMN `updatedAt` DATETIME(3) NOT NULL,
    MODIFY `email` VARCHAR(191) NOT NULL,
    MODIFY `password` VARCHAR(191) NOT NULL,
    MODIFY `role` ENUM('SUPERADMIN', 'ADMIN', 'GENERALTRAINER', 'PERSONALTRAINER', 'MEMBER', 'HOUSEKEEPING', 'RECEPTIONIST') NOT NULL DEFAULT 'MEMBER';

-- DropTable
DROP TABLE `campaign`;

-- DropTable
DROP TABLE `class`;

-- DropTable
DROP TABLE `dutyroster`;

-- DropTable
DROP TABLE `groups`;

-- DropTable
DROP TABLE `housekeepingattendance`;

-- DropTable
DROP TABLE `invoiceitem`;

-- DropTable
DROP TABLE `maintenance`;

-- DropTable
DROP TABLE `membership`;

-- DropTable
DROP TABLE `permission`;

-- DropTable
DROP TABLE `plan`;

-- DropTable
DROP TABLE `role`;

-- DropTable
DROP TABLE `rolepermission`;

-- DropTable
DROP TABLE `salaryrecord`;

-- DropTable
DROP TABLE `session`;

-- DropTable
DROP TABLE `shiftallocation`;

-- DropTable
DROP TABLE `task`;

-- DropTable
DROP TABLE `walkinregistration`;

-- CreateTable
CREATE TABLE `PasswordReset` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `email` VARCHAR(191) NOT NULL,
    `token` VARCHAR(191) NOT NULL,
    `expiresAt` DATETIME(3) NOT NULL,
    `used` BOOLEAN NOT NULL DEFAULT false,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `userId` INTEGER NULL,

    UNIQUE INDEX `PasswordReset_token_key`(`token`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `Feature` (
    `id` VARCHAR(191) NOT NULL,
    `name` VARCHAR(191) NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    UNIQUE INDEX `Feature_name_key`(`name`),
    INDEX `Feature_name_idx`(`name`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `MembershipPlanFeature` (
    `id` VARCHAR(191) NOT NULL,
    `membershipPlanId` VARCHAR(191) NOT NULL,
    `featureId` VARCHAR(191) NOT NULL,

    UNIQUE INDEX `MembershipPlanFeature_membershipPlanId_featureId_key`(`membershipPlanId`, `featureId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `Revenue` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `branchId` INTEGER NOT NULL,
    `date` DATETIME(3) NOT NULL,
    `revenue` DECIMAL(10, 2) NOT NULL,
    `target` DECIMAL(10, 2) NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    INDEX `Revenue_branchId_idx`(`branchId`),
    INDEX `Revenue_date_idx`(`date`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `Refund` (
    `id` VARCHAR(191) NOT NULL,
    `refundId` VARCHAR(191) NOT NULL,
    `paymentId` VARCHAR(191) NOT NULL,
    `amount` DECIMAL(10, 2) NOT NULL,
    `reason` VARCHAR(191) NOT NULL,
    `date` DATETIME(3) NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    UNIQUE INDEX `Refund_refundId_key`(`refundId`),
    INDEX `Refund_paymentId_idx`(`paymentId`),
    INDEX `Refund_date_idx`(`date`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `Payout` (
    `id` VARCHAR(191) NOT NULL,
    `payoutId` VARCHAR(191) NOT NULL,
    `utr` VARCHAR(191) NOT NULL,
    `amount` DECIMAL(10, 2) NOT NULL,
    `status` VARCHAR(191) NOT NULL DEFAULT 'processed',
    `date` DATETIME(3) NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    UNIQUE INDEX `Payout_payoutId_key`(`payoutId`),
    UNIQUE INDEX `Payout_utr_key`(`utr`),
    INDEX `Payout_status_idx`(`status`),
    INDEX `Payout_date_idx`(`date`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `GroupClassPlan` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `name` VARCHAR(191) NOT NULL,
    `sessions` INTEGER NOT NULL,
    `validityDays` INTEGER NOT NULL,
    `price` DECIMAL(10, 2) NOT NULL,
    `currency` VARCHAR(191) NOT NULL DEFAULT 'INR',
    `status` VARCHAR(191) NOT NULL DEFAULT 'active',
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    INDEX `GroupClassPlan_status_idx`(`status`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `PersonalTrainingPlan` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `name` VARCHAR(191) NOT NULL,
    `sessions` INTEGER NOT NULL,
    `validityDays` INTEGER NOT NULL,
    `price` DECIMAL(10, 2) NOT NULL,
    `currency` VARCHAR(191) NOT NULL DEFAULT 'INR',
    `status` VARCHAR(191) NOT NULL DEFAULT 'active',
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    INDEX `PersonalTrainingPlan_status_idx`(`status`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `GroupClassPurchase` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `memberId` INTEGER NOT NULL,
    `planId` INTEGER NOT NULL,
    `purchaseDate` DATETIME(3) NOT NULL,
    `expiryDate` DATETIME(3) NOT NULL,
    `sessionsBooked` INTEGER NOT NULL DEFAULT 0,
    `sessionsRemaining` INTEGER NOT NULL,
    `totalSessions` INTEGER NOT NULL,
    `status` VARCHAR(191) NOT NULL DEFAULT 'pending',
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    INDEX `GroupClassPurchase_memberId_idx`(`memberId`),
    INDEX `GroupClassPurchase_planId_idx`(`planId`),
    INDEX `GroupClassPurchase_status_idx`(`status`),
    INDEX `GroupClassPurchase_expiryDate_idx`(`expiryDate`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `PersonalTrainingPurchase` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `memberId` INTEGER NOT NULL,
    `planId` INTEGER NOT NULL,
    `purchaseDate` DATETIME(3) NOT NULL,
    `expiryDate` DATETIME(3) NOT NULL,
    `sessionsBooked` INTEGER NOT NULL DEFAULT 0,
    `sessionsRemaining` INTEGER NOT NULL,
    `totalSessions` INTEGER NOT NULL,
    `status` VARCHAR(191) NOT NULL DEFAULT 'pending',
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    INDEX `PersonalTrainingPurchase_memberId_idx`(`memberId`),
    INDEX `PersonalTrainingPurchase_planId_idx`(`planId`),
    INDEX `PersonalTrainingPurchase_status_idx`(`status`),
    INDEX `PersonalTrainingPurchase_expiryDate_idx`(`expiryDate`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `GroupClass` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `classScheduleId` VARCHAR(191) NULL,
    `name` VARCHAR(191) NOT NULL,
    `trainerId` INTEGER NULL,
    `date` DATETIME(3) NOT NULL,
    `startTime` VARCHAR(191) NOT NULL,
    `endTime` VARCHAR(191) NOT NULL,
    `duration` INTEGER NOT NULL,
    `roomId` INTEGER NULL,
    `maxCapacity` INTEGER NOT NULL,
    `bookedSeats` INTEGER NOT NULL DEFAULT 0,
    `price` DECIMAL(10, 2) NOT NULL DEFAULT 0,
    `description` VARCHAR(191) NULL,
    `status` ENUM('Upcoming', 'Completed', 'Cancelled') NOT NULL DEFAULT 'Upcoming',
    `branchId` INTEGER NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    INDEX `GroupClass_branchId_idx`(`branchId`),
    INDEX `GroupClass_trainerId_idx`(`trainerId`),
    INDEX `GroupClass_date_idx`(`date`),
    INDEX `GroupClass_status_idx`(`status`),
    INDEX `GroupClass_name_idx`(`name`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `ClassParticipant` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `groupClassId` INTEGER NOT NULL,
    `memberId` INTEGER NOT NULL,
    `attended` BOOLEAN NOT NULL DEFAULT false,
    `registeredAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    INDEX `ClassParticipant_groupClassId_idx`(`groupClassId`),
    INDEX `ClassParticipant_memberId_idx`(`memberId`),
    INDEX `ClassParticipant_attended_idx`(`attended`),
    UNIQUE INDEX `ClassParticipant_groupClassId_memberId_key`(`groupClassId`, `memberId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `Message` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `memberId` INTEGER NOT NULL,
    `trainerId` INTEGER NOT NULL,
    `text` VARCHAR(191) NOT NULL,
    `timestamp` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `sender` ENUM('member', 'trainer') NOT NULL,
    `read` BOOLEAN NOT NULL DEFAULT false,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    INDEX `Message_memberId_idx`(`memberId`),
    INDEX `Message_trainerId_idx`(`trainerId`),
    INDEX `Message_timestamp_idx`(`timestamp`),
    INDEX `Message_sender_idx`(`sender`),
    INDEX `Message_read_idx`(`read`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `Room` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `name` VARCHAR(191) NOT NULL,
    `description` VARCHAR(191) NULL,
    `capacity` INTEGER NULL,
    `branchId` INTEGER NULL,
    `status` VARCHAR(191) NOT NULL DEFAULT 'active',
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    UNIQUE INDEX `Room_name_key`(`name`),
    INDEX `Room_branchId_idx`(`branchId`),
    INDEX `Room_status_idx`(`status`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `SmsTemplate` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `name` VARCHAR(191) NOT NULL,
    `content` VARCHAR(191) NOT NULL,
    `variables` VARCHAR(191) NULL,
    `status` VARCHAR(191) NOT NULL DEFAULT 'active',
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    INDEX `SmsTemplate_status_idx`(`status`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `EmailTemplate` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `name` VARCHAR(191) NOT NULL,
    `subject` VARCHAR(191) NOT NULL,
    `content` VARCHAR(191) NOT NULL,
    `variables` VARCHAR(191) NULL,
    `status` VARCHAR(191) NOT NULL DEFAULT 'active',
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    INDEX `EmailTemplate_status_idx`(`status`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `CommunicationGroup` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `name` VARCHAR(191) NOT NULL,
    `description` VARCHAR(191) NULL,
    `type` VARCHAR(191) NOT NULL DEFAULT 'manual',
    `criteria` VARCHAR(191) NULL,
    `branchId` INTEGER NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    INDEX `CommunicationGroup_branchId_idx`(`branchId`),
    INDEX `CommunicationGroup_type_idx`(`type`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `CommunicationGroupMember` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `communicationGroupId` INTEGER NOT NULL,
    `memberId` INTEGER NOT NULL,
    `addedAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),

    INDEX `CommunicationGroupMember_communicationGroupId_idx`(`communicationGroupId`),
    INDEX `CommunicationGroupMember_memberId_idx`(`memberId`),
    UNIQUE INDEX `CommunicationGroupMember_communicationGroupId_memberId_key`(`communicationGroupId`, `memberId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `SmsHistory` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `memberId` INTEGER NULL,
    `phone` VARCHAR(191) NOT NULL,
    `message` VARCHAR(191) NOT NULL,
    `status` VARCHAR(191) NOT NULL DEFAULT 'sent',
    `provider` VARCHAR(191) NULL,
    `messageId` VARCHAR(191) NULL,
    `cost` DECIMAL(5, 2) NOT NULL DEFAULT 0,
    `error` VARCHAR(191) NULL,
    `sentAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `deliveredAt` DATETIME(3) NULL,
    `branchId` INTEGER NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    INDEX `SmsHistory_memberId_idx`(`memberId`),
    INDEX `SmsHistory_branchId_idx`(`branchId`),
    INDEX `SmsHistory_status_idx`(`status`),
    INDEX `SmsHistory_sentAt_idx`(`sentAt`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `EmailHistory` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `memberId` INTEGER NULL,
    `email` VARCHAR(191) NOT NULL,
    `subject` VARCHAR(191) NOT NULL,
    `content` VARCHAR(191) NOT NULL,
    `status` VARCHAR(191) NOT NULL DEFAULT 'sent',
    `provider` VARCHAR(191) NULL,
    `messageId` VARCHAR(191) NULL,
    `attachments` VARCHAR(191) NULL,
    `openedAt` DATETIME(3) NULL,
    `clickedAt` DATETIME(3) NULL,
    `error` VARCHAR(191) NULL,
    `sentAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `branchId` INTEGER NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    INDEX `EmailHistory_memberId_idx`(`memberId`),
    INDEX `EmailHistory_branchId_idx`(`branchId`),
    INDEX `EmailHistory_status_idx`(`status`),
    INDEX `EmailHistory_sentAt_idx`(`sentAt`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `StaffShift` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `staffId` INTEGER NOT NULL,
    `date` DATETIME(3) NOT NULL,
    `startTime` VARCHAR(191) NOT NULL,
    `endTime` VARCHAR(191) NOT NULL,
    `location` VARCHAR(191) NOT NULL,
    `role` VARCHAR(191) NOT NULL,
    `confirmed` BOOLEAN NOT NULL DEFAULT false,
    `type` VARCHAR(191) NOT NULL,
    `branchId` INTEGER NULL,
    `status` ENUM('Pending', 'Confirmed') NOT NULL DEFAULT 'Pending',
    `notes` VARCHAR(191) NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    INDEX `StaffShift_staffId_idx`(`staffId`),
    INDEX `StaffShift_branchId_idx`(`branchId`),
    INDEX `StaffShift_date_idx`(`date`),
    INDEX `StaffShift_status_idx`(`status`),
    INDEX `StaffShift_confirmed_idx`(`confirmed`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `ShiftSwapRequest` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `shiftId` INTEGER NOT NULL,
    `requesterId` INTEGER NOT NULL,
    `targetId` INTEGER NOT NULL,
    `reason` VARCHAR(191) NULL,
    `status` ENUM('Pending', 'Approved', 'Rejected') NOT NULL DEFAULT 'Pending',
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    INDEX `ShiftSwapRequest_shiftId_idx`(`shiftId`),
    INDEX `ShiftSwapRequest_requesterId_idx`(`requesterId`),
    INDEX `ShiftSwapRequest_targetId_idx`(`targetId`),
    INDEX `ShiftSwapRequest_status_idx`(`status`),
    UNIQUE INDEX `ShiftSwapRequest_shiftId_requesterId_targetId_key`(`shiftId`, `requesterId`, `targetId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `StaffNotification` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `staffId` INTEGER NOT NULL,
    `type` VARCHAR(191) NOT NULL,
    `title` VARCHAR(191) NOT NULL,
    `message` VARCHAR(191) NOT NULL,
    `read` BOOLEAN NOT NULL DEFAULT false,
    `data` JSON NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    INDEX `StaffNotification_staffId_idx`(`staffId`),
    INDEX `StaffNotification_type_idx`(`type`),
    INDEX `StaffNotification_read_idx`(`read`),
    INDEX `StaffNotification_createdAt_idx`(`createdAt`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `HouseKeepingTask` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `category` ENUM('cleaning', 'maintenance') NOT NULL,
    `title` VARCHAR(191) NOT NULL,
    `description` VARCHAR(191) NULL,
    `completed` BOOLEAN NOT NULL DEFAULT false,
    `branchId` INTEGER NULL,
    `assignedTo` INTEGER NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    INDEX `HouseKeepingTask_branchId_idx`(`branchId`),
    INDEX `HouseKeepingTask_assignedTo_idx`(`assignedTo`),
    INDEX `HouseKeepingTask_completed_idx`(`completed`),
    INDEX `HouseKeepingTask_category_idx`(`category`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `HouseKeepingNotification` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `type` VARCHAR(191) NOT NULL,
    `title` VARCHAR(191) NOT NULL,
    `message` VARCHAR(191) NOT NULL,
    `timestamp` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `read` BOOLEAN NOT NULL DEFAULT false,
    `priority` ENUM('normal', 'high', 'critical') NOT NULL DEFAULT 'normal',
    `branchId` INTEGER NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    INDEX `HouseKeepingNotification_branchId_idx`(`branchId`),
    INDEX `HouseKeepingNotification_type_idx`(`type`),
    INDEX `HouseKeepingNotification_read_idx`(`read`),
    INDEX `HouseKeepingNotification_priority_idx`(`priority`),
    INDEX `HouseKeepingNotification_timestamp_idx`(`timestamp`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `ClassReport` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `classId` INTEGER NOT NULL,
    `date` DATETIME(3) NOT NULL,
    `totalStudents` INTEGER NOT NULL,
    `presentStudents` INTEGER NOT NULL,
    `avgRating` DOUBLE NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    INDEX `ClassReport_classId_idx`(`classId`),
    INDEX `ClassReport_date_idx`(`date`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `Group` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `name` VARCHAR(191) NOT NULL,
    `totalMembers` INTEGER NOT NULL DEFAULT 0,
    `photo` VARCHAR(191) NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    UNIQUE INDEX `Group_name_key`(`name`),
    INDEX `Group_name_idx`(`name`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `Feedback` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `memberId` INTEGER NOT NULL,
    `date` DATETIME(3) NOT NULL,
    `type` VARCHAR(191) NOT NULL,
    `subject` VARCHAR(191) NOT NULL,
    `message` VARCHAR(191) NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    INDEX `Feedback_memberId_idx`(`memberId`),
    INDEX `Feedback_date_idx`(`date`),
    INDEX `Feedback_type_idx`(`type`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `ClassSchedule` (
    `class_id` VARCHAR(191) NOT NULL,
    `class_name` VARCHAR(191) NOT NULL,
    `trainer_id` INTEGER NULL,
    `date` DATETIME(3) NOT NULL,
    `time` VARCHAR(191) NOT NULL,
    `schedule_day` ENUM('Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday') NOT NULL,
    `total_sheets` INTEGER NOT NULL,
    `status` ENUM('Active', 'Inactive') NOT NULL DEFAULT 'Active',
    `branch_id` INTEGER NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    INDEX `ClassSchedule_branch_id_idx`(`branch_id`),
    INDEX `ClassSchedule_trainer_id_idx`(`trainer_id`),
    INDEX `ClassSchedule_date_idx`(`date`),
    INDEX `ClassSchedule_status_idx`(`status`),
    INDEX `ClassSchedule_schedule_day_idx`(`schedule_day`),
    PRIMARY KEY (`class_id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `PersonalTrainerSession` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `sessionId` VARCHAR(191) NULL,
    `trainerId` INTEGER NOT NULL,
    `trainerName` VARCHAR(191) NOT NULL,
    `memberId` INTEGER NOT NULL,
    `memberName` VARCHAR(191) NOT NULL,
    `date` DATETIME(3) NOT NULL,
    `time` VARCHAR(191) NOT NULL,
    `duration` INTEGER NOT NULL DEFAULT 60,
    `status` ENUM('Upcoming', 'Completed', 'Cancelled') NOT NULL DEFAULT 'Upcoming',
    `type` ENUM('Personal_Training', 'HIIT_Class', 'Yoga_Class', 'Strength_Training', 'Flexibility_Training') NOT NULL DEFAULT 'Personal_Training',
    `notes` VARCHAR(191) NULL,
    `location` ENUM('Gym_Floor', 'Studio_A', 'Studio_B', 'Studio_C') NOT NULL DEFAULT 'Gym_Floor',
    `branchId` INTEGER NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    UNIQUE INDEX `PersonalTrainerSession_sessionId_key`(`sessionId`),
    INDEX `PersonalTrainerSession_trainerId_idx`(`trainerId`),
    INDEX `PersonalTrainerSession_memberId_idx`(`memberId`),
    INDEX `PersonalTrainerSession_branchId_idx`(`branchId`),
    INDEX `PersonalTrainerSession_date_idx`(`date`),
    INDEX `PersonalTrainerSession_status_idx`(`status`),
    INDEX `PersonalTrainerSession_type_idx`(`type`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `PersonalTrainingBooking` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `username` VARCHAR(191) NOT NULL,
    `trainer` VARCHAR(191) NOT NULL,
    `type` VARCHAR(191) NULL,
    `date` VARCHAR(191) NULL,
    `time` VARCHAR(191) NULL,
    `price` VARCHAR(191) NULL,
    `paymentStatus` ENUM('Pending', 'Completed', 'Paid', 'Unpaid', 'Refunded') NOT NULL DEFAULT 'Paid',
    `bookingStatus` ENUM('Booked', 'Completed', 'Canceled', 'Confirmed', 'Cancelled') NOT NULL DEFAULT 'Booked',
    `branchId` INTEGER NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    INDEX `PersonalTrainingBooking_branchId_idx`(`branchId`),
    INDEX `PersonalTrainingBooking_username_idx`(`username`),
    INDEX `PersonalTrainingBooking_paymentStatus_idx`(`paymentStatus`),
    INDEX `PersonalTrainingBooking_bookingStatus_idx`(`bookingStatus`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `MembershipPayment` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `memberId` INTEGER NOT NULL,
    `planId` VARCHAR(191) NOT NULL,
    `amount` VARCHAR(191) NOT NULL,
    `paidAmount` VARCHAR(191) NOT NULL,
    `dueAmount` VARCHAR(191) NOT NULL,
    `startDate` DATETIME(3) NOT NULL,
    `endDate` DATETIME(3) NOT NULL,
    `paymentStatus` ENUM('Pending', 'Completed', 'Paid', 'Unpaid', 'Refunded') NOT NULL DEFAULT 'Pending',
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    INDEX `MembershipPayment_memberId_idx`(`memberId`),
    INDEX `MembershipPayment_planId_idx`(`planId`),
    INDEX `MembershipPayment_paymentStatus_idx`(`paymentStatus`),
    INDEX `MembershipPayment_startDate_idx`(`startDate`),
    INDEX `MembershipPayment_endDate_idx`(`endDate`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateIndex
CREATE UNIQUE INDEX `Attendance_attendanceId_key` ON `Attendance`(`attendanceId`);

-- CreateIndex
CREATE INDEX `Attendance_memberId_idx` ON `Attendance`(`memberId`);

-- CreateIndex
CREATE INDEX `Attendance_branchId_idx` ON `Attendance`(`branchId`);

-- CreateIndex
CREATE INDEX `Attendance_checkInTime_idx` ON `Attendance`(`checkInTime`);

-- CreateIndex
CREATE INDEX `Attendance_mode_idx` ON `Attendance`(`mode`);

-- CreateIndex
CREATE INDEX `Attendance_status_idx` ON `Attendance`(`status`);

-- CreateIndex
CREATE UNIQUE INDEX `Booking_sessionId_key` ON `Booking`(`sessionId`);

-- CreateIndex
CREATE INDEX `Booking_memberId_idx` ON `Booking`(`memberId`);

-- CreateIndex
CREATE INDEX `Booking_groupClassId_idx` ON `Booking`(`groupClassId`);

-- CreateIndex
CREATE INDEX `Booking_trainerId_idx` ON `Booking`(`trainerId`);

-- CreateIndex
CREATE INDEX `Booking_branchId_idx` ON `Booking`(`branchId`);

-- CreateIndex
CREATE INDEX `Booking_sessionDate_idx` ON `Booking`(`sessionDate`);

-- CreateIndex
CREATE INDEX `Booking_bookingStatus_idx` ON `Booking`(`bookingStatus`);

-- CreateIndex
CREATE INDEX `Booking_paymentStatus_idx` ON `Booking`(`paymentStatus`);

-- CreateIndex
CREATE INDEX `Branch_code_idx` ON `Branch`(`code`);

-- CreateIndex
CREATE INDEX `Branch_username_idx` ON `Branch`(`username`);

-- CreateIndex
CREATE INDEX `Branch_status_idx` ON `Branch`(`status`);

-- CreateIndex
CREATE UNIQUE INDEX `Invoice_invoiceId_key` ON `Invoice`(`invoiceId`);

-- CreateIndex
CREATE INDEX `Invoice_branchId_idx` ON `Invoice`(`branchId`);

-- CreateIndex
CREATE INDEX `Invoice_memberId_idx` ON `Invoice`(`memberId`);

-- CreateIndex
CREATE INDEX `Invoice_status_idx` ON `Invoice`(`status`);

-- CreateIndex
CREATE INDEX `Invoice_date_idx` ON `Invoice`(`date`);

-- CreateIndex
CREATE INDEX `Invoice_dueDate_idx` ON `Invoice`(`dueDate`);

-- CreateIndex
CREATE UNIQUE INDEX `Member_memberId_key` ON `Member`(`memberId`);

-- CreateIndex
CREATE UNIQUE INDEX `Member_email_key` ON `Member`(`email`);

-- CreateIndex
CREATE UNIQUE INDEX `Member_username_key` ON `Member`(`username`);

-- CreateIndex
CREATE INDEX `Member_branchId_idx` ON `Member`(`branchId`);

-- CreateIndex
CREATE INDEX `Member_planId_idx` ON `Member`(`planId`);

-- CreateIndex
CREATE INDEX `Member_status_idx` ON `Member`(`status`);

-- CreateIndex
CREATE INDEX `Member_membershipStatus_idx` ON `Member`(`membershipStatus`);

-- CreateIndex
CREATE INDEX `Member_email_idx` ON `Member`(`email`);

-- CreateIndex
CREATE INDEX `Member_username_idx` ON `Member`(`username`);

-- CreateIndex
CREATE INDEX `MembershipPlan_plan_name_idx` ON `MembershipPlan`(`plan_name`);

-- CreateIndex
CREATE INDEX `MembershipPlan_status_idx` ON `MembershipPlan`(`status`);

-- CreateIndex
CREATE INDEX `Notification_branchId_idx` ON `Notification`(`branchId`);

-- CreateIndex
CREATE INDEX `Notification_type_idx` ON `Notification`(`type`);

-- CreateIndex
CREATE UNIQUE INDEX `Payment_paymentId_key` ON `Payment`(`paymentId`);

-- CreateIndex
CREATE INDEX `Payment_invoiceId_idx` ON `Payment`(`invoiceId`);

-- CreateIndex
CREATE INDEX `Payment_branchId_idx` ON `Payment`(`branchId`);

-- CreateIndex
CREATE INDEX `Payment_status_idx` ON `Payment`(`status`);

-- CreateIndex
CREATE INDEX `Payment_date_idx` ON `Payment`(`date`);

-- CreateIndex
CREATE UNIQUE INDEX `Staff_email_key` ON `Staff`(`email`);

-- CreateIndex
CREATE UNIQUE INDEX `Staff_username_key` ON `Staff`(`username`);

-- CreateIndex
CREATE INDEX `Staff_status_idx` ON `Staff`(`status`);

-- CreateIndex
CREATE INDEX `Staff_email_idx` ON `Staff`(`email`);

-- CreateIndex
CREATE INDEX `Staff_username_idx` ON `Staff`(`username`);

-- CreateIndex
CREATE INDEX `StaffAttendance_staffId_idx` ON `StaffAttendance`(`staffId`);

-- CreateIndex
CREATE INDEX `StaffAttendance_branchId_idx` ON `StaffAttendance`(`branchId`);

-- CreateIndex
CREATE INDEX `StaffAttendance_date_idx` ON `StaffAttendance`(`date`);

-- CreateIndex
CREATE INDEX `StaffAttendance_status_idx` ON `StaffAttendance`(`status`);

-- CreateIndex
CREATE INDEX `StaffAttendance_mode_idx` ON `StaffAttendance`(`mode`);

-- AddForeignKey
ALTER TABLE `PasswordReset` ADD CONSTRAINT `PasswordReset_userId_fkey` FOREIGN KEY (`userId`) REFERENCES `User`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Staff` ADD CONSTRAINT `Staff_branch_id_fkey` FOREIGN KEY (`branch_id`) REFERENCES `Branch`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Member` ADD CONSTRAINT `Member_branchId_fkey` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Member` ADD CONSTRAINT `Member_planId_fkey` FOREIGN KEY (`planId`) REFERENCES `MembershipPlan`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `MembershipPlanFeature` ADD CONSTRAINT `MembershipPlanFeature_membershipPlanId_fkey` FOREIGN KEY (`membershipPlanId`) REFERENCES `MembershipPlan`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `MembershipPlanFeature` ADD CONSTRAINT `MembershipPlanFeature_featureId_fkey` FOREIGN KEY (`featureId`) REFERENCES `Feature`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Revenue` ADD CONSTRAINT `Revenue_branchId_fkey` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Attendance` ADD CONSTRAINT `Attendance_memberId_fkey` FOREIGN KEY (`memberId`) REFERENCES `Member`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Attendance` ADD CONSTRAINT `Attendance_branchId_fkey` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Attendance` ADD CONSTRAINT `Attendance_groupClassPurchaseId_fkey` FOREIGN KEY (`groupClassPurchaseId`) REFERENCES `GroupClassPurchase`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Attendance` ADD CONSTRAINT `Attendance_personalTrainingPurchaseId_fkey` FOREIGN KEY (`personalTrainingPurchaseId`) REFERENCES `PersonalTrainingPurchase`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Notification` ADD CONSTRAINT `Notification_branchId_fkey` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Invoice` ADD CONSTRAINT `Invoice_branchId_fkey` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Invoice` ADD CONSTRAINT `Invoice_memberId_fkey` FOREIGN KEY (`memberId`) REFERENCES `Member`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Payment` ADD CONSTRAINT `Payment_invoiceId_fkey` FOREIGN KEY (`invoiceId`) REFERENCES `Invoice`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Payment` ADD CONSTRAINT `Payment_branchId_fkey` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Refund` ADD CONSTRAINT `Refund_paymentId_fkey` FOREIGN KEY (`paymentId`) REFERENCES `Payment`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `GroupClassPurchase` ADD CONSTRAINT `GroupClassPurchase_memberId_fkey` FOREIGN KEY (`memberId`) REFERENCES `Member`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `GroupClassPurchase` ADD CONSTRAINT `GroupClassPurchase_planId_fkey` FOREIGN KEY (`planId`) REFERENCES `GroupClassPlan`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `PersonalTrainingPurchase` ADD CONSTRAINT `PersonalTrainingPurchase_memberId_fkey` FOREIGN KEY (`memberId`) REFERENCES `Member`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `PersonalTrainingPurchase` ADD CONSTRAINT `PersonalTrainingPurchase_planId_fkey` FOREIGN KEY (`planId`) REFERENCES `PersonalTrainingPlan`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `GroupClass` ADD CONSTRAINT `GroupClass_trainerId_fkey` FOREIGN KEY (`trainerId`) REFERENCES `Staff`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `GroupClass` ADD CONSTRAINT `GroupClass_roomId_fkey` FOREIGN KEY (`roomId`) REFERENCES `Room`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `GroupClass` ADD CONSTRAINT `GroupClass_branchId_fkey` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Booking` ADD CONSTRAINT `Booking_memberId_fkey` FOREIGN KEY (`memberId`) REFERENCES `Member`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Booking` ADD CONSTRAINT `Booking_groupClassId_fkey` FOREIGN KEY (`groupClassId`) REFERENCES `GroupClass`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Booking` ADD CONSTRAINT `Booking_trainerId_fkey` FOREIGN KEY (`trainerId`) REFERENCES `Staff`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Booking` ADD CONSTRAINT `Booking_branchId_fkey` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `ClassParticipant` ADD CONSTRAINT `ClassParticipant_groupClassId_fkey` FOREIGN KEY (`groupClassId`) REFERENCES `GroupClass`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `ClassParticipant` ADD CONSTRAINT `ClassParticipant_memberId_fkey` FOREIGN KEY (`memberId`) REFERENCES `Member`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Message` ADD CONSTRAINT `Message_memberId_fkey` FOREIGN KEY (`memberId`) REFERENCES `Member`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Message` ADD CONSTRAINT `Message_trainerId_fkey` FOREIGN KEY (`trainerId`) REFERENCES `Staff`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Room` ADD CONSTRAINT `Room_branchId_fkey` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `CommunicationGroup` ADD CONSTRAINT `CommunicationGroup_branchId_fkey` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `CommunicationGroupMember` ADD CONSTRAINT `CommunicationGroupMember_communicationGroupId_fkey` FOREIGN KEY (`communicationGroupId`) REFERENCES `CommunicationGroup`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `CommunicationGroupMember` ADD CONSTRAINT `CommunicationGroupMember_memberId_fkey` FOREIGN KEY (`memberId`) REFERENCES `Member`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `SmsHistory` ADD CONSTRAINT `SmsHistory_memberId_fkey` FOREIGN KEY (`memberId`) REFERENCES `Member`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `SmsHistory` ADD CONSTRAINT `SmsHistory_branchId_fkey` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `EmailHistory` ADD CONSTRAINT `EmailHistory_memberId_fkey` FOREIGN KEY (`memberId`) REFERENCES `Member`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `EmailHistory` ADD CONSTRAINT `EmailHistory_branchId_fkey` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `StaffShift` ADD CONSTRAINT `StaffShift_staffId_fkey` FOREIGN KEY (`staffId`) REFERENCES `Staff`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `StaffShift` ADD CONSTRAINT `StaffShift_branchId_fkey` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `StaffAttendance` ADD CONSTRAINT `StaffAttendance_staffId_fkey` FOREIGN KEY (`staffId`) REFERENCES `Staff`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `StaffAttendance` ADD CONSTRAINT `StaffAttendance_branchId_fkey` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `ShiftSwapRequest` ADD CONSTRAINT `ShiftSwapRequest_shiftId_fkey` FOREIGN KEY (`shiftId`) REFERENCES `StaffShift`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `ShiftSwapRequest` ADD CONSTRAINT `ShiftSwapRequest_requesterId_fkey` FOREIGN KEY (`requesterId`) REFERENCES `Staff`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `ShiftSwapRequest` ADD CONSTRAINT `ShiftSwapRequest_targetId_fkey` FOREIGN KEY (`targetId`) REFERENCES `Staff`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `StaffNotification` ADD CONSTRAINT `StaffNotification_staffId_fkey` FOREIGN KEY (`staffId`) REFERENCES `Staff`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `HouseKeepingTask` ADD CONSTRAINT `HouseKeepingTask_branchId_fkey` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `HouseKeepingTask` ADD CONSTRAINT `HouseKeepingTask_assignedTo_fkey` FOREIGN KEY (`assignedTo`) REFERENCES `Staff`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `HouseKeepingNotification` ADD CONSTRAINT `HouseKeepingNotification_branchId_fkey` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `ClassReport` ADD CONSTRAINT `ClassReport_classId_fkey` FOREIGN KEY (`classId`) REFERENCES `GroupClass`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Feedback` ADD CONSTRAINT `Feedback_memberId_fkey` FOREIGN KEY (`memberId`) REFERENCES `Member`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `ClassSchedule` ADD CONSTRAINT `ClassSchedule_trainer_id_fkey` FOREIGN KEY (`trainer_id`) REFERENCES `Staff`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `ClassSchedule` ADD CONSTRAINT `ClassSchedule_branch_id_fkey` FOREIGN KEY (`branch_id`) REFERENCES `Branch`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `PersonalTrainerSession` ADD CONSTRAINT `PersonalTrainerSession_trainerId_fkey` FOREIGN KEY (`trainerId`) REFERENCES `Staff`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `PersonalTrainerSession` ADD CONSTRAINT `PersonalTrainerSession_memberId_fkey` FOREIGN KEY (`memberId`) REFERENCES `Member`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `PersonalTrainerSession` ADD CONSTRAINT `PersonalTrainerSession_branchId_fkey` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `PersonalTrainingBooking` ADD CONSTRAINT `PersonalTrainingBooking_branchId_fkey` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `MembershipPayment` ADD CONSTRAINT `MembershipPayment_memberId_fkey` FOREIGN KEY (`memberId`) REFERENCES `Member`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `MembershipPayment` ADD CONSTRAINT `MembershipPayment_planId_fkey` FOREIGN KEY (`planId`) REFERENCES `MembershipPlan`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- RedefineIndex
CREATE UNIQUE INDEX `Branch_code_key` ON `Branch`(`code`);
DROP INDEX `branch_code_key` ON `branch`;

-- RedefineIndex
CREATE UNIQUE INDEX `Branch_username_key` ON `Branch`(`username`);
DROP INDEX `branch_username_key` ON `branch`;

-- RedefineIndex
CREATE INDEX `Staff_branch_id_idx` ON `Staff`(`branch_id`);
DROP INDEX `staff_branch_id_idx` ON `staff`;

-- RedefineIndex
CREATE INDEX `Staff_role_id_idx` ON `Staff`(`role_id`);
DROP INDEX `staff_role_id_idx` ON `staff`;

-- RedefineIndex
CREATE UNIQUE INDEX `Staff_staff_id_key` ON `Staff`(`staff_id`);
DROP INDEX `staff_staff_id_key` ON `staff`;
