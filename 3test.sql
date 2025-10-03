/*
 Navicat Premium Dump SQL

 Source Server         : skez
 Source Server Type    : MySQL
 Source Server Version : 90400 (9.4.0)
 Source Host           : interchange.proxy.rlwy.net:27959
 Source Schema         : test

 Target Server Type    : MySQL
 Target Server Version : 90400 (9.4.0)
 File Encoding         : 65001

 Date: 18/09/2025 22:39:49
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for bed
-- ----------------------------
DROP TABLE IF EXISTS `bed`;
CREATE TABLE `bed`  (
  `bed_id` int NOT NULL AUTO_INCREMENT,
  `department_building_id` int NOT NULL,
  `patient_id` int NULL DEFAULT NULL,
  `sensor_id` int NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`bed_id`) USING BTREE,
  INDEX `fk_bed_department_building`(`department_building_id` ASC) USING BTREE,
  CONSTRAINT `fk_bed_department_building` FOREIGN KEY (`department_building_id`) REFERENCES `department_building` (`department_building_id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of bed
-- ----------------------------
INSERT INTO `bed` VALUES (1, 1, NULL, NULL, '2025-09-15 04:34:07', '2025-09-15 04:34:07');
INSERT INTO `bed` VALUES (2, 2, NULL, NULL, '2025-09-15 04:34:17', '2025-09-15 04:34:17');
INSERT INTO `bed` VALUES (3, 27, NULL, NULL, '2025-09-15 04:34:29', '2025-09-15 04:34:29');
INSERT INTO `bed` VALUES (4, 28, NULL, NULL, '2025-09-15 04:34:36', '2025-09-15 04:34:36');
INSERT INTO `bed` VALUES (5, 1, NULL, NULL, '2025-09-16 05:53:33', '2025-09-16 05:53:33');

-- ----------------------------
-- Table structure for bed_assignments
-- ----------------------------
DROP TABLE IF EXISTS `bed_assignments`;
CREATE TABLE `bed_assignments`  (
  `assignment_id` int NOT NULL AUTO_INCREMENT,
  `patient_id` int NOT NULL,
  `bed_id` int NOT NULL,
  `status` enum('active','transferred','discharged') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `assigned_at` datetime NOT NULL,
  `transferred_at` datetime NULL DEFAULT NULL,
  `notes` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `assigned_by` int NOT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`assignment_id`) USING BTREE,
  INDEX `idx_patient_id`(`patient_id` ASC) USING BTREE,
  INDEX `idx_bed_id`(`bed_id` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE,
  INDEX `idx_assigned_at`(`assigned_at` ASC) USING BTREE,
  INDEX `fk_bed_assignment_user`(`assigned_by` ASC) USING BTREE,
  CONSTRAINT `fk_bed_assignment_bed` FOREIGN KEY (`bed_id`) REFERENCES `bed` (`bed_id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `fk_bed_assignment_patient` FOREIGN KEY (`patient_id`) REFERENCES `patient` (`patient_id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `fk_bed_assignment_user` FOREIGN KEY (`assigned_by`) REFERENCES `user` (`user_id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = 'ตารางสำหรับจัดการการ assign ผู้ป่วยเข้าเตียง' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of bed_assignments
-- ----------------------------
INSERT INTO `bed_assignments` VALUES (1, 1, 1, 'active', '2025-09-15 08:00:00', NULL, 'Initial assignment', 1, '2025-09-15 08:00:00', '2025-09-15 08:00:00');
INSERT INTO `bed_assignments` VALUES (2, 4, 2, 'active', '2025-09-15 10:30:00', NULL, 'Emergency admission', 2, '2025-09-15 10:30:00', '2025-09-15 10:30:00');
INSERT INTO `bed_assignments` VALUES (3, 9, 3, 'transferred', '2025-09-15 14:00:00', '2025-09-16 09:30:00', 'Transferred to ICU', 3, '2025-09-15 14:00:00', '2025-09-16 09:30:00');
INSERT INTO `bed_assignments` VALUES (4, 9, 4, 'active', '2025-09-16 09:30:00', NULL, 'Transferred from bed 3', 3, '2025-09-16 09:30:00', '2025-09-16 09:30:00');
INSERT INTO `bed_assignments` VALUES (5, 12, 5, 'active', '2025-09-16 12:15:00', NULL, 'Regular admission', 5, '2025-09-16 12:15:00', '2025-09-16 12:15:00');

-- ----------------------------
-- Table structure for bed_sensors
-- ----------------------------
DROP TABLE IF EXISTS `bed_sensors`;
CREATE TABLE `bed_sensors`  (
  `bed_sensor_id` int NOT NULL AUTO_INCREMENT,
  `bed_id` int NOT NULL,
  `sensor_id` int NOT NULL,
  `sensor_type_id` int NOT NULL,
  `installation_date` datetime NOT NULL,
  `last_maintenance` datetime NULL DEFAULT NULL,
  `calibration_data` json NULL,
  `status` enum('active','inactive','maintenance','error') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `installed_by` int NOT NULL,
  `notes` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`bed_sensor_id`) USING BTREE,
  UNIQUE INDEX `uk_bed_sensor`(`bed_id` ASC, `sensor_id` ASC) USING BTREE,
  INDEX `idx_bed_id`(`bed_id` ASC) USING BTREE,
  INDEX `idx_sensor_id`(`sensor_id` ASC) USING BTREE,
  INDEX `idx_sensor_type_id`(`sensor_type_id` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE,
  INDEX `fk_bed_sensor_user`(`installed_by` ASC) USING BTREE,
  CONSTRAINT `fk_bed_sensor_bed` FOREIGN KEY (`bed_id`) REFERENCES `bed` (`bed_id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `fk_bed_sensor_sensor` FOREIGN KEY (`sensor_id`) REFERENCES `sensor` (`sensor_id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `fk_bed_sensor_user` FOREIGN KEY (`installed_by`) REFERENCES `user` (`user_id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = 'ตารางสำหรับผูกเซนเซอร์กับเตียง แต่ละเตียงมีเซนเซอร์แต่ละประเภทได้เพียง 1 ตัว' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of bed_sensors
-- ----------------------------
INSERT INTO `bed_sensors` VALUES (1, 1, 1, 1, '2025-09-15 08:00:00', NULL, '{\"threshold_low\": 60, \"threshold_high\": 180}', 'active', 1, 'Heart rate sensor for bed 1', '2025-09-15 08:00:00', '2025-09-15 08:00:00');
INSERT INTO `bed_sensors` VALUES (2, 1, 2, 2, '2025-09-15 08:05:00', NULL, '{\"threshold_low\": 90}', 'active', 1, 'SpO2 sensor for bed 1', '2025-09-15 08:05:00', '2025-09-15 08:05:00');
INSERT INTO `bed_sensors` VALUES (3, 2, 3, 1, '2025-09-15 10:30:00', NULL, '{\"threshold_low\": 50, \"threshold_high\": 200}', 'active', 2, 'Heart rate sensor for emergency bed', '2025-09-15 10:30:00', '2025-09-15 10:30:00');
INSERT INTO `bed_sensors` VALUES (4, 4, 4, 3, '2025-09-16 09:30:00', NULL, '{\"sensitivity\": \"high\"}', 'active', 3, 'Bed sensor for ICU monitoring', '2025-09-16 09:30:00', '2025-09-16 09:30:00');

-- ----------------------------
-- Table structure for building
-- ----------------------------
DROP TABLE IF EXISTS `building`;
CREATE TABLE `building`  (
  `building_id` int NOT NULL AUTO_INCREMENT,
  `site_id` int NULL DEFAULT NULL,
  `global_id` int NULL DEFAULT NULL,
  `build_name` varchar(60) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `lat` float(10, 6) NULL DEFAULT NULL,
  `lng` float(10, 6) NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT NULL,
  `updated_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`building_id`) USING BTREE,
  INDEX `fk_building_site`(`site_id` ASC) USING BTREE,
  CONSTRAINT `fk_building_site` FOREIGN KEY (`site_id`) REFERENCES `sites` (`site_id`) ON DELETE SET NULL ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 20 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of building
-- ----------------------------
INSERT INTO `building` VALUES (1, 1, 12, 'ตึกอายุรกรรม', 74.000000, 77.000000, '2025-07-18 02:12:07', '2025-08-10 20:10:37');
INSERT INTO `building` VALUES (2, 1, 12, 'ตึกจิตเวช', 74.000000, 77.000000, '2025-07-18 02:12:07', '2025-08-08 02:03:28');
INSERT INTO `building` VALUES (3, 1, 12, 'ตึกสูติกรรม', 74.000000, 77.000000, '2025-07-18 02:12:07', '2025-08-08 02:02:33');
INSERT INTO `building` VALUES (4, 2, 12, 'อาคาร 1 ตะวันออก', 74.000000, 77.000000, '2025-07-18 02:12:07', '2025-08-13 21:42:05');
INSERT INTO `building` VALUES (5, 3, 12, 'อาคารเฉลิมพระเกียรติ 70 ปี', 54.000000, 57.000000, '2025-07-18 02:12:07', '2025-08-15 04:21:33');
INSERT INTO `building` VALUES (6, 3, 12, 'อาคารแดงเหนือ', 54.000000, 59.000000, '2025-07-18 02:12:07', '2025-08-15 04:21:53');
INSERT INTO `building` VALUES (18, 9, 1, 'sd', 10.000000, 10.000000, '2025-08-15 12:55:59', '2025-08-15 12:55:59');

-- ----------------------------
-- Table structure for department_building
-- ----------------------------
DROP TABLE IF EXISTS `department_building`;
CREATE TABLE `department_building`  (
  `department_building_id` int NOT NULL AUTO_INCREMENT,
  `department_id` int NULL DEFAULT NULL,
  `building_id` int NULL DEFAULT NULL,
  `floor_id` int NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT NULL,
  `updated_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`department_building_id`) USING BTREE,
  INDEX `fk_dept_building_department`(`department_id` ASC) USING BTREE,
  INDEX `fk_dept_building_building`(`building_id` ASC) USING BTREE,
  INDEX `fk_dept_building_floor`(`floor_id` ASC) USING BTREE,
  CONSTRAINT `fk_dept_building_building` FOREIGN KEY (`building_id`) REFERENCES `building` (`building_id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `fk_dept_building_department` FOREIGN KEY (`department_id`) REFERENCES `departments` (`department_id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `fk_dept_building_floor` FOREIGN KEY (`floor_id`) REFERENCES `floor` (`floor_id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 49 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of department_building
-- ----------------------------
INSERT INTO `department_building` VALUES (1, 1, 1, 1, '2025-09-06 21:34:07', '2025-09-06 21:34:07');
INSERT INTO `department_building` VALUES (2, 2, 2, 2, '2025-09-06 21:34:07', '2025-09-06 21:34:07');
INSERT INTO `department_building` VALUES (27, 8, 1, 1, NULL, NULL);
INSERT INTO `department_building` VALUES (28, 8, 2, 2, NULL, NULL);
INSERT INTO `department_building` VALUES (30, 10, 1, 1, NULL, NULL);
INSERT INTO `department_building` VALUES (43, 18, 1, 1, NULL, NULL);
INSERT INTO `department_building` VALUES (44, 18, 2, 2, NULL, NULL);
INSERT INTO `department_building` VALUES (48, 19, 2, 2, NULL, NULL);

-- ----------------------------
-- Table structure for departments
-- ----------------------------
DROP TABLE IF EXISTS `departments`;
CREATE TABLE `departments`  (
  `department_id` int NOT NULL AUTO_INCREMENT,
  `department_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`department_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 20 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of departments
-- ----------------------------
INSERT INTO `departments` VALUES (1, 'แผนกโรคหัวใจ', '2025-09-03 22:53:13', '2025-09-03 22:53:13');
INSERT INTO `departments` VALUES (2, 'แผนกจิตเวช', '2025-09-03 22:53:54', '2025-09-03 22:53:54');
INSERT INTO `departments` VALUES (3, 'แผนกกุมารเวชกรรม', '2025-09-03 22:54:05', '2025-09-03 22:54:05');
INSERT INTO `departments` VALUES (8, 'ห', '2025-09-07 02:02:07', '2025-09-07 02:02:07');
INSERT INTO `departments` VALUES (10, 'ก', '2025-09-07 02:05:05', '2025-09-07 02:05:05');
INSERT INTO `departments` VALUES (18, 'a', '2025-09-08 14:10:49', '2025-09-08 14:10:49');
INSERT INTO `departments` VALUES (19, 'as', '2025-09-09 23:49:10', '2025-09-15 03:46:40');

-- ----------------------------
-- Table structure for floor
-- ----------------------------
DROP TABLE IF EXISTS `floor`;
CREATE TABLE `floor`  (
  `floor_id` int NOT NULL AUTO_INCREMENT,
  `building_id` int NULL DEFAULT NULL,
  `floor_name` varchar(60) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `floor_name_en` varchar(60) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `remark` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT NULL,
  `updated_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`floor_id`) USING BTREE,
  INDEX `fk_floor_building`(`building_id` ASC) USING BTREE,
  CONSTRAINT `fk_floor_building` FOREIGN KEY (`building_id`) REFERENCES `building` (`building_id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 11 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of floor
-- ----------------------------
INSERT INTO `floor` VALUES (1, 1, 'แผนกโรคหัวใจ', 'Cardiology department', '-', '2025-07-18 02:12:07', '2025-08-13 21:41:22');
INSERT INTO `floor` VALUES (2, 2, 'แผนกจิตเวช', 'Psychiatric department', '-', '2025-07-18 02:12:07', '2025-08-08 01:59:28');
INSERT INTO `floor` VALUES (3, 3, 'แผนกกุมารเวชกรรม', 'Department of Pediatrics', '-', '2025-07-18 02:12:07', '2025-08-08 01:59:31');

-- ----------------------------
-- Table structure for history_notification
-- ----------------------------
DROP TABLE IF EXISTS `history_notification`;
CREATE TABLE `history_notification`  (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Patient_Id` int NULL DEFAULT NULL,
  `Noti_time` datetime NULL DEFAULT NULL,
  `Noti_type` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `Noti_desc` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `Noti_id` int NULL DEFAULT NULL,
  `Noti_setting_id` int NULL DEFAULT NULL,
  `Status` int NULL DEFAULT NULL,
  `Sensor_id` int NULL DEFAULT NULL,
  `Sensor_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `Device_id` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `User_id` int NULL DEFAULT NULL,
  `Patient_indate` datetime NULL DEFAULT NULL,
  `Patient_remark` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `Patient_department` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `Patient_room_num` int NULL DEFAULT NULL,
  PRIMARY KEY (`Id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 303 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of history_notification
-- ----------------------------
INSERT INTO `history_notification` VALUES (1, 1006, '1899-11-29 10:11:12', 'สัญญาณชีพผิดปกติ', 'อัตราการเต้นหัวใจ: 120 bpm', 1, 1, 1, 1, '1', 'AC:FF:1A:D0', 3, '1898-11-29 20:00:56', 'แพ้ยาฟห', 'แผนกจิตเวต', 200);
INSERT INTO `history_notification` VALUES (2, 1, '2025-07-24 04:26:52', 'HeartRate', 'SpO2', 17, 1, 1, 3, 'HeartRate', '', 3, '2025-07-24 04:26:52', 'ระดับออกซิเจนในเลือด: 50% (ต่ำกว่า 90%)', '', 0);
INSERT INTO `history_notification` VALUES (3, 1, '2025-07-24 04:26:57', 'SpO2', 'HeartRate', 16, 2, 1, 2, 'SpO2', '', 3, '2025-07-24 04:26:57', 'อัตราการเต้นของหัวใจ: 50 bpm (ต่ำกว่า 60 bpm)', '', 0);
INSERT INTO `history_notification` VALUES (4, 5, '2025-07-24 04:27:01', 'HeartRate', 'HeartRate', 15, 13, 1, 3, 'HeartRate', '', 3, '2025-07-24 04:27:01', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (5, 5, '2025-07-24 04:27:01', 'SpO2', 'SpO2', 14, 14, 1, 2, 'SpO2', '', 3, '2025-07-24 04:27:01', 'หลุดการเชื่อมต่อ', '', 0);

-- ----------------------------
-- Table structure for history_patient
-- ----------------------------
DROP TABLE IF EXISTS `history_patient`;
CREATE TABLE `history_patient`  (
  `history_id` int NOT NULL AUTO_INCREMENT,
  `patient_id` int NOT NULL,
  `sensors_id` int NULL DEFAULT NULL,
  `in_date` datetime NOT NULL,
  `out_date` datetime NULL DEFAULT NULL,
  `remark` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL,
  `status` varchar(1) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '0',
  `create_user_id` int NOT NULL,
  `update_user_id` int NOT NULL,
  `created_at` datetime NULL DEFAULT NULL,
  `updated_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`history_id`) USING BTREE,
  INDEX `fk_history_patient_patient`(`patient_id` ASC) USING BTREE,
  INDEX `fk_history_patient_sensor`(`sensors_id` ASC) USING BTREE,
  CONSTRAINT `fk_history_patient_patient` FOREIGN KEY (`patient_id`) REFERENCES `patient` (`patient_id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `fk_history_patient_sensor` FOREIGN KEY (`sensors_id`) REFERENCES `sensor` (`sensor_id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of history_patient
-- ----------------------------
INSERT INTO `history_patient` VALUES (1, 1, 1, '2024-09-06 00:00:00', '2025-09-06 00:00:00', 'f', '1', 1, 1, '2025-09-06 00:39:15', '2025-09-06 00:39:16');
INSERT INTO `history_patient` VALUES (2, 4, 5, '2025-09-07 15:42:29', NULL, NULL, '0', 1, 1, '2025-09-07 15:42:54', '2025-09-07 15:51:54');
INSERT INTO `history_patient` VALUES (3, 9, NULL, '2025-09-08 18:28:44', '2025-09-09 20:46:36', '', '1', 2, 5, '2025-09-08 18:28:44', '2025-09-09 20:46:37');
INSERT INTO `history_patient` VALUES (4, 10, NULL, '2025-09-12 11:59:08', '2025-09-12 12:43:29', '', '1', 3, 3, '2025-09-12 18:59:08', '2025-09-12 19:43:29');
INSERT INTO `history_patient` VALUES (6, 12, NULL, '2025-09-15 19:56:32', '2025-09-16 00:31:13', '', '1', 5, 2, '2025-09-15 19:56:32', '2025-09-16 00:31:13');

-- ----------------------------
-- Table structure for notification_history
-- ----------------------------
DROP TABLE IF EXISTS `notification_history`;
CREATE TABLE `notification_history`  (
  `history_id` int NOT NULL AUTO_INCREMENT,
  `alert_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'HeartRate, SpO2, BedSensor, etc.',
  `alert_level` enum('info','warning','critical','emergency') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `patient_id` int NOT NULL,
  `bed_id` int NULL DEFAULT NULL,
  `sensor_id` int NULL DEFAULT NULL,
  `sensor_type_id` int NULL DEFAULT NULL,
  `title` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `message` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `acknowledged_at` datetime NULL DEFAULT NULL,
  `resolved_at` datetime NULL DEFAULT NULL,
  `acknowledged_by` int NULL DEFAULT NULL,
  `resolved_by` int NULL DEFAULT NULL,
  PRIMARY KEY (`history_id`) USING BTREE,
  INDEX `idx_patient_id`(`patient_id` ASC) USING BTREE,
  INDEX `idx_bed_id`(`bed_id` ASC) USING BTREE,
  INDEX `idx_sensor_id`(`sensor_id` ASC) USING BTREE,
  INDEX `idx_alert_type`(`alert_type` ASC) USING BTREE,
  INDEX `idx_alert_level`(`alert_level` ASC) USING BTREE,
  INDEX `idx_created_at`(`created_at` ASC) USING BTREE,
  INDEX `fk_history_sensor_type`(`sensor_type_id` ASC) USING BTREE,
  INDEX `fk_history_acknowledged_by`(`acknowledged_by` ASC) USING BTREE,
  INDEX `fk_history_resolved_by`(`resolved_by` ASC) USING BTREE,
  CONSTRAINT `fk_history_acknowledged_by` FOREIGN KEY (`acknowledged_by`) REFERENCES `user` (`user_id`) ON DELETE SET NULL ON UPDATE RESTRICT,
  CONSTRAINT `fk_history_bed` FOREIGN KEY (`bed_id`) REFERENCES `bed` (`bed_id`) ON DELETE SET NULL ON UPDATE RESTRICT,
  CONSTRAINT `fk_history_patient` FOREIGN KEY (`patient_id`) REFERENCES `patient` (`patient_id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `fk_history_resolved_by` FOREIGN KEY (`resolved_by`) REFERENCES `user` (`user_id`) ON DELETE SET NULL ON UPDATE RESTRICT,
  CONSTRAINT `fk_history_sensor` FOREIGN KEY (`sensor_id`) REFERENCES `sensor` (`sensor_id`) ON DELETE SET NULL ON UPDATE RESTRICT,
  CONSTRAINT `fk_history_sensor_type` FOREIGN KEY (`sensor_type_id`) REFERENCES `sensor_type` (`sensor_type_id`) ON DELETE SET NULL ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = 'ประวัติการแจ้งเตือนแบบใหม่ที่ปรับปรุงจาก history_notification' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of notification_history
-- ----------------------------

-- ----------------------------
-- Table structure for notification_setting
-- ----------------------------
DROP TABLE IF EXISTS `notification_setting`;
CREATE TABLE `notification_setting`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `patient_id` int NOT NULL,
  `sensor_type_id` int NOT NULL,
  `enabled` tinyint(1) NULL DEFAULT 1,
  `config` json NOT NULL,
  `updated_at` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `fk_notification_setting_patient`(`patient_id` ASC) USING BTREE,
  INDEX `fk_notification_setting_sensor_type`(`sensor_type_id` ASC) USING BTREE,
  CONSTRAINT `fk_notification_setting_patient` FOREIGN KEY (`patient_id`) REFERENCES `patient` (`patient_id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `fk_notification_setting_sensor_type` FOREIGN KEY (`sensor_type_id`) REFERENCES `sensor_type` (`sensor_type_id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 37 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of notification_setting
-- ----------------------------
INSERT INTO `notification_setting` VALUES (1, 1, 3, 1, '{\"threshold_low\": 90}', '2025-07-24 00:37:20');
INSERT INTO `notification_setting` VALUES (2, 1, 2, 1, '{\"threshold_low\": 60, \"threshold_high\": 100}', '2025-07-24 00:42:34');
INSERT INTO `notification_setting` VALUES (3, 1, 1, 1, '{\"alert_positions\": [3, 4, 5]}', '2025-07-24 00:43:07');
INSERT INTO `notification_setting` VALUES (4, 2, 3, 1, '{\"threshold_low\": 90}', '2025-07-24 00:37:20');
INSERT INTO `notification_setting` VALUES (5, 2, 2, 1, '{\"threshold_low\": 60, \"threshold_high\": 100}', '2025-07-24 00:42:41');
INSERT INTO `notification_setting` VALUES (6, 2, 1, 1, '{\"alert_positions\": [3, 4, 5]}', '2025-07-24 00:43:08');
INSERT INTO `notification_setting` VALUES (7, 3, 3, 1, '{\"threshold_low\": 90}', '2025-07-24 00:37:20');
INSERT INTO `notification_setting` VALUES (8, 3, 2, 1, '{\"threshold_low\": 60, \"threshold_high\": 100}', '2025-07-24 00:42:53');
INSERT INTO `notification_setting` VALUES (9, 3, 1, 1, '{\"alert_positions\": [3, 4, 5]}', '2025-07-24 00:43:09');
INSERT INTO `notification_setting` VALUES (10, 4, 3, 1, '{\"threshold_low\": 90}', '2025-07-24 00:37:20');
INSERT INTO `notification_setting` VALUES (11, 4, 2, 1, '{\"threshold_low\": 60, \"threshold_high\": 100}', '2025-07-24 00:42:54');
INSERT INTO `notification_setting` VALUES (12, 4, 1, 1, '{\"alert_positions\": [3, 4, 5]}', '2025-07-24 00:43:10');
INSERT INTO `notification_setting` VALUES (16, 6, 1, 1, '{\"alert_positions\": [3, 4, 5]}', '2025-08-14 21:08:40');
INSERT INTO `notification_setting` VALUES (17, 6, 2, 1, '{\"threshold_low\": 60, \"threshold_high\": 100}', '2025-08-14 21:08:40');
INSERT INTO `notification_setting` VALUES (18, 6, 3, 1, '{\"threshold_low\": 90}', '2025-08-14 21:08:40');
INSERT INTO `notification_setting` VALUES (19, 7, 1, 1, '{\"alert_positions\": [3, 4, 5]}', '2025-08-14 21:37:13');
INSERT INTO `notification_setting` VALUES (20, 7, 2, 1, '{\"threshold_low\": 60, \"threshold_high\": 100}', '2025-08-14 21:37:13');
INSERT INTO `notification_setting` VALUES (21, 7, 3, 1, '{\"threshold_low\": 90}', '2025-08-14 21:37:13');
INSERT INTO `notification_setting` VALUES (25, 9, 1, 1, '{\"alert_positions\": [3, 4, 5]}', '2025-09-08 11:28:44');
INSERT INTO `notification_setting` VALUES (26, 9, 2, 1, '{\"threshold_low\": 60, \"threshold_high\": 100}', '2025-09-08 11:28:44');
INSERT INTO `notification_setting` VALUES (27, 9, 3, 1, '{\"threshold_low\": 90}', '2025-09-08 11:28:44');
INSERT INTO `notification_setting` VALUES (28, 10, 1, 1, '{\"alert_positions\": [3, 4, 5]}', '2025-09-12 11:59:08');
INSERT INTO `notification_setting` VALUES (29, 10, 2, 1, '{\"threshold_low\": 60, \"threshold_high\": 100}', '2025-09-12 11:59:08');
INSERT INTO `notification_setting` VALUES (30, 10, 3, 1, '{\"threshold_low\": 90}', '2025-09-12 11:59:08');
INSERT INTO `notification_setting` VALUES (34, 12, 1, 1, '{\"alert_positions\": [3, 4, 5]}', '2025-09-15 12:56:31');
INSERT INTO `notification_setting` VALUES (35, 12, 2, 1, '{\"threshold_low\": 60, \"threshold_high\": 100}', '2025-09-15 12:56:31');
INSERT INTO `notification_setting` VALUES (36, 12, 3, 1, '{\"threshold_low\": 90}', '2025-09-15 12:56:32');

-- ----------------------------
-- Table structure for patient
-- ----------------------------
DROP TABLE IF EXISTS `patient`;
CREATE TABLE `patient`  (
  `patient_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `remark` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL,
  `status` varchar(1) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '1',
  `create_user_id` int NOT NULL,
  `update_user_id` int NOT NULL,
  `sex` char(1) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `telFam` varchar(60) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `image` varchar(256) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `room_id` int NULL DEFAULT NULL,
  `department_id` int NULL DEFAULT NULL,
  `site_id` int NULL DEFAULT NULL,
  `floor_id` tinyint NULL DEFAULT NULL,
  `birthDate` datetime NULL DEFAULT NULL,
  `bed_id` int NULL DEFAULT NULL,
  `admitDate` datetime NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT NULL,
  `updated_at` datetime NULL DEFAULT NULL,
  `thaiId` varchar(13) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`patient_id`) USING BTREE,
  INDEX `fk Floor`(`department_id` ASC) USING BTREE,
  INDEX `site`(`site_id` ASC) USING BTREE,
  CONSTRAINT `patient_department` FOREIGN KEY (`department_id`) REFERENCES `departments` (`department_id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `site` FOREIGN KEY (`site_id`) REFERENCES `sites` (`site_id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 13 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of patient
-- ----------------------------
INSERT INTO `patient` VALUES (1, 'สมใจ ใจชายดีมาก', 'แพ้ถั่ว ท้องเสีย อาหารเป็นพิษ ค่า oxygen ต่ำ', '1', 1, 5, 'M', '0900998989', 'http://localhost:3000https://backendbedproject-production.up.railway.app/uploads/patient/1757677655215-182770902.webp', 102, 1, 1, 1, '2023-02-15 00:00:00', 1, '2025-07-16 22:35:27', '2025-07-18 02:12:08', '2025-09-15 21:57:11', '6666666666664');
INSERT INTO `patient` VALUES (2, 'หวานตา ดวงใจ', 'ป่วยไข้สูงมาหลายๆวัน', '1', 1, 1, 'M', '232323232', '', 101, 2, 2, 2, '2005-09-15 19:57:17', 1, '2025-07-16 23:10:48', '2025-07-18 02:12:08', '2025-09-15 19:58:40', '3333333333333');
INSERT INTO `patient` VALUES (3, 'มาดีมีใจ', '', '1', 1, 1, 'M', '', '', 101, 3, 2, 3, '1995-09-15 19:57:15', 1, '2025-07-19 06:10:31', '2025-07-19 06:10:48', '2025-09-15 19:58:26', '2222222222222');
INSERT INTO `patient` VALUES (4, 'บอส', 'ไข้เลือดออก เป็นมา 1 อาทิตย์ เบื่ออาหาร', '1', 1, 3, 'M', '1222222222s', '/uploads/patient/1757677723786-545059193.jpg', 102, 1, 1, 1, '2005-09-05 19:29:41', 2, '2025-07-17 07:00:00', '2025-07-19 06:11:00', '2025-09-16 00:29:06', '1119992224444');
INSERT INTO `patient` VALUES (6, 'นอน โรงบาล', NULL, '1', 3, 3, 'F', '', '', 102, 2, 2, 2, '2005-08-14 07:00:00', 1, '2025-08-15 07:00:00', '2025-08-15 04:08:40', '2025-09-15 19:59:09', '5555555555555');
INSERT INTO `patient` VALUES (7, 'หยอด น้ำเกลือ', NULL, '1', 3, 3, 'M', '', '', 101, 3, 1, 3, '2016-05-02 07:00:00', 3, '2025-08-15 07:00:00', '2025-08-15 04:37:13', '2025-09-15 19:58:45', '3333333444444');
INSERT INTO `patient` VALUES (9, 'd', NULL, '0', 2, 2, 'F', '12', '', 102, NULL, 1, 4, '2025-09-08 07:00:00', 1, '2025-09-08 07:00:00', '2025-09-08 18:28:44', '2025-09-15 19:58:55', '4444444444444');
INSERT INTO `patient` VALUES (10, 'asdasdasdad', 'asdasd', '0', 3, 3, 'M', 'asdasd', '/uploads/patient/1757680189765-966262617.jpg', 102, NULL, 1, 1, '2025-09-12 00:00:00', 2, '2025-09-25 00:00:00', '2025-09-12 18:59:08', '2025-09-12 19:43:28', '0');
INSERT INTO `patient` VALUES (12, 'we', 'ewwe', '0', 5, 2, 'F', '22', '', NULL, NULL, 1, 2, '2025-09-15 07:00:00', NULL, '2025-09-15 07:00:00', '2025-09-15 19:56:31', '2025-09-16 00:31:13', '1111111111111');

-- ----------------------------
-- Table structure for profile
-- ----------------------------
DROP TABLE IF EXISTS `profile`;
CREATE TABLE `profile`  (
  `profile_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `surname` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `email` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `line_id` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `photo` tinytext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `site_id` int NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT NULL,
  `updated_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`profile_id`) USING BTREE,
  INDEX `fk_profile_site`(`site_id` ASC) USING BTREE,
  CONSTRAINT `fk_profile_site` FOREIGN KEY (`site_id`) REFERENCES `sites` (`site_id`) ON DELETE SET NULL ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 12 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of profile
-- ----------------------------
INSERT INTO `profile` VALUES (1, 'Superadmin ', 'Superadmin', '69@gmail.com', '@#@#sdsw', 'https://backendbedproject-production.up.railway.app/uploads/profile/1755092661438-96473925.webp', 1, '2025-07-18 02:12:08', '2025-08-15 03:47:42');
INSERT INTO `profile` VALUES (2, 'Super', 'Super', 'Super', 'Super', '', 1, '2025-08-09 18:00:14', '2025-08-09 18:01:13');
INSERT INTO `profile` VALUES (3, 'Joy1', 'Jaidee', 'Joy@gmail.com', 'Joy1234', 'https://backendbedproject-production.up.railway.app/uploads/profile/1757662587899-68417635.avif', 1, '2025-08-09 18:04:57', '2025-09-15 19:43:31');
INSERT INTO `profile` VALUES (4, 'somsee', 'meehong', 'chompooh191@gmail.com', 'chomchom', 'http://localhost:3000/uploads/profile/1754853265236-297272896.jpg', 2, '2025-08-11 02:14:23', '2025-08-11 02:21:02');
INSERT INTO `profile` VALUES (5, 'recp', 'recp', 'test1@gmail.com', 'oop1', 'http://localhost:3000/uploads/profile/1754853732242-584815967.jpg', 1, '2025-08-11 02:22:10', '2025-08-31 21:01:57');
INSERT INTO `profile` VALUES (6, 'Updated User', 'nurse', 'test1@gmail.com', 'oop1', 'https://backendbedproject-production.up.railway.app/uploads/profile/1755238268875-397437069.jpg', 1, '2025-08-11 02:23:45', '2025-08-15 13:11:21');
INSERT INTO `profile` VALUES (7, 'Recep1', 'Tion', 'test', 'oop13', '/uploads/profile/1757940238067-619458159.jpg', 1, '2025-08-11 02:24:44', '2025-09-15 19:43:58');
INSERT INTO `profile` VALUES (8, 'สมศรีd', 'มีของ', 'test', 'oop1', 'https://backendbedproject-production.up.railway.app/uploads/profile/1754854340752-994436740.jpg', 2, '2025-08-11 02:32:18', '2025-08-13 20:20:51');
INSERT INTO `profile` VALUES (9, 'ying', 'yang', 'ying@gmail.com', 'yingyang', '', 1, '2025-08-31 21:03:53', '2025-08-31 21:03:53');
INSERT INTO `profile` VALUES (10, 'หฟก', 'หฟก', 'ฟหกฟหก', 'ฟหก', '', 11, '2025-09-15 19:41:41', '2025-09-15 19:41:41');
INSERT INTO `profile` VALUES (11, 'asd', 'asd', 'asd', 'asd', '', 10, '2025-09-15 19:42:49', '2025-09-15 19:42:49');

-- ----------------------------
-- Table structure for province
-- ----------------------------
DROP TABLE IF EXISTS `province`;
CREATE TABLE `province`  (
  `province_id` tinyint NOT NULL AUTO_INCREMENT,
  `prov_code` varchar(4) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `prov_name` varchar(60) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `prov_name_th` varchar(60) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `hash` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `remark` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `geo_id` tinyint(1) NOT NULL,
  `created_at` datetime NULL DEFAULT NULL,
  `updated_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`province_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 78 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of province
-- ----------------------------
INSERT INTO `province` VALUES (1, '10', 'Bangkok', 'กรุงเทพมหานคร', NULL, NULL, 2, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (2, '11', 'Samut Prakan', 'สมุทรปราการ', NULL, NULL, 2, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (3, '12', 'Nonthaburi', 'นนทบุรี', NULL, NULL, 2, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (4, '13', 'Pathum Thani', 'ปทุมธานี', NULL, NULL, 2, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (5, '14', 'Phra Nakhon Si Ayutthaya', 'พระนครศรีอยุธยา', NULL, NULL, 2, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (6, '15', 'Ang Thong', 'อ่างทอง', NULL, NULL, 2, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (7, '16', 'Lop Buri', 'ลพบุรี', NULL, NULL, 2, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (8, '17', 'Sing Buri', 'สิงห์บุรี', NULL, NULL, 2, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (9, '18', 'Chai Nat', 'ชัยนาท', NULL, NULL, 2, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (10, '19', 'Saraburi', 'สระบุรี', NULL, NULL, 2, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (11, '20', 'Chon Buri', 'ชลบุรี', NULL, NULL, 3, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (12, '21', 'Rayong', 'ระยอง', NULL, NULL, 3, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (13, '22', 'Chanthaburi', 'จันทบุรี', NULL, NULL, 3, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (14, '23', 'Trat', 'ตราด', NULL, NULL, 3, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (15, '24', 'Chachoengsao', 'ฉะเชิงเทรา', NULL, NULL, 3, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (16, '25', 'Prachin Buri', 'ปราจีนบุรี', NULL, NULL, 3, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (17, '26', 'Nakhon Nayok', 'นครนายก', NULL, NULL, 3, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (18, '27', 'Sa Kaeo', 'สระแก้ว', NULL, NULL, 3, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (19, '30', 'Nakhon Ratchasima', 'นครราชสีมา', NULL, NULL, 4, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (20, '31', 'Buri Ram', 'บุรีรัมย์', NULL, NULL, 4, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (21, '32', 'Surin', 'สุรินทร์', NULL, NULL, 4, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (22, '33', 'Si Sa Ket', 'ศรีสะเกษ', NULL, NULL, 4, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (23, '34', 'Ubon Ratchathani', 'อุบลราชธานี', NULL, NULL, 4, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (24, '35', 'Yasothon', 'ยโสธร', NULL, NULL, 4, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (25, '36', 'Chaiyaphum', 'ชัยภูมิ', NULL, NULL, 4, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (26, '37', 'Amnat Charoen', 'อำนาจเจริญ', NULL, NULL, 4, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (27, '38', 'Bueng Kan', 'บึงกาฬ', NULL, NULL, 4, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (28, '39', 'Nong Bua Lam Phu', 'หนองบัวลำภู', NULL, NULL, 4, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (29, '40', 'Khon Kaen', 'ขอนแก่น', NULL, NULL, 4, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (30, '41', 'Udon Thani', 'อุดรธานี', NULL, NULL, 4, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (31, '42', 'Loei', 'เลย', NULL, NULL, 4, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (32, '43', 'Nong Khai', 'หนองคาย', NULL, NULL, 4, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (33, '44', 'Maha Sarakham', 'มหาสารคาม', NULL, NULL, 4, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (34, '45', 'Roi Et', 'ร้อยเอ็ด', NULL, NULL, 4, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (35, '46', 'Kalasin', 'กาฬสินธุ์', NULL, NULL, 4, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (36, '47', 'Sakon Nakhon', 'สกลนคร', NULL, NULL, 4, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (37, '48', 'Nakhon Phanom', 'นครพนม', NULL, NULL, 4, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (38, '49', 'Mukdahan', 'มุกดาหาร', NULL, NULL, 4, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (39, '50', 'Chiang Mai', 'เชียงใหม่', NULL, NULL, 1, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (40, '51', 'Lamphun', 'ลำพูน', NULL, NULL, 1, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (41, '52', 'Lampang', 'ลำปาง', NULL, NULL, 1, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (42, '53', 'Uttaradit', 'อุตรดิตถ์', NULL, NULL, 1, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (43, '54', 'Phrae', 'แพร่', NULL, NULL, 1, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (44, '55', 'Nan', 'น่าน', NULL, NULL, 1, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (45, '56', 'Phayao', 'พะเยา', NULL, NULL, 1, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (46, '57', 'Chiang Rai', 'เชียงราย', NULL, NULL, 1, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (47, '58', 'Mae Hong Son', 'แม่ฮ่องสอน', NULL, NULL, 1, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (48, '60', 'Nakhon Sawan', 'นครสวรรค์', NULL, NULL, 2, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (49, '61', 'Uthai Thani', 'อุทัยธานี', NULL, NULL, 2, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (50, '62', 'Kamphaeng Phet', 'กำแพงเพชร', NULL, NULL, 1, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (51, '63', 'Tak', 'ตาก', NULL, NULL, 1, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (52, '64', 'Sukhothai', 'สุโขทัย', NULL, NULL, 1, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (53, '65', 'Phitsanulok', 'พิษณุโลก', NULL, NULL, 1, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (54, '66', 'Phichit', 'พิจิตร', NULL, NULL, 1, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (55, '67', 'Phetchabun', 'เพชรบูรณ์', NULL, NULL, 1, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (56, '70', 'Ratchaburi', 'ราชบุรี', NULL, NULL, 5, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (57, '71', 'Kanchanaburi', 'กาญจนบุรี', NULL, NULL, 5, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (58, '72', 'Suphan Buri', 'สุพรรณบุรี', NULL, NULL, 2, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (59, '73', 'Nakhon Pathom', 'นครปฐม', NULL, NULL, 2, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (60, '74', 'Samut Sakhon', 'สมุทรสาคร', NULL, NULL, 2, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (61, '75', 'Samut Songkhram', 'สมุทรสงคราม', NULL, NULL, 2, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (62, '76', 'Phetchaburi', 'เพชรบุรี', NULL, NULL, 5, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (63, '77', 'Prachuap Khiri Khan', 'ประจวบคีรีขันธ์', NULL, NULL, 5, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (64, '80', 'Nakhon Si Thammarat', 'นครศรีธรรมราช', NULL, NULL, 6, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (65, '81', 'Krabi', 'กระบี่', NULL, NULL, 6, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (66, '82', 'Phangnga', 'พังงา', NULL, NULL, 6, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (67, '83', 'Phuket', 'ภูเก็ต', NULL, NULL, 6, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (68, '84', 'Surat Thani', 'สุราษฎร์ธานี', NULL, NULL, 6, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (69, '85', 'Ranong', 'ระนอง', NULL, NULL, 6, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (70, '86', 'Chumphon', 'ชุมพร', NULL, NULL, 6, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (71, '90', 'Songkhla', 'สงขลา', NULL, NULL, 6, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (72, '91', 'Satun', 'สตูล', NULL, NULL, 6, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (73, '92', 'Trang', 'ตรัง', NULL, NULL, 6, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (74, '93', 'Phatthalung', 'พัทลุง', NULL, NULL, 6, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (75, '94', 'Pattani', 'ปัตตานี', NULL, NULL, 6, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (76, '95', 'Yala', 'ยะลา', NULL, NULL, 6, '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `province` VALUES (77, '96', 'Narathiwat', 'นราธิวาส', NULL, NULL, 6, '2025-07-18 02:12:08', '2025-07-18 02:12:08');

-- ----------------------------
-- Table structure for roles
-- ----------------------------
DROP TABLE IF EXISTS `roles`;
CREATE TABLE `roles`  (
  `role_id` tinyint NOT NULL AUTO_INCREMENT,
  `roles_name` varchar(60) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `description` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `roles_code` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT NULL,
  `updated_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`role_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of roles
-- ----------------------------
INSERT INTO `roles` VALUES (1, 'Nurse', 'Nurse', 'US', '2025-07-17 20:34:14', '2025-08-15 03:59:13');
INSERT INTO `roles` VALUES (2, 'Admin', 'Admin', 'NA', '2025-07-17 20:34:38', '2025-08-09 00:05:39');
INSERT INTO `roles` VALUES (3, 'SuperAdmin', 'SuperAdmin', 'SA', '2025-07-29 17:35:52', '2025-07-29 21:45:12');
INSERT INTO `roles` VALUES (4, 'Reception', 'Reception', 'RC', '2025-07-29 17:36:04', '2025-07-29 21:45:20');
INSERT INTO `roles` VALUES (5, 'Staff', 'Staff', 'ST', '2025-07-29 21:44:50', '2025-07-29 21:44:58');

-- ----------------------------
-- Table structure for roles_assignment
-- ----------------------------
DROP TABLE IF EXISTS `roles_assignment`;
CREATE TABLE `roles_assignment`  (
  `role_assignment_id` int NOT NULL AUTO_INCREMENT,
  `roles_id` tinyint NULL DEFAULT NULL,
  `userlogin_id` int NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT NULL,
  `updated_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`role_assignment_id`) USING BTREE,
  INDEX `fk_roles_assignment_role`(`roles_id` ASC) USING BTREE,
  INDEX `fk_roles_assignment_userlogin`(`userlogin_id` ASC) USING BTREE,
  CONSTRAINT `fk_roles_assignment_role` FOREIGN KEY (`roles_id`) REFERENCES `roles` (`role_id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_roles_assignment_userlogin` FOREIGN KEY (`userlogin_id`) REFERENCES `userlogin` (`userlogin_id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_roles_role` FOREIGN KEY (`roles_id`) REFERENCES `roles` (`role_id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of roles_assignment
-- ----------------------------

-- ----------------------------
-- Table structure for sensor
-- ----------------------------
DROP TABLE IF EXISTS `sensor`;
CREATE TABLE `sensor`  (
  `sensor_id` int NOT NULL AUTO_INCREMENT,
  `sensor_type_id` int NOT NULL,
  `mac` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `description` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `hash` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  `patient_id` int NULL DEFAULT NULL,
  PRIMARY KEY (`sensor_id`) USING BTREE,
  INDEX `fk_sensor_type`(`sensor_type_id` ASC) USING BTREE,
  CONSTRAINT `fk_sensor_sensor_type` FOREIGN KEY (`sensor_type_id`) REFERENCES `sensor_type` (`sensor_type_id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 23 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of sensor
-- ----------------------------
INSERT INTO `sensor` VALUES (1, 1, 'C4:4F:33:0C:AB:99', 'Bed1', 'asdsadas', NULL, '2025-07-18 02:12:08', '2025-09-16 12:55:10', NULL);
INSERT INTO `sensor` VALUES (2, 2, 'B4:4F:33:0C:AB:99', 'Heart Rate Huwei', 'wdsss', NULL, '2025-07-18 02:12:08', '2025-09-16 12:55:12', NULL);
INSERT INTO `sensor` VALUES (5, 1, 'C4:4F:33:0C:AB:98', 'Bed2', '', NULL, '2025-07-19 05:28:53', '2025-08-06 04:08:10', NULL);
INSERT INTO `sensor` VALUES (6, 1, 'C4:4F:33:0C:AB:97', 'Bed3', '', NULL, '2025-07-19 05:29:56', '2025-08-17 22:04:12', NULL);
INSERT INTO `sensor` VALUES (7, 1, 'C4:4F:33:0C:AB:96', 'Bed4', '', NULL, '2025-07-19 05:30:15', '2025-09-12 18:58:39', 4);
INSERT INTO `sensor` VALUES (9, 1, 'C4:4F:33:0C:AB:90', 'bedX', '', NULL, '2025-07-19 07:29:57', '2025-09-12 15:04:19', 2);
INSERT INTO `sensor` VALUES (10, 3, 'A4:4F:33:0C:AB:99', 'spo2', '', NULL, '2025-07-20 02:53:40', '2025-08-17 22:04:08', 1);
INSERT INTO `sensor` VALUES (11, 3, 'x', 'x', 'x', NULL, '2025-07-24 06:48:28', '2025-08-17 22:04:15', NULL);
INSERT INTO `sensor` VALUES (15, 2, 's', 's', 's', NULL, '2025-07-24 06:48:59', '2025-08-06 04:31:17', NULL);
INSERT INTO `sensor` VALUES (17, 1, 'sss', 's', 'sss', NULL, '2025-07-24 06:49:15', '2025-07-24 06:49:15', NULL);
INSERT INTO `sensor` VALUES (18, 1, 'ssadsad', 's', 'ss', NULL, '2025-07-24 06:49:24', '2025-07-24 06:49:24', NULL);
INSERT INTO `sensor` VALUES (19, 1, 'asdasdsa', 'ssasdasd', 'asdsadas', NULL, '2025-07-24 06:49:32', '2025-09-15 17:49:43', NULL);

-- ----------------------------
-- Table structure for sensor_type
-- ----------------------------
DROP TABLE IF EXISTS `sensor_type`;
CREATE TABLE `sensor_type`  (
  `sensor_type_id` int NOT NULL AUTO_INCREMENT,
  `desc` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `created_at` datetime NULL DEFAULT NULL,
  `updated_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`sensor_type_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of sensor_type
-- ----------------------------
INSERT INTO `sensor_type` VALUES (1, 'bedpad sensor', 'BedSensor', '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `sensor_type` VALUES (2, 'heartrate sensor', 'HeartRate', '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `sensor_type` VALUES (3, 'spo2 sensor', 'Spo2', '2025-07-20 02:23:20', '2025-07-20 02:23:20');

-- ----------------------------
-- Table structure for sites
-- ----------------------------
DROP TABLE IF EXISTS `sites`;
CREATE TABLE `sites`  (
  `site_id` int NOT NULL AUTO_INCREMENT,
  `sites_type_id` tinyint NULL DEFAULT NULL,
  `prov_id` tinyint NULL DEFAULT NULL,
  `sites_name` varchar(60) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `lat` float(10, 6) NULL DEFAULT NULL,
  `lng` float(10, 6) NULL DEFAULT NULL,
  `address` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `site_global` int NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT NULL,
  `updated_at` datetime NULL DEFAULT NULL,
  `name_img` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`site_id`) USING BTREE,
  INDEX `fk_sites_sites_type`(`sites_type_id` ASC) USING BTREE,
  INDEX `fk_sites_province`(`prov_id` ASC) USING BTREE,
  CONSTRAINT `fk_sites_province` FOREIGN KEY (`prov_id`) REFERENCES `province` (`province_id`) ON DELETE SET NULL ON UPDATE RESTRICT,
  CONSTRAINT `fk_sites_sites_type` FOREIGN KEY (`sites_type_id`) REFERENCES `sites_type` (`site_type_id`) ON DELETE SET NULL ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 16 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of sites
-- ----------------------------
INSERT INTO `sites` VALUES (1, 1, 1, 'โรงพยาบาลศรีธัญญา', 13.846365, 100.516464, '-', 12, '2025-07-18 02:12:08', '2025-09-09 21:24:01', '/uploads/site/1756656280605-40868038.jpg');
INSERT INTO `sites` VALUES (2, 1, 1, 'โรงพยาบาลชลบุรี', 13.351719, 100.982590, '-', 12, '2025-07-18 02:12:08', '2025-09-12 15:54:26', '/uploads/site/1756657227993-145883246.jpg');
INSERT INTO `sites` VALUES (3, 1, 1, 'โรงพยาบาลสมเด็จพระบรมราชเทวี ณ ศรีราชา', 13.161575, 100.919182, '-', 12, '2025-07-18 02:12:08', '2025-07-25 04:03:52', NULL);
INSERT INTO `sites` VALUES (10, 1, 11, 'โรงพยาบาลมหาวิทยาลัยบูรพา', 13.284560, 100.920486, '169/382 ถนน ลงหาดบางแสน ตำบลแสนสุข อำเภอเมืองชลบุรี ชลบุรี 20131', NULL, '2025-08-31 23:37:29', '2025-08-31 23:37:29', NULL);
INSERT INTO `sites` VALUES (11, 2, 1, 'Test', 13.723425, 100.500267, 'wd', NULL, '2025-09-03 15:32:37', '2025-09-15 19:05:31', '/uploads/site/1757937931189-80132258.jpg');

-- ----------------------------
-- Table structure for sites_type
-- ----------------------------
DROP TABLE IF EXISTS `sites_type`;
CREATE TABLE `sites_type`  (
  `site_type_id` tinyint NOT NULL AUTO_INCREMENT,
  `name` varchar(60) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `remark` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT NULL,
  `updated_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`site_type_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of sites_type
-- ----------------------------
INSERT INTO `sites_type` VALUES (1, 'โรงพยาบาล', '-', '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `sites_type` VALUES (2, 'ร้านข้าว', '-', '2025-07-18 02:12:08', '2025-07-18 02:12:08');

-- ----------------------------
-- Table structure for user
-- ----------------------------
DROP TABLE IF EXISTS `user`;
CREATE TABLE `user`  (
  `user_id` int NOT NULL AUTO_INCREMENT,
  `profile_id` int NOT NULL,
  `site_id` int NOT NULL,
  `user_password` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `last_name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `user_name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `build_id` int NOT NULL,
  `status` int NOT NULL DEFAULT (0),
  `role_id` int NOT NULL,
  `floor_id` int NOT NULL,
  `roles_code` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `updated_at` datetime NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT NULL,
  `department_id` int NULL DEFAULT NULL,
  PRIMARY KEY (`user_id`) USING BTREE,
  INDEX `fk_user_site`(`site_id` ASC) USING BTREE,
  INDEX `fk_user_floor`(`floor_id` ASC) USING BTREE,
  INDEX `fk_user_department`(`department_id` ASC) USING BTREE,
  CONSTRAINT `fk_user_department` FOREIGN KEY (`department_id`) REFERENCES `departments` (`department_id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_user_floor` FOREIGN KEY (`floor_id`) REFERENCES `floor` (`floor_id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_user_site` FOREIGN KEY (`site_id`) REFERENCES `sites` (`site_id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 14 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of user
-- ----------------------------
INSERT INTO `user` VALUES (1, 6, 2, '$2b$10$wymCwwvtZ1zDAlY6.u0ny.duVUSM/C8GDhkbyA/B66aOmU.jXHNtm', 'Jaidee', 'nurse', 'nurse2', 1, 1, 1, 1, 'US', '2025-09-04 06:21:05', '2025-08-06 00:18:04', 1);
INSERT INTO `user` VALUES (2, 7, 1, '$2b$10$cKyOpy.i/sZK2KfBFi3ttON3u1P3rokvFs4Gq2/WThqOM9BPnkXLe', 'Recep1', 'Tion', 'recep', 1, 1, 4, 1, 'RC', '2025-09-15 19:43:57', '2025-08-06 00:18:05', 1);
INSERT INTO `user` VALUES (3, 3, 1, '$2b$10$twFEKU6FwHnA6BnHXl/5sesVyE0rYX.9EY.Dof8U8ENw8ub2kbGkC', 'Joy1', 'Jaidee', 'nurse', 1, 1, 1, 1, 'US', '2025-09-15 19:43:31', '2025-08-06 00:18:05', 1);
INSERT INTO `user` VALUES (4, 2, 1, '$2b$10$HfrS81mzQgdIEzkwCzwfcOQKmBUu.ugPxtNb9kknCeB3T8wlSNhIW', 'Admin', '1', 'admin', 1, 1, 2, 1, 'NA', '2025-09-07 18:41:59', '2025-08-06 00:18:06', 1);
INSERT INTO `user` VALUES (5, 1, 1, '$2b$10$QQexk11ZmZ1ePKuMUVdJeeqEUUfSDucE8q0mh5rS5qD8nd79iAJQy', 'Superadmin ', 'Superadmin', 'Superadmin', 1, 1, 3, 1, 'SA', '2025-09-04 06:21:11', '2025-08-09 16:25:47', 1);
INSERT INTO `user` VALUES (7, 4, 1, '$2b$10$8i/fsRbw5XOpNoraQMi2m.JUiSX24YvY7m0MTM1JWySjkkkFH2Zly', 'Super', 'Super', 'Super', 1, 1, 3, 2, 'SA', '2025-09-04 06:21:12', '2025-08-09 18:04:57', 2);
INSERT INTO `user` VALUES (10, 5, 1, '$2b$12$0Xgruhyufbrk/rI5j7ffr.n8rTa.jGBVTJE5JqAm/VLqgSmRLD0z6', 'recp', 'recp', 'recep', 1, 1, 4, 1, 'RC', '2025-09-04 06:21:13', '2025-08-13 21:36:12', 1);
INSERT INTO `user` VALUES (12, 8, 2, '$2b$10$l0duRuotRll57MH2TMi0Qev31EagWZOesu0EEJy6/kqnbHtNiTO8G', 'สมศรี', 'มีของ', 'ชมพู้', 4, 1, 1, 2, 'US', '2025-09-04 06:21:04', '2025-08-11 02:32:18', 2);

-- ----------------------------
-- Table structure for userlogin
-- ----------------------------
DROP TABLE IF EXISTS `userlogin`;
CREATE TABLE `userlogin`  (
  `userlogin_id` int NOT NULL AUTO_INCREMENT,
  `role_id` int NOT NULL,
  `user_name` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `user_pwd` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `status` varchar(1) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL DEFAULT 'A',
  `floor` int NOT NULL,
  `create_user_id` int NOT NULL,
  `update_user_id` int NOT NULL,
  `created_at` datetime NULL DEFAULT NULL,
  `updated_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`userlogin_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of userlogin
-- ----------------------------

-- ----------------------------
-- Triggers structure for table building
-- ----------------------------
DROP TRIGGER IF EXISTS `before_building_insert`;
delimiter ;;
CREATE TRIGGER `before_building_insert` BEFORE INSERT ON `building` FOR EACH ROW BEGIN
        IF NEW.created_at IS NULL THEN
            SET NEW.created_at = CONVERT_TZ(UTC_TIMESTAMP(), '+00:00', '+07:00');
        END IF;
        IF NEW.updated_at IS NULL THEN
            SET NEW.updated_at = CONVERT_TZ(UTC_TIMESTAMP(), '+00:00', '+07:00');
        END IF;
    END
;;
delimiter ;

-- ----------------------------
-- Triggers structure for table building
-- ----------------------------
DROP TRIGGER IF EXISTS `before_building_update`;
delimiter ;;
CREATE TRIGGER `before_building_update` BEFORE UPDATE ON `building` FOR EACH ROW BEGIN
        SET NEW.updated_at = CONVERT_TZ(UTC_TIMESTAMP(), '+00:00', '+07:00');
    END
;;
delimiter ;

-- ----------------------------
-- Triggers structure for table floor
-- ----------------------------
DROP TRIGGER IF EXISTS `before_floor_insert`;
delimiter ;;
CREATE TRIGGER `before_floor_insert` BEFORE INSERT ON `floor` FOR EACH ROW BEGIN
        IF NEW.created_at IS NULL THEN
            SET NEW.created_at = CONVERT_TZ(UTC_TIMESTAMP(), '+00:00', '+07:00');
        END IF;
        IF NEW.updated_at IS NULL THEN
            SET NEW.updated_at = CONVERT_TZ(UTC_TIMESTAMP(), '+00:00', '+07:00');
        END IF;
    END
;;
delimiter ;

-- ----------------------------
-- Triggers structure for table floor
-- ----------------------------
DROP TRIGGER IF EXISTS `before_floor_update`;
delimiter ;;
CREATE TRIGGER `before_floor_update` BEFORE UPDATE ON `floor` FOR EACH ROW BEGIN
        SET NEW.updated_at = CONVERT_TZ(UTC_TIMESTAMP(), '+00:00', '+07:00');
    END
;;
delimiter ;

-- ----------------------------
-- Triggers structure for table history_patient
-- ----------------------------
DROP TRIGGER IF EXISTS `before_history_patient_insert`;
delimiter ;;
CREATE TRIGGER `before_history_patient_insert` BEFORE INSERT ON `history_patient` FOR EACH ROW BEGIN
        IF NEW.created_at IS NULL THEN
            SET NEW.created_at = CONVERT_TZ(UTC_TIMESTAMP(), '+00:00', '+07:00');
        END IF;
        IF NEW.updated_at IS NULL THEN
            SET NEW.updated_at = CONVERT_TZ(UTC_TIMESTAMP(), '+00:00', '+07:00');
        END IF;
    END
;;
delimiter ;

-- ----------------------------
-- Triggers structure for table history_patient
-- ----------------------------
DROP TRIGGER IF EXISTS `before_history_patient_update`;
delimiter ;;
CREATE TRIGGER `before_history_patient_update` BEFORE UPDATE ON `history_patient` FOR EACH ROW BEGIN
        SET NEW.updated_at = CONVERT_TZ(UTC_TIMESTAMP(), '+00:00', '+07:00');
    END
;;
delimiter ;

-- ----------------------------
-- Triggers structure for table patient
-- ----------------------------
DROP TRIGGER IF EXISTS `before_patient_insert`;
delimiter ;;
CREATE TRIGGER `before_patient_insert` BEFORE INSERT ON `patient` FOR EACH ROW BEGIN
        IF NEW.created_at IS NULL THEN
            SET NEW.created_at = CONVERT_TZ(UTC_TIMESTAMP(), '+00:00', '+07:00');
        END IF;
        IF NEW.updated_at IS NULL THEN
            SET NEW.updated_at = CONVERT_TZ(UTC_TIMESTAMP(), '+00:00', '+07:00');
        END IF;
    END
;;
delimiter ;

-- ----------------------------
-- Triggers structure for table patient
-- ----------------------------
DROP TRIGGER IF EXISTS `before_patient_update`;
delimiter ;;
CREATE TRIGGER `before_patient_update` BEFORE UPDATE ON `patient` FOR EACH ROW BEGIN
        SET NEW.updated_at = CONVERT_TZ(UTC_TIMESTAMP(), '+00:00', '+07:00');
    END
;;
delimiter ;

-- ----------------------------
-- Triggers structure for table profile
-- ----------------------------
DROP TRIGGER IF EXISTS `before_profile_insert`;
delimiter ;;
CREATE TRIGGER `before_profile_insert` BEFORE INSERT ON `profile` FOR EACH ROW BEGIN
        IF NEW.created_at IS NULL THEN
            SET NEW.created_at = CONVERT_TZ(UTC_TIMESTAMP(), '+00:00', '+07:00');
        END IF;
        IF NEW.updated_at IS NULL THEN
            SET NEW.updated_at = CONVERT_TZ(UTC_TIMESTAMP(), '+00:00', '+07:00');
        END IF;
    END
;;
delimiter ;

-- ----------------------------
-- Triggers structure for table profile
-- ----------------------------
DROP TRIGGER IF EXISTS `before_profile_update`;
delimiter ;;
CREATE TRIGGER `before_profile_update` BEFORE UPDATE ON `profile` FOR EACH ROW BEGIN
        SET NEW.updated_at = CONVERT_TZ(UTC_TIMESTAMP(), '+00:00', '+07:00');
    END
;;
delimiter ;

-- ----------------------------
-- Triggers structure for table province
-- ----------------------------
DROP TRIGGER IF EXISTS `before_province_insert`;
delimiter ;;
CREATE TRIGGER `before_province_insert` BEFORE INSERT ON `province` FOR EACH ROW BEGIN
        IF NEW.created_at IS NULL THEN
            SET NEW.created_at = CONVERT_TZ(UTC_TIMESTAMP(), '+00:00', '+07:00');
        END IF;
        IF NEW.updated_at IS NULL THEN
            SET NEW.updated_at = CONVERT_TZ(UTC_TIMESTAMP(), '+00:00', '+07:00');
        END IF;
    END
;;
delimiter ;

-- ----------------------------
-- Triggers structure for table province
-- ----------------------------
DROP TRIGGER IF EXISTS `before_province_update`;
delimiter ;;
CREATE TRIGGER `before_province_update` BEFORE UPDATE ON `province` FOR EACH ROW BEGIN
        SET NEW.updated_at = CONVERT_TZ(UTC_TIMESTAMP(), '+00:00', '+07:00');
    END
;;
delimiter ;

-- ----------------------------
-- Triggers structure for table roles
-- ----------------------------
DROP TRIGGER IF EXISTS `before_roles_insert`;
delimiter ;;
CREATE TRIGGER `before_roles_insert` BEFORE INSERT ON `roles` FOR EACH ROW BEGIN
        IF NEW.created_at IS NULL THEN
            SET NEW.created_at = CONVERT_TZ(UTC_TIMESTAMP(), '+00:00', '+07:00');
        END IF;
        IF NEW.updated_at IS NULL THEN
            SET NEW.updated_at = CONVERT_TZ(UTC_TIMESTAMP(), '+00:00', '+07:00');
        END IF;
    END
;;
delimiter ;

-- ----------------------------
-- Triggers structure for table roles
-- ----------------------------
DROP TRIGGER IF EXISTS `before_roles_update`;
delimiter ;;
CREATE TRIGGER `before_roles_update` BEFORE UPDATE ON `roles` FOR EACH ROW BEGIN
        SET NEW.updated_at = CONVERT_TZ(UTC_TIMESTAMP(), '+00:00', '+07:00');
    END
;;
delimiter ;

-- ----------------------------
-- Triggers structure for table roles_assignment
-- ----------------------------
DROP TRIGGER IF EXISTS `before_roles_assingment_insert`;
delimiter ;;
CREATE TRIGGER `before_roles_assingment_insert` BEFORE INSERT ON `roles_assignment` FOR EACH ROW BEGIN
        IF NEW.created_at IS NULL THEN
            SET NEW.created_at = CONVERT_TZ(UTC_TIMESTAMP(), '+00:00', '+07:00');
        END IF;
        IF NEW.updated_at IS NULL THEN
            SET NEW.updated_at = CONVERT_TZ(UTC_TIMESTAMP(), '+00:00', '+07:00');
        END IF;
    END
;;
delimiter ;

-- ----------------------------
-- Triggers structure for table roles_assignment
-- ----------------------------
DROP TRIGGER IF EXISTS `before_roles_assingment_update`;
delimiter ;;
CREATE TRIGGER `before_roles_assingment_update` BEFORE UPDATE ON `roles_assignment` FOR EACH ROW BEGIN
        SET NEW.updated_at = CONVERT_TZ(UTC_TIMESTAMP(), '+00:00', '+07:00');
    END
;;
delimiter ;

-- ----------------------------
-- Triggers structure for table sensor
-- ----------------------------
DROP TRIGGER IF EXISTS `before_sensor_insert`;
delimiter ;;
CREATE TRIGGER `before_sensor_insert` BEFORE INSERT ON `sensor` FOR EACH ROW BEGIN
        IF NEW.created_at IS NULL THEN
            SET NEW.created_at = CONVERT_TZ(UTC_TIMESTAMP(), '+00:00', '+07:00');
        END IF;
        IF NEW.updated_at IS NULL THEN
            SET NEW.updated_at = CONVERT_TZ(UTC_TIMESTAMP(), '+00:00', '+07:00');
        END IF;
    END
;;
delimiter ;

-- ----------------------------
-- Triggers structure for table sensor
-- ----------------------------
DROP TRIGGER IF EXISTS `before_sensor_update`;
delimiter ;;
CREATE TRIGGER `before_sensor_update` BEFORE UPDATE ON `sensor` FOR EACH ROW BEGIN
        SET NEW.updated_at = CONVERT_TZ(UTC_TIMESTAMP(), '+00:00', '+07:00');
    END
;;
delimiter ;

-- ----------------------------
-- Triggers structure for table sensor_type
-- ----------------------------
DROP TRIGGER IF EXISTS `before_sensor_type_insert`;
delimiter ;;
CREATE TRIGGER `before_sensor_type_insert` BEFORE INSERT ON `sensor_type` FOR EACH ROW BEGIN
        IF NEW.created_at IS NULL THEN
            SET NEW.created_at = CONVERT_TZ(UTC_TIMESTAMP(), '+00:00', '+07:00');
        END IF;
        IF NEW.updated_at IS NULL THEN
            SET NEW.updated_at = CONVERT_TZ(UTC_TIMESTAMP(), '+00:00', '+07:00');
        END IF;
    END
;;
delimiter ;

-- ----------------------------
-- Triggers structure for table sensor_type
-- ----------------------------
DROP TRIGGER IF EXISTS `before_sensor_type_update`;
delimiter ;;
CREATE TRIGGER `before_sensor_type_update` BEFORE UPDATE ON `sensor_type` FOR EACH ROW BEGIN
        SET NEW.updated_at = CONVERT_TZ(UTC_TIMESTAMP(), '+00:00', '+07:00');
    END
;;
delimiter ;

-- ----------------------------
-- Triggers structure for table sites
-- ----------------------------
DROP TRIGGER IF EXISTS `before_sites_insert`;
delimiter ;;
CREATE TRIGGER `before_sites_insert` BEFORE INSERT ON `sites` FOR EACH ROW BEGIN
        IF NEW.created_at IS NULL THEN
            SET NEW.created_at = CONVERT_TZ(UTC_TIMESTAMP(), '+00:00', '+07:00');
        END IF;
        IF NEW.updated_at IS NULL THEN
            SET NEW.updated_at = CONVERT_TZ(UTC_TIMESTAMP(), '+00:00', '+07:00');
        END IF;
    END
;;
delimiter ;

-- ----------------------------
-- Triggers structure for table sites
-- ----------------------------
DROP TRIGGER IF EXISTS `before_sites_update`;
delimiter ;;
CREATE TRIGGER `before_sites_update` BEFORE UPDATE ON `sites` FOR EACH ROW BEGIN
        SET NEW.updated_at = CONVERT_TZ(UTC_TIMESTAMP(), '+00:00', '+07:00');
    END
;;
delimiter ;

-- ----------------------------
-- Triggers structure for table sites_type
-- ----------------------------
DROP TRIGGER IF EXISTS `before_sites_type_insert`;
delimiter ;;
CREATE TRIGGER `before_sites_type_insert` BEFORE INSERT ON `sites_type` FOR EACH ROW BEGIN
        IF NEW.created_at IS NULL THEN
            SET NEW.created_at = CONVERT_TZ(UTC_TIMESTAMP(), '+00:00', '+07:00');
        END IF;
        IF NEW.updated_at IS NULL THEN
            SET NEW.updated_at = CONVERT_TZ(UTC_TIMESTAMP(), '+00:00', '+07:00');
        END IF;
    END
;;
delimiter ;

-- ----------------------------
-- Triggers structure for table sites_type
-- ----------------------------
DROP TRIGGER IF EXISTS `before_sites_type_update`;
delimiter ;;
CREATE TRIGGER `before_sites_type_update` BEFORE UPDATE ON `sites_type` FOR EACH ROW BEGIN
        SET NEW.updated_at = CONVERT_TZ(UTC_TIMESTAMP(), '+00:00', '+07:00');
    END
;;
delimiter ;

-- ----------------------------
-- Triggers structure for table user
-- ----------------------------
DROP TRIGGER IF EXISTS `before_user_insert`;
delimiter ;;
CREATE TRIGGER `before_user_insert` BEFORE INSERT ON `user` FOR EACH ROW BEGIN
        IF NEW.created_at IS NULL THEN
            SET NEW.created_at = CONVERT_TZ(UTC_TIMESTAMP(), '+00:00', '+07:00');
        END IF;
        IF NEW.updated_at IS NULL THEN
            SET NEW.updated_at = CONVERT_TZ(UTC_TIMESTAMP(), '+00:00', '+07:00');
        END IF;
    END
;;
delimiter ;

-- ----------------------------
-- Triggers structure for table user
-- ----------------------------
DROP TRIGGER IF EXISTS `before_user_update`;
delimiter ;;
CREATE TRIGGER `before_user_update` BEFORE UPDATE ON `user` FOR EACH ROW BEGIN
        SET NEW.updated_at = CONVERT_TZ(UTC_TIMESTAMP(), '+00:00', '+07:00');
    END
;;
delimiter ;

-- ----------------------------
-- Triggers structure for table userlogin
-- ----------------------------
DROP TRIGGER IF EXISTS `before_userlogin_insert`;
delimiter ;;
CREATE TRIGGER `before_userlogin_insert` BEFORE INSERT ON `userlogin` FOR EACH ROW BEGIN
        IF NEW.created_at IS NULL THEN
            SET NEW.created_at = CONVERT_TZ(UTC_TIMESTAMP(), '+00:00', '+07:00');
        END IF;
        IF NEW.updated_at IS NULL THEN
            SET NEW.updated_at = CONVERT_TZ(UTC_TIMESTAMP(), '+00:00', '+07:00');
        END IF;
    END
;;
delimiter ;

-- ----------------------------
-- Triggers structure for table userlogin
-- ----------------------------
DROP TRIGGER IF EXISTS `before_userlogin_update`;
delimiter ;;
CREATE TRIGGER `before_userlogin_update` BEFORE UPDATE ON `userlogin` FOR EACH ROW BEGIN
        SET NEW.updated_at = CONVERT_TZ(UTC_TIMESTAMP(), '+00:00', '+07:00');
    END
;;
delimiter ;

SET FOREIGN_KEY_CHECKS = 1;
-- Make FK-related column types match exactly
SET FOREIGN_KEY_CHECKS = 0;

-- Ensure the referenced PK is INT (signed)
ALTER TABLE `floor`
  MODIFY COLUMN `floor_id` INT NOT NULL;

-- Ensure all referencing columns are INT (signed) too
ALTER TABLE `department_building`
  MODIFY COLUMN `floor_id` INT NULL;

-- Patient currently has TINYINT; make it INT to be consistent
ALTER TABLE `patient`
  MODIFY COLUMN `floor_id` INT NULL;

SET FOREIGN_KEY_CHECKS = 1;
