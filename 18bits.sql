/*
 Navicat Premium Dump SQL

 Source Server         : skez
 Source Server Type    : MySQL
 Source Server Version : 90400 (9.4.0)
 Source Host           : interchange.proxy.rlwy.net:27959
 Source Schema         : 8bits

 Target Server Type    : MySQL
 Target Server Version : 90400 (9.4.0)
 File Encoding         : 65001

 Date: 18/09/2025 21:28:17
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
) ENGINE = InnoDB AUTO_INCREMENT = 12 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of bed
-- ----------------------------
INSERT INTO `bed` VALUES (1, 1, NULL, NULL, '2025-09-15 04:34:07', '2025-09-15 04:34:07');
INSERT INTO `bed` VALUES (2, 2, NULL, NULL, '2025-09-15 04:34:17', '2025-09-15 04:34:17');
INSERT INTO `bed` VALUES (3, 27, NULL, NULL, '2025-09-15 04:34:29', '2025-09-15 04:34:29');
INSERT INTO `bed` VALUES (4, 28, NULL, NULL, '2025-09-15 04:34:36', '2025-09-15 04:34:36');
INSERT INTO `bed` VALUES (5, 1, NULL, NULL, '2025-09-16 05:53:33', '2025-09-16 05:53:33');

-- ----------------------------
-- Table structure for building
-- ----------------------------
DROP TABLE IF EXISTS `building`;
CREATE TABLE `building`  (
  `building_id` int NOT NULL AUTO_INCREMENT,
  `sites_id` int NULL DEFAULT NULL,
  `global_id` int NULL DEFAULT NULL,
  `build_name` varchar(60) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `lat` float(10, 6) NULL DEFAULT NULL,
  `lng` float(10, 6) NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT NULL,
  `updated_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`building_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 21 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = COMPACT;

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
INSERT INTO `building` VALUES (20, 1, 1, 'test', 11.000000, 11.000000, '2025-09-18 18:48:26', '2025-09-18 18:48:26');

-- ----------------------------
-- Table structure for department_building
-- ----------------------------
DROP TABLE IF EXISTS `department_building`;
CREATE TABLE `department_building`  (
  `department_building_id` int NOT NULL AUTO_INCREMENT,
  `department_Id` int NULL DEFAULT NULL,
  `building_Id` int NULL DEFAULT NULL,
  `floor_id` int NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT NULL,
  `updated_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`department_building_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 57 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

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
INSERT INTO `department_building` VALUES (52, 21, 1, 1, NULL, NULL);
INSERT INTO `department_building` VALUES (56, 22, 1, 1, NULL, NULL);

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
) ENGINE = InnoDB AUTO_INCREMENT = 24 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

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
INSERT INTO `departments` VALUES (21, 'oo', '2025-09-16 18:53:59', '2025-09-16 18:54:19');
INSERT INTO `departments` VALUES (22, 'nn', '2025-09-16 19:31:45', '2025-09-16 20:47:34');

-- ----------------------------
-- Table structure for floor
-- ----------------------------
DROP TABLE IF EXISTS `floor`;
CREATE TABLE `floor`  (
  `floor_id` tinyint NOT NULL AUTO_INCREMENT,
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
) ENGINE = InnoDB AUTO_INCREMENT = 344 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of history_notification
-- ----------------------------
INSERT INTO `history_notification` VALUES (1, 1006, '1899-11-29 10:11:12', 'สัญญาณชีพผิดปกติ', 'อัตราการเต้นหัวใจ: 120 bpm', 1, 1, 1, 1, '1', 'AC:FF:1A:D0', 3, '1898-11-29 20:00:56', 'แพ้ยาฟห', 'แผนกจิตเวต', 200);
INSERT INTO `history_notification` VALUES (2, 1, '2025-07-24 04:26:52', 'HeartRate', 'SpO2', 17, 1, 1, 3, 'HeartRate', '', 3, '2025-07-24 04:26:52', 'ระดับออกซิเจนในเลือด: 50% (ต่ำกว่า 90%)', '', 0);
INSERT INTO `history_notification` VALUES (3, 1, '2025-07-24 04:26:57', 'SpO2', 'HeartRate', 16, 2, 1, 2, 'SpO2', '', 3, '2025-07-24 04:26:57', 'อัตราการเต้นของหัวใจ: 50 bpm (ต่ำกว่า 60 bpm)', '', 0);
INSERT INTO `history_notification` VALUES (4, 5, '2025-07-24 04:27:01', 'HeartRate', 'HeartRate', 15, 13, 1, 3, 'HeartRate', '', 3, '2025-07-24 04:27:01', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (5, 5, '2025-07-24 04:27:01', 'SpO2', 'SpO2', 14, 14, 1, 2, 'SpO2', '', 3, '2025-07-24 04:27:01', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (6, 5, '2025-07-24 04:27:02', 'BedSensor', 'BedSensor', 13, 15, 1, 1, 'BedSensor', '', 3, '2025-07-24 04:27:02', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (7, 4, '2025-07-24 04:27:02', 'HeartRate', 'HeartRate', 12, 10, 1, 3, 'HeartRate', '', 3, '2025-07-24 04:27:02', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (8, 3, '2025-07-24 04:27:02', 'SpO2', 'SpO2', 11, 8, 1, 2, 'SpO2', '', 3, '2025-07-24 04:27:02', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (9, 3, '2025-07-24 04:27:02', 'BedSensor', 'BedSensor', 10, 9, 1, 1, 'BedSensor', '', 3, '2025-07-24 04:27:02', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (10, 2, '2025-07-24 04:27:02', 'HeartRate', 'HeartRate', 9, 4, 1, 3, 'HeartRate', '', 3, '2025-07-24 04:27:02', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (11, 1, '2025-07-24 04:31:13', 'HeartRate', 'SpO2', 17, 1, 1, 3, 'HeartRate', '', 3, '2025-07-24 04:31:13', 'ระดับออกซิเจนในเลือด: 50% (ต่ำกว่า 90%)', '', 0);
INSERT INTO `history_notification` VALUES (12, 1, '2025-07-24 04:31:18', 'HeartRate', 'SpO2', 18, 1, 1, 3, 'HeartRate', '', 3, '2025-07-24 04:31:18', 'ระดับออกซิเจนในเลือด: 50% (ต่ำกว่า 90%)', '', 0);
INSERT INTO `history_notification` VALUES (13, 1, '2025-07-24 04:33:22', 'SpO2', 'อัตราการเต้นของหัวใจ: 50 bpm (ต่ำกว่า 60 bpm)', 16, 2, 1, 2, 'SpO2', '', 3, '2025-07-24 04:33:22', 'อัตราการเต้นของหัวใจ: 50 bpm (ต่ำกว่า 60 bpm)', '', 0);
INSERT INTO `history_notification` VALUES (14, 5, '2025-07-24 04:33:22', 'HeartRate', 'หลุดการเชื่อมต่อ', 15, 13, 1, 3, 'HeartRate', '', 3, '2025-07-24 04:33:22', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (15, 5, '2025-07-24 04:33:22', 'SpO2', 'หลุดการเชื่อมต่อ', 14, 14, 1, 2, 'SpO2', '', 3, '2025-07-24 04:33:22', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (16, 5, '2025-07-24 04:33:22', 'BedSensor', 'หลุดการเชื่อมต่อ', 13, 15, 1, 1, 'BedSensor', '', 3, '2025-07-24 04:33:22', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (17, 3, '2025-07-24 04:33:22', 'HeartRate', 'หลุดการเชื่อมต่อ', 12, 7, 1, 3, 'HeartRate', '', 3, '2025-07-24 04:33:22', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (18, 3, '2025-07-24 04:33:22', 'SpO2', 'หลุดการเชื่อมต่อ', 11, 8, 1, 2, 'SpO2', '', 3, '2025-07-24 04:33:22', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (19, 3, '2025-07-24 04:33:22', 'BedSensor', 'หลุดการเชื่อมต่อ', 10, 9, 1, 1, 'BedSensor', '', 3, '2025-07-24 04:33:22', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (20, 2, '2025-07-24 04:33:22', 'HeartRate', 'หลุดการเชื่อมต่อ', 9, 4, 1, 3, 'HeartRate', '', 3, '2025-07-24 04:33:22', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (21, 2, '2025-07-24 04:33:23', 'SpO2', 'หลุดการเชื่อมต่อ', 8, 5, 1, 2, 'SpO2', '', 3, '2025-07-24 04:33:23', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (22, 2, '2025-07-24 04:33:23', 'BedSensor', 'หลุดการเชื่อมต่อ', 7, 6, 1, 1, 'BedSensor', '', 3, '2025-07-24 04:33:23', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (23, 1, '2025-07-24 04:33:23', 'HeartRate', 'หลุดการเชื่อมต่อ', 4, 1, 1, 3, 'HeartRate', '', 3, '2025-07-24 04:33:23', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (24, 4, '2025-07-24 04:33:23', 'SpO2', 'หลุดการเชื่อมต่อ', 3, 11, 1, 2, 'SpO2', '', 3, '2025-07-24 04:33:23', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (25, 4, '2025-07-24 04:33:23', 'BedSensor', 'หลุดการเชื่อมต่อ', 2, 12, 1, 1, 'BedSensor', '', 3, '2025-07-24 04:33:23', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (26, 1, '2025-07-24 04:35:14', 'HeartRate', 'อัตราการเต้นของหัวใจ: 50 bpm (ต่ำกว่า 90 bpm)', 17, 1, 1, 3, 'HeartRate', '', 3, '2025-07-24 04:35:14', 'อัตราการเต้นของหัวใจ: 50 bpm (ต่ำกว่า 90 bpm)', '', 0);
INSERT INTO `history_notification` VALUES (27, 1, '2025-07-24 14:39:51', 'HeartRate', 'อัตราการเต้นของหัวใจ: 50 bpm (ต่ำกว่า 90 bpm)', 17, 1, 1, 3, 'HeartRate', '', 3, '2025-07-24 14:39:51', 'อัตราการเต้นของหัวใจ: 50 bpm (ต่ำกว่า 90 bpm)', '', 0);
INSERT INTO `history_notification` VALUES (28, 5, '2025-07-24 21:14:37', 'HeartRate', 'หลุดการเชื่อมต่อ', 15, 13, 1, 3, 'HeartRate', '', 2, '2025-07-24 21:14:37', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (29, 5, '2025-07-24 21:14:40', 'SpO2', 'หลุดการเชื่อมต่อ', 14, 14, 1, 2, 'SpO2', '', 2, '2025-07-24 21:14:40', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (30, 5, '2025-07-24 21:14:40', 'BedSensor', 'หลุดการเชื่อมต่อ', 13, 15, 1, 1, 'BedSensor', '', 2, '2025-07-24 21:14:40', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (31, 2, '2025-07-24 21:14:41', 'SpO2', 'หลุดการเชื่อมต่อ', 12, 5, 1, 2, 'SpO2', '', 2, '2025-07-24 21:14:41', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (32, 3, '2025-07-24 21:14:42', 'BedSensor', 'หลุดการเชื่อมต่อ', 11, 9, 1, 1, 'BedSensor', '', 2, '2025-07-24 21:14:42', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (33, 2, '2025-07-24 21:14:43', 'BedSensor', 'หลุดการเชื่อมต่อ', 10, 6, 1, 1, 'BedSensor', '', 2, '2025-07-24 21:14:43', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (34, 2, '2025-07-24 21:14:44', 'HeartRate', 'หลุดการเชื่อมต่อ', 9, 4, 1, 3, 'HeartRate', '', 2, '2025-07-24 21:14:44', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (35, 3, '2025-07-24 21:14:44', 'HeartRate', 'หลุดการเชื่อมต่อ', 8, 7, 1, 3, 'HeartRate', '', 2, '2025-07-24 21:14:44', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (36, 4, '2025-07-24 21:14:44', 'HeartRate', 'หลุดการเชื่อมต่อ', 7, 10, 1, 3, 'HeartRate', '', 2, '2025-07-24 21:14:44', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (37, 1, '2025-07-24 21:14:46', 'BedSensor', 'หลุดการเชื่อมต่อ', 1, 3, 1, 1, 'BedSensor', '', 2, '2025-07-24 21:14:46', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (38, 4, '2025-07-24 21:14:47', 'BedSensor', 'หลุดการเชื่อมต่อ', 2, 12, 1, 1, 'BedSensor', '', 2, '2025-07-24 21:14:47', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (39, 4, '2025-07-24 21:14:48', 'SpO2', 'หลุดการเชื่อมต่อ', 3, 11, 1, 2, 'SpO2', '', 2, '2025-07-24 21:14:48', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (40, 1, '2025-07-24 21:14:48', 'HeartRate', 'หลุดการเชื่อมต่อ', 4, 1, 1, 3, 'HeartRate', '', 2, '2025-07-24 21:14:48', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (41, 3, '2025-07-24 21:14:49', 'SpO2', 'หลุดการเชื่อมต่อ', 5, 8, 1, 2, 'SpO2', '', 2, '2025-07-24 21:14:49', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (42, 1, '2025-07-24 21:14:50', 'SpO2', 'หลุดการเชื่อมต่อ', 6, 2, 1, 2, 'SpO2', '', 2, '2025-07-24 21:14:50', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (43, 1, '2025-07-24 21:15:19', 'SpO2', 'หลุดการเชื่อมต่อ', 30, 2, 1, 2, 'SpO2', '', 1, '2025-07-24 21:15:19', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (44, 3, '2025-07-24 21:15:25', 'SpO2', 'หลุดการเชื่อมต่อ', 29, 8, 1, 2, 'SpO2', '', 1, '2025-07-24 21:15:25', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (45, 1, '2025-07-24 21:15:25', 'HeartRate', 'หลุดการเชื่อมต่อ', 28, 1, 1, 3, 'HeartRate', '', 1, '2025-07-24 21:15:25', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (46, 4, '2025-07-24 21:15:26', 'SpO2', 'หลุดการเชื่อมต่อ', 27, 11, 1, 2, 'SpO2', '', 1, '2025-07-24 21:15:26', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (47, 4, '2025-07-24 21:15:26', 'BedSensor', 'หลุดการเชื่อมต่อ', 26, 12, 1, 1, 'BedSensor', '', 1, '2025-07-24 21:15:26', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (48, 1, '2025-07-24 21:15:26', 'BedSensor', 'หลุดการเชื่อมต่อ', 25, 3, 1, 1, 'BedSensor', '', 1, '2025-07-24 21:15:26', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (49, 4, '2025-07-24 21:15:26', 'HeartRate', 'หลุดการเชื่อมต่อ', 24, 10, 1, 3, 'HeartRate', '', 1, '2025-07-24 21:15:26', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (50, 3, '2025-07-24 21:15:26', 'HeartRate', 'หลุดการเชื่อมต่อ', 23, 7, 1, 3, 'HeartRate', '', 1, '2025-07-24 21:15:26', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (51, 2, '2025-07-24 21:15:26', 'HeartRate', 'หลุดการเชื่อมต่อ', 22, 4, 1, 3, 'HeartRate', '', 1, '2025-07-24 21:15:26', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (52, 2, '2025-07-24 21:15:26', 'BedSensor', 'หลุดการเชื่อมต่อ', 21, 6, 1, 1, 'BedSensor', '', 1, '2025-07-24 21:15:26', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (53, 3, '2025-07-24 21:15:26', 'BedSensor', 'หลุดการเชื่อมต่อ', 20, 9, 1, 1, 'BedSensor', '', 1, '2025-07-24 21:15:26', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (54, 2, '2025-07-24 21:15:26', 'SpO2', 'หลุดการเชื่อมต่อ', 19, 5, 1, 2, 'SpO2', '', 1, '2025-07-24 21:15:26', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (55, 5, '2025-07-24 21:15:26', 'BedSensor', 'หลุดการเชื่อมต่อ', 18, 15, 1, 1, 'BedSensor', '', 1, '2025-07-24 21:15:26', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (56, 5, '2025-07-24 21:15:27', 'SpO2', 'หลุดการเชื่อมต่อ', 17, 14, 1, 2, 'SpO2', '', 1, '2025-07-24 21:15:27', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (57, 5, '2025-07-24 21:15:27', 'HeartRate', 'หลุดการเชื่อมต่อ', 16, 13, 1, 3, 'HeartRate', '', 1, '2025-07-24 21:15:27', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (58, 1, '2025-07-24 23:49:39', 'SpO2', 'หลุดการเชื่อมต่อ', 16, 2, 1, 2, 'SpO2', '', 4, '2025-07-24 23:49:39', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (59, 2, '2025-07-24 23:49:40', 'SpO2', 'หลุดการเชื่อมต่อ', 15, 5, 1, 2, 'SpO2', '', 4, '2025-07-24 23:49:40', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (60, 2, '2025-07-24 23:49:40', 'HeartRate', 'หลุดการเชื่อมต่อ', 14, 4, 1, 3, 'HeartRate', '', 4, '2025-07-24 23:49:40', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (61, 3, '2025-07-24 23:49:40', 'SpO2', 'หลุดการเชื่อมต่อ', 13, 8, 1, 2, 'SpO2', '', 4, '2025-07-24 23:49:40', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (62, 5, '2025-07-24 23:49:40', 'SpO2', 'หลุดการเชื่อมต่อ', 12, 14, 1, 2, 'SpO2', '', 4, '2025-07-24 23:49:40', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (63, 5, '2025-07-24 23:49:40', 'HeartRate', 'หลุดการเชื่อมต่อ', 11, 13, 1, 3, 'HeartRate', '', 4, '2025-07-24 23:49:40', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (64, 5, '2025-07-24 23:49:40', 'BedSensor', 'หลุดการเชื่อมต่อ', 10, 15, 1, 1, 'BedSensor', '', 4, '2025-07-24 23:49:40', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (65, 4, '2025-07-24 23:49:40', 'HeartRate', 'หลุดการเชื่อมต่อ', 9, 10, 1, 3, 'HeartRate', '', 4, '2025-07-24 23:49:40', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (66, 4, '2025-07-24 23:49:40', 'SpO2', 'หลุดการเชื่อมต่อ', 8, 11, 1, 2, 'SpO2', '', 4, '2025-07-24 23:49:40', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (67, 3, '2025-07-24 23:49:40', 'BedSensor', 'หลุดการเชื่อมต่อ', 7, 9, 1, 1, 'BedSensor', '', 4, '2025-07-24 23:49:40', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (68, 3, '2025-07-24 23:49:41', 'HeartRate', 'หลุดการเชื่อมต่อ', 6, 7, 1, 3, 'HeartRate', '', 4, '2025-07-24 23:49:41', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (69, 2, '2025-07-24 23:49:41', 'BedSensor', 'หลุดการเชื่อมต่อ', 4, 6, 1, 1, 'BedSensor', '', 4, '2025-07-24 23:49:41', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (70, 4, '2025-07-24 23:49:41', 'BedSensor', 'หลุดการเชื่อมต่อ', 2, 12, 1, 1, 'BedSensor', '', 4, '2025-07-24 23:49:41', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (71, 4, '2025-07-24 23:51:40', 'BedSensor', 'หลุดการเชื่อมต่อ', 29, 12, 1, 1, 'BedSensor', '', 3, '2025-07-24 23:51:40', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (72, 1, '2025-07-25 03:17:06', 'SpO2', 'หลุดการเชื่อมต่อ', 15, 2, 1, 2, 'SpO2', '', 4, '2025-07-25 03:17:06', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (73, 2, '2025-07-25 03:17:06', 'HeartRate', 'หลุดการเชื่อมต่อ', 14, 4, 1, 3, 'HeartRate', '', 4, '2025-07-25 03:17:06', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (74, 5, '2025-08-08 05:17:51', 'SpO2', 'หลุดการเชื่อมต่อ', 15, 14, 1, 2, 'SpO2', '', 4, '2025-08-08 05:17:51', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (75, 5, '2025-08-09 18:05:53', 'SpO2', 'หลุดการเชื่อมต่อ', 15, 14, 1, 2, 'SpO2', '', 5, '2025-08-09 18:05:53', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (76, 5, '2025-08-09 18:05:54', 'BedSensor', 'หลุดการเชื่อมต่อ', 14, 15, 1, 1, 'BedSensor', '', 5, '2025-08-09 18:05:54', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (77, 1, '2025-08-09 18:05:55', 'SpO2', 'หลุดการเชื่อมต่อ', 13, 2, 1, 2, 'SpO2', '', 5, '2025-08-09 18:05:55', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (78, 5, '2025-08-09 18:05:55', 'HeartRate', 'หลุดการเชื่อมต่อ', 11, 13, 1, 3, 'HeartRate', '', 5, '2025-08-09 18:05:55', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (79, 5, '2025-08-09 18:06:00', 'HeartRate', 'หลุดการเชื่อมต่อ', 15, 13, 1, 3, 'HeartRate', '', 3, '2025-08-09 18:06:00', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (80, 5, '2025-08-09 18:06:00', 'SpO2', 'หลุดการเชื่อมต่อ', 14, 14, 1, 2, 'SpO2', '', 3, '2025-08-09 18:06:00', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (81, 5, '2025-08-09 18:06:00', 'BedSensor', 'หลุดการเชื่อมต่อ', 13, 15, 1, 1, 'BedSensor', '', 3, '2025-08-09 18:06:00', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (82, 1, '2025-08-09 18:06:00', 'HeartRate', 'หลุดการเชื่อมต่อ', 12, 1, 1, 3, 'HeartRate', '', 3, '2025-08-09 18:06:00', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (83, 1, '2025-08-09 18:06:00', 'SpO2', 'หลุดการเชื่อมต่อ', 11, 2, 1, 2, 'SpO2', '', 3, '2025-08-09 18:06:00', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (84, 4, '2025-08-09 18:06:00', 'HeartRate', 'หลุดการเชื่อมต่อ', 10, 10, 1, 3, 'HeartRate', '', 3, '2025-08-09 18:06:00', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (85, 3, '2025-08-09 18:06:00', 'BedSensor', 'หลุดการเชื่อมต่อ', 9, 9, 1, 1, 'BedSensor', '', 3, '2025-08-09 18:06:00', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (86, 2, '2025-08-09 18:06:01', 'HeartRate', 'หลุดการเชื่อมต่อ', 8, 4, 1, 3, 'HeartRate', '', 3, '2025-08-09 18:06:01', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (87, 3, '2025-08-09 18:05:59', 'BedSensor', 'หลุดการเชื่อมต่อ', 10, 9, 1, 1, 'BedSensor', '', 5, '2025-08-09 18:05:59', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (88, 3, '2025-08-09 18:06:01', 'SpO2', 'หลุดการเชื่อมต่อ', 7, 8, 1, 2, 'SpO2', '', 3, '2025-08-09 18:06:01', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (89, 3, '2025-08-09 18:06:01', 'HeartRate', 'หลุดการเชื่อมต่อ', 6, 7, 1, 3, 'HeartRate', '', 3, '2025-08-09 18:06:01', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (90, 2, '2025-08-09 18:06:01', 'SpO2', 'หลุดการเชื่อมต่อ', 5, 5, 1, 2, 'SpO2', '', 3, '2025-08-09 18:06:01', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (91, 2, '2025-08-09 18:06:01', 'BedSensor', 'หลุดการเชื่อมต่อ', 4, 6, 1, 1, 'BedSensor', '', 3, '2025-08-09 18:06:01', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (92, 4, '2025-08-09 18:06:01', 'SpO2', 'หลุดการเชื่อมต่อ', 3, 11, 1, 2, 'SpO2', '', 3, '2025-08-09 18:06:01', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (93, 4, '2025-08-09 18:06:01', 'BedSensor', 'หลุดการเชื่อมต่อ', 2, 12, 1, 1, 'BedSensor', '', 3, '2025-08-09 18:06:01', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (94, 1, '2025-08-09 18:06:01', 'BedSensor', 'หลุดการเชื่อมต่อ', 1, 3, 1, 1, 'BedSensor', '', 3, '2025-08-09 18:06:01', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (95, 3, '2025-08-09 18:06:10', 'BedSensor', 'หลุดการเชื่อมต่อ', 20, 9, 1, 1, 'BedSensor', '', 5, '2025-08-09 18:06:10', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (96, 5, '2025-08-09 18:06:11', 'HeartRate', 'หลุดการเชื่อมต่อ', 19, 13, 1, 3, 'HeartRate', '', 5, '2025-08-09 18:06:11', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (97, 1, '2025-08-09 18:06:12', 'SpO2', 'หลุดการเชื่อมต่อ', 18, 2, 1, 2, 'SpO2', '', 5, '2025-08-09 18:06:12', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (98, 5, '2025-08-09 18:06:13', 'SpO2', 'หลุดการเชื่อมต่อ', 16, 14, 1, 2, 'SpO2', '', 5, '2025-08-09 18:06:13', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (99, 5, '2025-08-09 18:06:13', 'BedSensor', 'หลุดการเชื่อมต่อ', 17, 15, 1, 1, 'BedSensor', '', 5, '2025-08-09 18:06:13', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (100, 5, '2025-08-09 18:09:13', 'HeartRate', 'หลุดการเชื่อมต่อ', 15, 13, 1, 3, 'HeartRate', '', 3, '2025-08-09 18:09:13', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (101, 5, '2025-08-09 18:09:14', 'SpO2', 'หลุดการเชื่อมต่อ', 14, 14, 1, 2, 'SpO2', '', 3, '2025-08-09 18:09:14', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (102, 5, '2025-08-09 18:09:14', 'BedSensor', 'หลุดการเชื่อมต่อ', 13, 15, 1, 1, 'BedSensor', '', 3, '2025-08-09 18:09:14', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (103, 3, '2025-08-09 18:09:14', 'HeartRate', 'หลุดการเชื่อมต่อ', 12, 7, 1, 3, 'HeartRate', '', 3, '2025-08-09 18:09:14', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (104, 1, '2025-08-09 18:09:14', 'SpO2', 'หลุดการเชื่อมต่อ', 11, 2, 1, 2, 'SpO2', '', 3, '2025-08-09 18:09:14', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (105, 1, '2025-08-09 18:09:14', 'HeartRate', 'หลุดการเชื่อมต่อ', 10, 1, 1, 3, 'HeartRate', '', 3, '2025-08-09 18:09:14', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (106, 2, '2025-08-09 18:09:15', 'BedSensor', 'หลุดการเชื่อมต่อ', 9, 6, 1, 1, 'BedSensor', '', 3, '2025-08-09 18:09:15', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (107, 2, '2025-08-09 18:09:15', 'SpO2', 'หลุดการเชื่อมต่อ', 8, 5, 1, 2, 'SpO2', '', 3, '2025-08-09 18:09:15', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (108, 3, '2025-08-09 18:09:15', 'BedSensor', 'หลุดการเชื่อมต่อ', 7, 9, 1, 1, 'BedSensor', '', 3, '2025-08-09 18:09:15', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (109, 2, '2025-08-09 18:09:16', 'HeartRate', 'หลุดการเชื่อมต่อ', 6, 4, 1, 3, 'HeartRate', '', 3, '2025-08-09 18:09:16', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (110, 3, '2025-08-09 18:09:16', 'SpO2', 'หลุดการเชื่อมต่อ', 5, 8, 1, 2, 'SpO2', '', 3, '2025-08-09 18:09:16', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (111, 4, '2025-08-09 18:09:16', 'HeartRate', 'หลุดการเชื่อมต่อ', 4, 10, 1, 3, 'HeartRate', '', 3, '2025-08-09 18:09:16', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (112, 4, '2025-08-09 18:09:16', 'SpO2', 'หลุดการเชื่อมต่อ', 3, 11, 1, 2, 'SpO2', '', 3, '2025-08-09 18:09:16', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (113, 4, '2025-08-09 18:09:16', 'BedSensor', 'หลุดการเชื่อมต่อ', 2, 12, 1, 1, 'BedSensor', '', 3, '2025-08-09 18:09:16', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (114, 1, '2025-08-09 18:09:16', 'BedSensor', 'หลุดการเชื่อมต่อ', 1, 3, 1, 1, 'BedSensor', '', 3, '2025-08-09 18:09:16', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (115, 5, '2025-08-09 18:11:49', 'BedSensor', 'หลุดการเชื่อมต่อ', 25, 15, 1, 1, 'BedSensor', '', 5, '2025-08-09 18:11:49', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (116, 5, '2025-08-09 18:11:50', 'SpO2', 'หลุดการเชื่อมต่อ', 24, 14, 1, 2, 'SpO2', '', 5, '2025-08-09 18:11:50', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (117, 1, '2025-08-09 18:11:50', 'SpO2', 'หลุดการเชื่อมต่อ', 23, 2, 1, 2, 'SpO2', '', 5, '2025-08-09 18:11:50', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (118, 1, '2025-08-09 18:11:52', 'BedSensor', 'หลุดการเชื่อมต่อ', 27, 3, 1, 1, 'BedSensor', '', 3, '2025-08-09 18:11:52', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (119, 4, '2025-08-09 18:11:52', 'BedSensor', 'หลุดการเชื่อมต่อ', 26, 12, 1, 1, 'BedSensor', '', 3, '2025-08-09 18:11:52', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (120, 4, '2025-08-09 18:11:52', 'SpO2', 'หลุดการเชื่อมต่อ', 25, 11, 1, 2, 'SpO2', '', 3, '2025-08-09 18:11:52', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (121, 4, '2025-08-09 18:11:52', 'HeartRate', 'หลุดการเชื่อมต่อ', 24, 10, 1, 3, 'HeartRate', '', 3, '2025-08-09 18:11:52', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (122, 1, '2025-08-09 18:11:53', 'SpO2', 'หลุดการเชื่อมต่อ', 26, 2, 1, 2, 'SpO2', '', 5, '2025-08-09 18:11:53', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (123, 1, '2025-08-09 18:12:07', 'BedSensor', 'หลุดการเชื่อมต่อ', 1, 3, 1, 1, 'BedSensor', '', 5, '2025-08-09 18:12:07', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (124, 3, '2025-08-09 18:12:53', 'BedSensor', 'หลุดการเชื่อมต่อ', 21, 9, 1, 1, 'BedSensor', '', 5, '2025-08-09 18:12:53', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (125, 1, '2025-08-09 18:12:55', 'BedSensor', 'หลุดการเชื่อมต่อ', 28, 3, 1, 1, 'BedSensor', '', 5, '2025-08-09 18:12:55', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (126, 1, '2025-08-09 18:12:56', 'SpO2', 'หลุดการเชื่อมต่อ', 27, 2, 1, 2, 'SpO2', '', 5, '2025-08-09 18:12:56', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (127, 5, '2025-08-09 18:12:56', 'HeartRate', 'หลุดการเชื่อมต่อ', 22, 13, 1, 3, 'HeartRate', '', 5, '2025-08-09 18:12:56', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (128, 2, '2025-08-09 18:12:56', 'SpO2', 'หลุดการเชื่อมต่อ', 12, 5, 1, 2, 'SpO2', '', 5, '2025-08-09 18:12:56', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (129, 4, '2025-08-09 18:12:56', 'HeartRate', 'หลุดการเชื่อมต่อ', 9, 10, 1, 3, 'HeartRate', '', 5, '2025-08-09 18:12:56', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (130, 2, '2025-08-09 18:12:57', 'HeartRate', 'หลุดการเชื่อมต่อ', 8, 4, 1, 3, 'HeartRate', '', 5, '2025-08-09 18:12:57', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (131, 2, '2025-08-09 18:12:57', 'BedSensor', 'หลุดการเชื่อมต่อ', 7, 6, 1, 1, 'BedSensor', '', 5, '2025-08-09 18:12:57', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (132, 1, '2025-08-09 18:12:57', 'HeartRate', 'หลุดการเชื่อมต่อ', 6, 1, 1, 3, 'HeartRate', '', 5, '2025-08-09 18:12:57', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (133, 3, '2025-08-09 18:12:57', 'SpO2', 'หลุดการเชื่อมต่อ', 5, 8, 1, 2, 'SpO2', '', 5, '2025-08-09 18:12:57', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (134, 3, '2025-08-09 18:12:57', 'HeartRate', 'หลุดการเชื่อมต่อ', 4, 7, 1, 3, 'HeartRate', '', 5, '2025-08-09 18:12:57', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (135, 4, '2025-08-09 18:13:04', 'BedSensor', 'หลุดการเชื่อมต่อ', 2, 12, 1, 1, 'BedSensor', '', 5, '2025-08-09 18:13:04', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (136, 4, '2025-08-09 18:13:40', 'SpO2', 'หลุดการเชื่อมต่อ', 3, 11, 1, 2, 'SpO2', '', 5, '2025-08-09 18:13:40', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (137, 3, '2025-08-09 12:16:20', 'SpO2', 'หลุดการเชื่อมต่อ', 12, 8, 1, 2, 'SpO2', '', 3, '2025-08-09 12:16:20', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (138, 3, '2025-08-11 03:11:56', 'SpO2', 'หลุดการเชื่อมต่อ', 12, 8, 1, 2, 'SpO2', '', 3, '2025-08-11 03:11:56', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (139, 3, '2025-08-11 03:11:59', 'HeartRate', 'หลุดการเชื่อมต่อ', 11, 7, 1, 3, 'HeartRate', '', 3, '2025-08-11 03:11:59', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (140, 1, '2025-08-11 03:38:34', 'SpO2', 'หลุดการเชื่อมต่อ', 12, 2, 1, 2, 'SpO2', '', 3, '2025-08-11 03:38:34', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (141, 1, '2025-08-11 03:38:38', 'HeartRate', 'หลุดการเชื่อมต่อ', 11, 1, 1, 3, 'HeartRate', '', 3, '2025-08-11 03:38:38', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (142, 1, '2025-08-11 12:39:23', 'BedSensor', 'หลุดการเชื่อมต่อ', 1, 3, 1, 1, 'BedSensor', '', 3, '2025-08-11 12:39:23', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (143, 2, '2025-08-11 12:40:03', 'BedSensor', 'หลุดการเชื่อมต่อ', 3, 6, 1, 1, 'BedSensor', '', 3, '2025-08-11 12:40:03', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (144, 3, '2025-08-11 12:40:04', 'BedSensor', 'หลุดการเชื่อมต่อ', 5, 9, 1, 1, 'BedSensor', '', 3, '2025-08-11 12:40:04', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (145, 2, '2025-08-11 12:40:05', 'HeartRate', 'หลุดการเชื่อมต่อ', 6, 4, 1, 3, 'HeartRate', '', 3, '2025-08-11 12:40:05', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (146, 1, '2025-08-11 12:40:08', 'BedSensor', 'หลุดการเชื่อมต่อ', 13, 3, 1, 1, 'BedSensor', '', 3, '2025-08-11 12:40:08', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (147, 4, '2025-08-11 12:40:08', 'HeartRate', 'หลุดการเชื่อมต่อ', 12, 10, 1, 3, 'HeartRate', '', 3, '2025-08-11 12:40:08', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (148, 1, '2025-08-11 12:40:08', 'HeartRate', 'หลุดการเชื่อมต่อ', 11, 1, 1, 3, 'HeartRate', '', 3, '2025-08-11 12:40:08', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (149, 3, '2025-08-11 12:40:08', 'HeartRate', 'หลุดการเชื่อมต่อ', 10, 7, 1, 3, 'HeartRate', '', 3, '2025-08-11 12:40:08', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (150, 2, '2025-08-11 12:40:08', 'SpO2', 'หลุดการเชื่อมต่อ', 9, 5, 1, 2, 'SpO2', '', 3, '2025-08-11 12:40:08', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (151, 3, '2025-08-11 12:40:08', 'SpO2', 'หลุดการเชื่อมต่อ', 8, 8, 1, 2, 'SpO2', '', 3, '2025-08-11 12:40:08', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (152, 1, '2025-08-11 12:40:08', 'SpO2', 'หลุดการเชื่อมต่อ', 7, 2, 1, 2, 'SpO2', '', 3, '2025-08-11 12:40:08', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (153, 4, '2025-08-11 12:40:08', 'SpO2', 'หลุดการเชื่อมต่อ', 4, 11, 1, 2, 'SpO2', '', 3, '2025-08-11 12:40:08', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (154, 4, '2025-08-11 12:40:08', 'BedSensor', 'หลุดการเชื่อมต่อ', 2, 12, 1, 1, 'BedSensor', '', 3, '2025-08-11 12:40:08', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (155, 4, '2025-08-11 12:44:22', 'BedSensor', 'หลุดการเชื่อมต่อ', 25, 12, 1, 1, 'BedSensor', '', 3, '2025-08-11 12:44:22', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (156, 4, '2025-08-11 12:44:22', 'SpO2', 'หลุดการเชื่อมต่อ', 24, 11, 1, 2, 'SpO2', '', 3, '2025-08-11 12:44:22', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (157, 1, '2025-08-11 12:44:22', 'SpO2', 'หลุดการเชื่อมต่อ', 23, 2, 1, 2, 'SpO2', '', 3, '2025-08-11 12:44:22', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (158, 3, '2025-08-11 12:44:22', 'SpO2', 'หลุดการเชื่อมต่อ', 22, 8, 1, 2, 'SpO2', '', 3, '2025-08-11 12:44:22', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (159, 2, '2025-08-11 12:44:22', 'SpO2', 'หลุดการเชื่อมต่อ', 21, 5, 1, 2, 'SpO2', '', 3, '2025-08-11 12:44:22', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (160, 3, '2025-08-11 12:44:22', 'HeartRate', 'หลุดการเชื่อมต่อ', 20, 7, 1, 3, 'HeartRate', '', 3, '2025-08-11 12:44:22', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (161, 1, '2025-08-11 12:44:22', 'HeartRate', 'หลุดการเชื่อมต่อ', 19, 1, 1, 3, 'HeartRate', '', 3, '2025-08-11 12:44:22', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (162, 4, '2025-08-11 12:44:22', 'HeartRate', 'หลุดการเชื่อมต่อ', 18, 10, 1, 3, 'HeartRate', '', 3, '2025-08-11 12:44:22', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (163, 1, '2025-08-11 12:44:22', 'BedSensor', 'หลุดการเชื่อมต่อ', 17, 3, 1, 1, 'BedSensor', '', 3, '2025-08-11 12:44:22', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (164, 2, '2025-08-11 12:44:22', 'HeartRate', 'หลุดการเชื่อมต่อ', 16, 4, 1, 3, 'HeartRate', '', 3, '2025-08-11 12:44:22', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (165, 3, '2025-08-11 12:44:22', 'BedSensor', 'หลุดการเชื่อมต่อ', 15, 9, 1, 1, 'BedSensor', '', 3, '2025-08-11 12:44:22', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (166, 2, '2025-08-11 12:44:22', 'BedSensor', 'หลุดการเชื่อมต่อ', 14, 6, 1, 1, 'BedSensor', '', 3, '2025-08-11 12:44:22', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (167, 2, '2025-08-11 12:45:57', 'BedSensor', 'หลุดการเชื่อมต่อ', 37, 6, 1, 1, 'BedSensor', '', 3, '2025-08-11 12:45:57', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (168, 3, '2025-08-11 12:46:05', 'BedSensor', 'หลุดการเชื่อมต่อ', 36, 9, 1, 1, 'BedSensor', '', 3, '2025-08-11 12:46:05', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (169, 2, '2025-08-11 12:46:05', 'HeartRate', 'หลุดการเชื่อมต่อ', 35, 4, 1, 3, 'HeartRate', '', 3, '2025-08-11 12:46:05', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (170, 1, '2025-08-11 12:46:05', 'BedSensor', 'หลุดการเชื่อมต่อ', 34, 3, 1, 1, 'BedSensor', '', 3, '2025-08-11 12:46:05', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (171, 4, '2025-08-11 12:46:05', 'HeartRate', 'หลุดการเชื่อมต่อ', 33, 10, 1, 3, 'HeartRate', '', 3, '2025-08-11 12:46:05', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (172, 1, '2025-08-11 12:46:05', 'HeartRate', 'หลุดการเชื่อมต่อ', 32, 1, 1, 3, 'HeartRate', '', 3, '2025-08-11 12:46:05', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (173, 3, '2025-08-11 12:46:05', 'HeartRate', 'หลุดการเชื่อมต่อ', 31, 7, 1, 3, 'HeartRate', '', 3, '2025-08-11 12:46:05', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (174, 2, '2025-08-11 12:46:05', 'SpO2', 'หลุดการเชื่อมต่อ', 30, 5, 1, 2, 'SpO2', '', 3, '2025-08-11 12:46:05', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (175, 3, '2025-08-11 12:46:05', 'SpO2', 'หลุดการเชื่อมต่อ', 29, 8, 1, 2, 'SpO2', '', 3, '2025-08-11 12:46:05', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (176, 1, '2025-08-11 12:46:05', 'SpO2', 'หลุดการเชื่อมต่อ', 28, 2, 1, 2, 'SpO2', '', 3, '2025-08-11 12:46:05', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (177, 4, '2025-08-11 12:46:05', 'SpO2', 'หลุดการเชื่อมต่อ', 27, 11, 1, 2, 'SpO2', '', 3, '2025-08-11 12:46:05', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (178, 4, '2025-08-11 12:46:05', 'BedSensor', 'หลุดการเชื่อมต่อ', 26, 12, 1, 1, 'BedSensor', '', 3, '2025-08-11 12:46:05', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (179, 4, '2025-08-11 12:53:45', 'BedSensor', 'หลุดการเชื่อมต่อ', 49, 12, 1, 1, 'BedSensor', '', 3, '2025-08-11 12:53:45', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (180, 2, '2025-08-11 12:53:50', 'BedSensor', 'หลุดการเชื่อมต่อ', 38, 6, 1, 1, 'BedSensor', '', 3, '2025-08-11 12:53:50', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (181, 2, '2025-08-11 12:53:52', 'HeartRate', 'หลุดการเชื่อมต่อ', 40, 4, 1, 3, 'HeartRate', '', 3, '2025-08-11 12:53:52', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (182, 4, '2025-08-11 12:53:54', 'SpO2', 'หลุดการเชื่อมต่อ', 48, 11, 1, 2, 'SpO2', '', 3, '2025-08-11 12:53:54', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (183, 1, '2025-08-11 12:53:54', 'SpO2', 'หลุดการเชื่อมต่อ', 47, 2, 1, 2, 'SpO2', '', 3, '2025-08-11 12:53:54', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (184, 3, '2025-08-11 12:53:54', 'SpO2', 'หลุดการเชื่อมต่อ', 46, 8, 1, 2, 'SpO2', '', 3, '2025-08-11 12:53:54', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (185, 2, '2025-08-11 12:53:54', 'SpO2', 'หลุดการเชื่อมต่อ', 45, 5, 1, 2, 'SpO2', '', 3, '2025-08-11 12:53:54', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (186, 3, '2025-08-11 12:53:54', 'HeartRate', 'หลุดการเชื่อมต่อ', 44, 7, 1, 3, 'HeartRate', '', 3, '2025-08-11 12:53:54', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (187, 1, '2025-08-11 12:53:54', 'HeartRate', 'หลุดการเชื่อมต่อ', 43, 1, 1, 3, 'HeartRate', '', 3, '2025-08-11 12:53:54', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (188, 4, '2025-08-11 12:53:54', 'HeartRate', 'หลุดการเชื่อมต่อ', 42, 10, 1, 3, 'HeartRate', '', 3, '2025-08-11 12:53:54', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (189, 1, '2025-08-11 12:53:54', 'BedSensor', 'หลุดการเชื่อมต่อ', 41, 3, 1, 1, 'BedSensor', '', 3, '2025-08-11 12:53:54', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (190, 3, '2025-08-11 12:53:54', 'BedSensor', 'หลุดการเชื่อมต่อ', 39, 9, 1, 1, 'BedSensor', '', 3, '2025-08-11 12:53:54', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (191, 3, '2025-08-11 12:53:59', 'BedSensor', 'หลุดการเชื่อมต่อ', 61, 9, 1, 1, 'BedSensor', '', 3, '2025-08-11 12:53:59', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (192, 3, '2025-08-11 12:58:27', 'BedSensor', 'หลุดการเชื่อมต่อ', 62, 9, 1, 1, 'BedSensor', '', 3, '2025-08-11 12:58:27', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (193, 3, '2025-08-11 12:58:33', 'BedSensor', 'หลุดการเชื่อมต่อ', 63, 9, 1, 1, 'BedSensor', '', 3, '2025-08-11 12:58:33', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (194, 1, '2025-08-11 12:58:33', 'BedSensor', 'หลุดการเชื่อมต่อ', 60, 3, 1, 1, 'BedSensor', '', 3, '2025-08-11 12:58:33', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (195, 4, '2025-08-11 12:58:33', 'HeartRate', 'หลุดการเชื่อมต่อ', 59, 10, 1, 3, 'HeartRate', '', 3, '2025-08-11 12:58:33', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (196, 1, '2025-08-11 12:58:33', 'HeartRate', 'หลุดการเชื่อมต่อ', 58, 1, 1, 3, 'HeartRate', '', 3, '2025-08-11 12:58:33', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (197, 3, '2025-08-11 12:58:33', 'HeartRate', 'หลุดการเชื่อมต่อ', 57, 7, 1, 3, 'HeartRate', '', 3, '2025-08-11 12:58:33', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (198, 2, '2025-08-11 12:58:33', 'SpO2', 'หลุดการเชื่อมต่อ', 56, 5, 1, 2, 'SpO2', '', 3, '2025-08-11 12:58:33', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (199, 3, '2025-08-11 12:58:33', 'SpO2', 'หลุดการเชื่อมต่อ', 55, 8, 1, 2, 'SpO2', '', 3, '2025-08-11 12:58:33', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (200, 1, '2025-08-11 12:58:33', 'SpO2', 'หลุดการเชื่อมต่อ', 54, 2, 1, 2, 'SpO2', '', 3, '2025-08-11 12:58:33', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (201, 4, '2025-08-11 12:58:33', 'SpO2', 'หลุดการเชื่อมต่อ', 53, 11, 1, 2, 'SpO2', '', 3, '2025-08-11 12:58:33', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (202, 2, '2025-08-11 12:58:33', 'HeartRate', 'หลุดการเชื่อมต่อ', 52, 4, 1, 3, 'HeartRate', '', 3, '2025-08-11 12:58:33', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (203, 2, '2025-08-11 12:58:34', 'BedSensor', 'หลุดการเชื่อมต่อ', 51, 6, 1, 1, 'BedSensor', '', 3, '2025-08-11 12:58:34', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (204, 4, '2025-08-11 12:58:34', 'BedSensor', 'หลุดการเชื่อมต่อ', 50, 12, 1, 1, 'BedSensor', '', 3, '2025-08-11 12:58:34', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (205, 4, '2025-08-11 12:58:48', 'BedSensor', 'หลุดการเชื่อมต่อ', 75, 12, 1, 1, 'BedSensor', '', 3, '2025-08-11 12:58:48', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (206, 2, '2025-08-11 12:58:48', 'BedSensor', 'หลุดการเชื่อมต่อ', 74, 6, 1, 1, 'BedSensor', '', 3, '2025-08-11 12:58:48', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (207, 2, '2025-08-11 12:58:48', 'HeartRate', 'หลุดการเชื่อมต่อ', 73, 4, 1, 3, 'HeartRate', '', 3, '2025-08-11 12:58:48', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (208, 4, '2025-08-11 12:58:48', 'SpO2', 'หลุดการเชื่อมต่อ', 72, 11, 1, 2, 'SpO2', '', 3, '2025-08-11 12:58:48', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (209, 1, '2025-08-11 12:58:48', 'SpO2', 'หลุดการเชื่อมต่อ', 71, 2, 1, 2, 'SpO2', '', 3, '2025-08-11 12:58:48', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (210, 3, '2025-08-11 12:58:48', 'SpO2', 'หลุดการเชื่อมต่อ', 70, 8, 1, 2, 'SpO2', '', 3, '2025-08-11 12:58:48', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (211, 2, '2025-08-11 12:58:48', 'SpO2', 'หลุดการเชื่อมต่อ', 69, 5, 1, 2, 'SpO2', '', 3, '2025-08-11 12:58:48', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (212, 3, '2025-08-11 12:58:48', 'HeartRate', 'หลุดการเชื่อมต่อ', 68, 7, 1, 3, 'HeartRate', '', 3, '2025-08-11 12:58:48', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (213, 1, '2025-08-11 12:58:48', 'HeartRate', 'หลุดการเชื่อมต่อ', 67, 1, 1, 3, 'HeartRate', '', 3, '2025-08-11 12:58:48', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (214, 4, '2025-08-11 12:58:48', 'HeartRate', 'หลุดการเชื่อมต่อ', 66, 10, 1, 3, 'HeartRate', '', 3, '2025-08-11 12:58:48', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (215, 1, '2025-08-11 12:58:48', 'BedSensor', 'หลุดการเชื่อมต่อ', 65, 3, 1, 1, 'BedSensor', '', 3, '2025-08-11 12:58:48', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (216, 3, '2025-08-11 12:58:48', 'BedSensor', 'หลุดการเชื่อมต่อ', 64, 9, 1, 1, 'BedSensor', '', 3, '2025-08-11 12:58:48', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (217, 3, '2025-08-11 13:20:31', 'BedSensor', 'หลุดการเชื่อมต่อ', 87, 9, 1, 1, 'BedSensor', '', 3, '2025-08-11 13:20:31', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (218, 3, '2025-08-11 20:26:17', 'HeartRate', 'หลุดการเชื่อมต่อ', 12, 7, 1, 3, 'HeartRate', '', 4, '2025-08-11 20:26:17', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (219, 2, '2025-08-11 19:56:35', 'SpO2', 'หลุดการเชื่อมต่อ', 12, 5, 1, 2, 'SpO2', '', 3, '2025-08-11 19:56:35', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (220, 2, '2025-08-11 19:58:57', 'HeartRate', 'หลุดการเชื่อมต่อ', 13, 5, 1, 2, 'HeartRate', '', 4, '2025-08-11 19:58:57', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (221, 3, '2025-08-11 19:58:57', 'BedSensor', 'หลุดการเชื่อมต่อ', 11, 9, 1, 1, 'BedSensor', '', 4, '2025-08-11 19:58:57', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (222, 3, '2025-08-11 19:58:57', 'SpO2', 'หลุดการเชื่อมต่อ', 10, 8, 1, 2, 'SpO2', '', 4, '2025-08-11 19:58:57', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (223, 1, '2025-08-11 19:58:58', 'HeartRate', 'หลุดการเชื่อมต่อ', 9, 1, 1, 3, 'HeartRate', '', 4, '2025-08-11 19:58:58', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (224, 4, '2025-08-11 19:58:58', 'HeartRate', 'หลุดการเชื่อมต่อ', 8, 10, 1, 3, 'HeartRate', '', 4, '2025-08-11 19:58:58', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (225, 2, '2025-08-11 19:58:58', 'HeartRate', 'หลุดการเชื่อมต่อ', 7, 4, 1, 3, 'HeartRate', '', 4, '2025-08-11 19:58:58', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (226, 3, '2025-08-11 19:58:58', 'HeartRate', 'หลุดการเชื่อมต่อ', 6, 7, 1, 3, 'HeartRate', '', 4, '2025-08-11 19:58:58', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (227, 1, '2025-08-11 19:58:58', 'SpO2', 'หลุดการเชื่อมต่อ', 5, 2, 1, 2, 'SpO2', '', 4, '2025-08-11 19:58:58', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (228, 4, '2025-08-11 19:58:58', 'SpO2', 'หลุดการเชื่อมต่อ', 4, 11, 1, 2, 'SpO2', '', 4, '2025-08-11 19:58:58', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (229, 2, '2025-08-11 19:58:58', 'BedSensor', 'หลุดการเชื่อมต่อ', 3, 6, 1, 1, 'BedSensor', '', 4, '2025-08-11 19:58:58', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (230, 4, '2025-08-11 19:58:58', 'BedSensor', 'หลุดการเชื่อมต่อ', 2, 12, 1, 1, 'BedSensor', '', 4, '2025-08-11 19:58:58', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (231, 1, '2025-08-11 19:58:58', 'BedSensor', 'หลุดการเชื่อมต่อ', 1, 3, 1, 1, 'BedSensor', '', 4, '2025-08-11 19:58:58', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (232, 1, '2025-08-11 19:59:00', 'BedSensor', 'หลุดการเชื่อมต่อ', 25, 3, 1, 1, 'BedSensor', '', 4, '2025-08-11 19:59:00', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (233, 4, '2025-08-11 19:59:00', 'BedSensor', 'หลุดการเชื่อมต่อ', 24, 12, 1, 1, 'BedSensor', '', 4, '2025-08-11 19:59:00', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (234, 2, '2025-08-11 19:59:00', 'BedSensor', 'หลุดการเชื่อมต่อ', 23, 6, 1, 1, 'BedSensor', '', 4, '2025-08-11 19:59:00', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (235, 4, '2025-08-11 19:59:00', 'HeartRate', 'หลุดการเชื่อมต่อ', 22, 11, 1, 2, 'HeartRate', '', 4, '2025-08-11 19:59:00', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (236, 1, '2025-08-11 19:59:00', 'HeartRate', 'หลุดการเชื่อมต่อ', 21, 2, 1, 2, 'HeartRate', '', 4, '2025-08-11 19:59:00', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (237, 3, '2025-08-11 19:59:00', 'Spo2', 'หลุดการเชื่อมต่อ', 20, 7, 1, 3, 'Spo2', '', 4, '2025-08-11 19:59:00', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (238, 2, '2025-08-11 19:59:00', 'Spo2', 'หลุดการเชื่อมต่อ', 19, 4, 1, 3, 'Spo2', '', 4, '2025-08-11 19:59:00', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (239, 4, '2025-08-11 19:59:00', 'Spo2', 'หลุดการเชื่อมต่อ', 18, 10, 1, 3, 'Spo2', '', 4, '2025-08-11 19:59:00', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (240, 1, '2025-08-11 19:59:00', 'Spo2', 'หลุดการเชื่อมต่อ', 17, 1, 1, 3, 'Spo2', '', 4, '2025-08-11 19:59:00', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (241, 3, '2025-08-11 19:59:00', 'HeartRate', 'หลุดการเชื่อมต่อ', 16, 8, 1, 2, 'HeartRate', '', 4, '2025-08-11 19:59:00', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (242, 3, '2025-08-11 19:59:00', 'BedSensor', 'หลุดการเชื่อมต่อ', 15, 9, 1, 1, 'BedSensor', '', 4, '2025-08-11 19:59:00', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (243, 2, '2025-08-11 19:59:00', 'HeartRate', 'หลุดการเชื่อมต่อ', 14, 5, 1, 2, 'HeartRate', '', 4, '2025-08-11 19:59:00', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (244, 3, '2025-08-13 22:32:58', 'BedSensor', 'หลุดการเชื่อมต่อ', 12, 9, 1, 1, 'BedSensor', '', 3, '2025-08-13 22:32:58', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (245, 3, '2025-08-13 22:32:59', 'SpO2', 'หลุดการเชื่อมต่อ', 11, 8, 1, 2, 'SpO2', '', 3, '2025-08-13 22:32:59', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (246, 4, '2025-08-13 22:32:59', 'HeartRate', 'หลุดการเชื่อมต่อ', 10, 10, 1, 3, 'HeartRate', '', 3, '2025-08-13 22:32:59', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (247, 1, '2025-08-13 22:32:59', 'HeartRate', 'หลุดการเชื่อมต่อ', 9, 1, 1, 3, 'HeartRate', '', 3, '2025-08-13 22:32:59', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (248, 2, '2025-08-13 22:32:59', 'BedSensor', 'หลุดการเชื่อมต่อ', 8, 6, 1, 1, 'BedSensor', '', 3, '2025-08-13 22:32:59', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (249, 1, '2025-08-13 22:32:59', 'SpO2', 'หลุดการเชื่อมต่อ', 7, 2, 1, 2, 'SpO2', '', 3, '2025-08-13 22:32:59', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (250, 3, '2025-08-13 22:33:00', 'BedSensor', 'หลุดการเชื่อมต่อ', 13, 9, 1, 1, 'BedSensor', '', 3, '2025-08-13 22:33:00', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (251, 2, '2025-08-14 12:15:22', 'HeartRate', 'หลุดการเชื่อมต่อ', 12, 4, 1, 3, 'HeartRate', '', 3, '2025-08-14 12:15:22', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (252, 2, '2025-08-14 12:15:28', 'Spo2', 'หลุดการเชื่อมต่อ', 13, 4, 1, 3, 'Spo2', '', 3, '2025-08-14 12:15:28', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (253, 3, '2025-08-14 12:15:29', 'BedSensor', 'หลุดการเชื่อมต่อ', 11, 9, 1, 1, 'BedSensor', '', 3, '2025-08-14 12:15:29', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (254, 1, '2025-08-14 12:15:29', 'BedSensor', 'หลุดการเชื่อมต่อ', 10, 3, 1, 1, 'BedSensor', '', 3, '2025-08-14 12:15:29', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (255, 2, '2025-08-14 12:15:29', 'Spo2', 'หลุดการเชื่อมต่อ', 14, 4, 1, 3, 'Spo2', '', 3, '2025-08-14 12:15:29', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (256, 4, '2025-08-15 06:06:39', 'HeartRate', 'หลุดการเชื่อมต่อ', 6, 10, 1, 3, 'HeartRate', '', 3, '2025-08-15 06:06:39', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (257, 4, '2025-08-15 06:52:18', 'Spo2', 'หลุดการเชื่อมต่อ', 19, 10, 1, 3, 'Spo2', '', 3, '2025-08-15 06:52:18', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (258, 6, '2025-09-01 11:47:52', 'SpO2', 'หลุดการเชื่อมต่อ', 18, 17, 1, 2, 'SpO2', '', 3, '2025-09-01 11:47:52', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (259, 6, '2025-09-01 11:47:53', 'SpO2', 'หลุดการเชื่อมต่อ', 18, 17, 1, 2, 'SpO2', '', 3, '2025-09-01 11:47:53', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (260, 7, '2025-09-01 11:47:54', 'HeartRate', 'หลุดการเชื่อมต่อ', 17, 21, 1, 3, 'HeartRate', '', 3, '2025-09-01 11:47:54', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (261, 7, '2025-09-01 11:47:54', 'HeartRate', 'หลุดการเชื่อมต่อ', 17, 21, 1, 3, 'HeartRate', '', 3, '2025-09-01 11:47:54', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (262, 7, '2025-09-01 11:47:55', 'SpO2', 'หลุดการเชื่อมต่อ', 16, 20, 1, 2, 'SpO2', '', 3, '2025-09-01 11:47:55', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (263, 7, '2025-09-01 11:47:55', 'SpO2', 'หลุดการเชื่อมต่อ', 16, 20, 1, 2, 'SpO2', '', 3, '2025-09-01 11:47:55', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (264, 7, '2025-09-01 11:47:56', 'BedSensor', 'หลุดการเชื่อมต่อ', 15, 19, 1, 1, 'BedSensor', '', 3, '2025-09-01 11:47:56', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (265, 7, '2025-09-01 11:47:56', 'BedSensor', 'หลุดการเชื่อมต่อ', 15, 19, 1, 1, 'BedSensor', '', 3, '2025-09-01 11:47:56', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (266, 6, '2025-09-01 11:47:58', 'HeartRate', 'หลุดการเชื่อมต่อ', 14, 18, 1, 3, 'HeartRate', '', 3, '2025-09-01 11:47:58', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (267, 6, '2025-09-01 11:47:58', 'HeartRate', 'หลุดการเชื่อมต่อ', 14, 18, 1, 3, 'HeartRate', '', 3, '2025-09-01 11:47:58', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (268, 6, '2025-09-01 11:47:59', 'BedSensor', 'หลุดการเชื่อมต่อ', 13, 16, 1, 1, 'BedSensor', '', 3, '2025-09-01 11:47:59', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (269, 6, '2025-09-01 11:47:59', 'BedSensor', 'หลุดการเชื่อมต่อ', 13, 16, 1, 1, 'BedSensor', '', 3, '2025-09-01 11:47:59', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (270, 4, '2025-09-01 11:48:00', 'HeartRate', 'หลุดการเชื่อมต่อ', 12, 10, 1, 3, 'HeartRate', '', 3, '2025-09-01 11:48:00', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (271, 4, '2025-09-01 11:48:00', 'HeartRate', 'หลุดการเชื่อมต่อ', 12, 10, 1, 3, 'HeartRate', '', 3, '2025-09-01 11:48:00', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (272, 3, '2025-09-01 11:48:01', 'BedSensor', 'หลุดการเชื่อมต่อ', 11, 9, 1, 1, 'BedSensor', '', 3, '2025-09-01 11:48:01', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (273, 3, '2025-09-01 11:48:02', 'BedSensor', 'หลุดการเชื่อมต่อ', 11, 9, 1, 1, 'BedSensor', '', 3, '2025-09-01 11:48:02', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (274, 3, '2025-09-01 11:48:02', 'HeartRate', 'หลุดการเชื่อมต่อ', 10, 7, 1, 3, 'HeartRate', '', 3, '2025-09-01 11:48:02', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (275, 3, '2025-09-01 11:48:03', 'HeartRate', 'หลุดการเชื่อมต่อ', 10, 7, 1, 3, 'HeartRate', '', 3, '2025-09-01 11:48:03', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (276, 3, '2025-09-01 11:48:03', 'SpO2', 'หลุดการเชื่อมต่อ', 9, 8, 1, 2, 'SpO2', '', 3, '2025-09-01 11:48:03', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (277, 2, '2025-09-01 11:48:04', 'HeartRate', 'หลุดการเชื่อมต่อ', 8, 4, 1, 3, 'HeartRate', '', 3, '2025-09-01 11:48:04', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (278, 2, '2025-09-01 11:48:05', 'HeartRate', 'หลุดการเชื่อมต่อ', 8, 4, 1, 3, 'HeartRate', '', 3, '2025-09-01 11:48:05', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (279, 2, '2025-09-01 11:48:06', 'BedSensor', 'หลุดการเชื่อมต่อ', 7, 6, 1, 1, 'BedSensor', '', 3, '2025-09-01 11:48:06', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (280, 2, '2025-09-01 11:48:06', 'BedSensor', 'หลุดการเชื่อมต่อ', 7, 6, 1, 1, 'BedSensor', '', 3, '2025-09-01 11:48:06', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (281, 2, '2025-09-01 11:48:07', 'SpO2', 'หลุดการเชื่อมต่อ', 6, 5, 1, 2, 'SpO2', '', 3, '2025-09-01 11:48:07', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (283, 7, '2025-09-01 06:43:27', 'BedSensor', 'หลุดการเชื่อมต่อ', 18, 19, 1, 1, 'BedSensor', '', 3, '2025-09-01 06:43:27', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (284, 7, '2025-09-01 06:43:27', 'HeartRate', 'หลุดการเชื่อมต่อ', 17, 21, 1, 3, 'HeartRate', '', 3, '2025-09-01 06:43:27', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (285, 4, '2025-09-01 06:43:27', 'SpO2', 'หลุดการเชื่อมต่อ', 16, 11, 1, 2, 'SpO2', '', 3, '2025-09-01 06:43:27', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (286, 1, '2025-09-01 06:43:27', 'HeartRate', 'หลุดการเชื่อมต่อ', 15, 1, 1, 3, 'HeartRate', '', 3, '2025-09-01 06:43:27', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (287, 7, '2025-09-01 06:43:27', 'SpO2', 'หลุดการเชื่อมต่อ', 14, 20, 1, 2, 'SpO2', '', 3, '2025-09-01 06:43:27', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (288, 6, '2025-09-01 06:43:27', 'HeartRate', 'หลุดการเชื่อมต่อ', 13, 18, 1, 3, 'HeartRate', '', 3, '2025-09-01 06:43:27', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (289, 6, '2025-09-01 06:43:27', 'SpO2', 'หลุดการเชื่อมต่อ', 12, 17, 1, 2, 'SpO2', '', 3, '2025-09-01 06:43:27', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (290, 6, '2025-09-01 06:43:27', 'BedSensor', 'หลุดการเชื่อมต่อ', 11, 16, 1, 1, 'BedSensor', '', 3, '2025-09-01 06:43:27', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (291, 4, '2025-09-01 06:43:27', 'HeartRate', 'หลุดการเชื่อมต่อ', 10, 10, 1, 3, 'HeartRate', '', 3, '2025-09-01 06:43:27', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (292, 3, '2025-09-01 06:43:27', 'SpO2', 'หลุดการเชื่อมต่อ', 9, 8, 1, 2, 'SpO2', '', 3, '2025-09-01 06:43:27', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (293, 3, '2025-09-01 06:43:27', 'BedSensor', 'หลุดการเชื่อมต่อ', 8, 9, 1, 1, 'BedSensor', '', 3, '2025-09-01 06:43:27', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (294, 3, '2025-09-01 06:43:27', 'HeartRate', 'หลุดการเชื่อมต่อ', 7, 7, 1, 3, 'HeartRate', '', 3, '2025-09-01 06:43:27', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (295, 4, '2025-09-01 06:43:27', 'BedSensor', 'หลุดการเชื่อมต่อ', 6, 12, 1, 1, 'BedSensor', '', 3, '2025-09-01 06:43:27', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (296, 2, '2025-09-01 06:43:27', 'SpO2', 'หลุดการเชื่อมต่อ', 5, 5, 1, 2, 'SpO2', '', 3, '2025-09-01 06:43:27', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (297, 2, '2025-09-01 06:43:27', 'HeartRate', 'หลุดการเชื่อมต่อ', 4, 4, 1, 3, 'HeartRate', '', 3, '2025-09-01 06:43:27', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (298, 1, '2025-09-01 06:43:27', 'SpO2', 'หลุดการเชื่อมต่อ', 3, 2, 1, 2, 'SpO2', '', 3, '2025-09-01 06:43:27', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (299, 2, '2025-09-01 06:43:27', 'BedSensor', 'หลุดการเชื่อมต่อ', 2, 6, 1, 1, 'BedSensor', '', 3, '2025-09-01 06:43:27', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (300, 2, '2025-09-01 07:11:03', 'BedSensor', 'หลุดการเชื่อมต่อ', 35, 6, 1, 1, 'BedSensor', '', 3, '2025-09-01 07:11:03', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (301, 7, '2025-09-07 20:10:16', 'HeartRate', 'หลุดการเชื่อมต่อ', 18, 21, 1, 3, 'HeartRate', '', 3, '2025-09-07 20:10:16', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (302, 7, '2025-09-07 20:10:20', 'Spo2', 'หลุดการเชื่อมต่อ', 19, 21, 1, 3, 'Spo2', '', 3, '2025-09-07 20:10:20', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (303, 13, '2025-09-17 05:18:46', 'SpO2', 'หลุดการเชื่อมต่อ', 30, 56, 1, 2, 'SpO2', '', 3, '2025-09-17 05:18:46', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (304, 13, '2025-09-17 06:12:47', 'HeartRate', 'หลุดการเชื่อมต่อ', 31, 56, 1, 2, 'HeartRate', '', 4, '2025-09-17 06:12:47', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (305, 15, '2025-09-17 17:33:09', 'HeartRate', 'หลุดการเชื่อมต่อ', 36, 66, 1, 3, 'HeartRate', '', 4, '2025-09-17 17:33:09', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (306, 15, '2025-09-17 17:33:14', 'Spo2', 'หลุดการเชื่อมต่อ', 37, 66, 1, 3, 'Spo2', '', 4, '2025-09-17 17:33:14', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (307, 15, '2025-09-17 17:33:14', 'BedSensor', 'หลุดการเชื่อมต่อ', 35, 64, 1, 1, 'BedSensor', '', 4, '2025-09-17 17:33:14', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (308, 15, '2025-09-17 17:33:14', 'SpO2', 'หลุดการเชื่อมต่อ', 34, 65, 1, 2, 'SpO2', '', 4, '2025-09-17 17:33:14', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (309, 14, '2025-09-17 17:33:14', 'HeartRate', 'หลุดการเชื่อมต่อ', 33, 63, 1, 3, 'HeartRate', '', 4, '2025-09-17 17:33:14', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (310, 14, '2025-09-17 17:33:14', 'SpO2', 'หลุดการเชื่อมต่อ', 32, 62, 1, 2, 'SpO2', '', 4, '2025-09-17 17:33:14', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (311, 14, '2025-09-17 17:33:14', 'BedSensor', 'หลุดการเชื่อมต่อ', 31, 61, 1, 1, 'BedSensor', '', 4, '2025-09-17 17:33:14', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (312, 13, '2025-09-17 17:33:14', 'HeartRate', 'หลุดการเชื่อมต่อ', 30, 57, 1, 3, 'HeartRate', '', 4, '2025-09-17 17:33:14', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (313, 12, '2025-09-17 17:33:14', 'BedSensor', 'หลุดการเชื่อมต่อ', 29, 34, 1, 1, 'BedSensor', '', 4, '2025-09-17 17:33:14', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (314, 10, '2025-09-17 17:33:14', 'HeartRate', 'หลุดการเชื่อมต่อ', 28, 30, 1, 3, 'HeartRate', '', 4, '2025-09-17 17:33:14', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (315, 13, '2025-09-17 17:33:14', 'BedSensor', 'หลุดการเชื่อมต่อ', 27, 55, 1, 1, 'BedSensor', '', 4, '2025-09-17 17:33:14', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (316, 13, '2025-09-17 17:33:14', 'SpO2', 'หลุดการเชื่อมต่อ', 26, 56, 1, 2, 'SpO2', '', 4, '2025-09-17 17:33:14', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (317, 10, '2025-09-17 17:33:14', 'SpO2', 'หลุดการเชื่อมต่อ', 25, 29, 1, 2, 'SpO2', '', 4, '2025-09-17 17:33:14', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (318, 12, '2025-09-17 17:33:14', 'HeartRate', 'หลุดการเชื่อมต่อ', 24, 36, 1, 3, 'HeartRate', '', 4, '2025-09-17 17:33:14', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (319, 12, '2025-09-17 17:33:14', 'SpO2', 'หลุดการเชื่อมต่อ', 23, 35, 1, 2, 'SpO2', '', 4, '2025-09-17 17:33:14', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (320, 7, '2025-09-17 17:33:14', 'BedSensor', 'หลุดการเชื่อมต่อ', 22, 19, 1, 1, 'BedSensor', '', 4, '2025-09-17 17:33:14', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (321, 9, '2025-09-17 17:33:14', 'SpO2', 'หลุดการเชื่อมต่อ', 21, 26, 1, 2, 'SpO2', '', 4, '2025-09-17 17:33:14', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (322, 7, '2025-09-17 17:33:14', 'SpO2', 'หลุดการเชื่อมต่อ', 20, 20, 1, 2, 'SpO2', '', 4, '2025-09-17 17:33:14', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (323, 9, '2025-09-17 17:33:14', 'BedSensor', 'หลุดการเชื่อมต่อ', 19, 25, 1, 1, 'BedSensor', '', 4, '2025-09-17 17:33:14', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (324, 7, '2025-09-17 17:33:14', 'HeartRate', 'หลุดการเชื่อมต่อ', 18, 21, 1, 3, 'HeartRate', '', 4, '2025-09-17 17:33:14', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (325, 10, '2025-09-17 17:33:14', 'BedSensor', 'หลุดการเชื่อมต่อ', 17, 28, 1, 1, 'BedSensor', '', 4, '2025-09-17 17:33:14', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (326, 9, '2025-09-17 17:33:14', 'HeartRate', 'หลุดการเชื่อมต่อ', 16, 27, 1, 3, 'HeartRate', '', 4, '2025-09-17 17:33:14', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (327, 6, '2025-09-17 17:33:14', 'BedSensor', 'หลุดการเชื่อมต่อ', 15, 16, 1, 1, 'BedSensor', '', 4, '2025-09-17 17:33:14', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (328, 3, '2025-09-17 17:33:14', 'BedSensor', 'หลุดการเชื่อมต่อ', 14, 9, 1, 1, 'BedSensor', '', 4, '2025-09-17 17:33:14', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (329, 3, '2025-09-17 17:33:14', 'HeartRate', 'หลุดการเชื่อมต่อ', 13, 7, 1, 3, 'HeartRate', '', 4, '2025-09-17 17:33:14', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (330, 6, '2025-09-17 17:33:14', 'HeartRate', 'หลุดการเชื่อมต่อ', 12, 18, 1, 3, 'HeartRate', '', 4, '2025-09-17 17:33:14', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (331, 6, '2025-09-17 17:33:14', 'SpO2', 'หลุดการเชื่อมต่อ', 11, 17, 1, 2, 'SpO2', '', 4, '2025-09-17 17:33:14', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (332, 3, '2025-09-17 17:33:14', 'SpO2', 'หลุดการเชื่อมต่อ', 10, 8, 1, 2, 'SpO2', '', 4, '2025-09-17 17:33:14', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (333, 2, '2025-09-17 17:33:14', 'SpO2', 'หลุดการเชื่อมต่อ', 9, 5, 1, 2, 'SpO2', '', 4, '2025-09-17 17:33:14', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (334, 4, '2025-09-17 17:33:14', 'HeartRate', 'หลุดการเชื่อมต่อ', 8, 10, 1, 3, 'HeartRate', '', 4, '2025-09-17 17:33:14', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (335, 2, '2025-09-17 17:33:14', 'HeartRate', 'หลุดการเชื่อมต่อ', 7, 4, 1, 3, 'HeartRate', '', 4, '2025-09-17 17:33:14', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (336, 2, '2025-09-17 17:33:14', 'BedSensor', 'หลุดการเชื่อมต่อ', 6, 6, 1, 1, 'BedSensor', '', 4, '2025-09-17 17:33:14', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (337, 1, '2025-09-17 17:33:14', 'SpO2', 'หลุดการเชื่อมต่อ', 5, 2, 1, 2, 'SpO2', '', 4, '2025-09-17 17:33:14', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (338, 1, '2025-09-17 17:33:14', 'HeartRate', 'หลุดการเชื่อมต่อ', 4, 1, 1, 3, 'HeartRate', '', 4, '2025-09-17 17:33:14', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (339, 4, '2025-09-17 17:33:14', 'SpO2', 'หลุดการเชื่อมต่อ', 3, 11, 1, 2, 'SpO2', '', 4, '2025-09-17 17:33:14', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (340, 4, '2025-09-17 17:33:14', 'BedSensor', 'หลุดการเชื่อมต่อ', 2, 12, 1, 1, 'BedSensor', '', 4, '2025-09-17 17:33:14', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (341, 17, '2025-09-17 17:39:48', 'HeartRate', 'หลุดการเชื่อมต่อ', 78, 72, 1, 3, 'HeartRate', '', 4, '2025-09-17 17:39:48', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (342, 17, '2025-09-17 17:48:48', 'SpO2', 'หลุดการเชื่อมต่อ', 77, 71, 1, 2, 'SpO2', '', 4, '2025-09-17 17:48:48', 'หลุดการเชื่อมต่อ', '', 0);
INSERT INTO `history_notification` VALUES (343, 20, '2025-09-18 07:29:15', 'HeartRate', 'หลุดการเชื่อมต่อ', 89, 81, 1, 3, 'HeartRate', '', 3, '2025-09-18 07:29:15', 'หลุดการเชื่อมต่อ', '', 0);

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
) ENGINE = InnoDB AUTO_INCREMENT = 61 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of history_patient
-- ----------------------------
INSERT INTO `history_patient` VALUES (1, 1, 1, '2024-09-06 00:00:00', '2025-09-06 00:00:00', 'f', '1', 1, 1, '2025-09-06 00:39:15', '2025-09-06 00:39:16');
INSERT INTO `history_patient` VALUES (3, 9, NULL, '2025-09-08 18:28:44', '2025-09-09 20:46:36', '', '1', 2, 5, '2025-09-08 18:28:44', '2025-09-09 20:46:37');
INSERT INTO `history_patient` VALUES (4, 10, NULL, '2025-09-12 11:59:08', '2025-09-12 12:43:29', '', '1', 3, 3, '2025-09-12 18:59:08', '2025-09-12 19:43:29');
INSERT INTO `history_patient` VALUES (6, 12, NULL, '2025-09-15 19:56:32', '2025-09-16 00:31:13', '', '1', 5, 2, '2025-09-15 19:56:32', '2025-09-16 00:31:13');
INSERT INTO `history_patient` VALUES (7, 12, NULL, '2025-09-16 20:14:32', '2025-09-16 20:14:33', '', '1', 5, 2, '2025-09-16 20:14:33', '2025-09-16 20:14:33');
INSERT INTO `history_patient` VALUES (8, 12, NULL, '2025-09-16 20:20:33', '2025-09-16 20:20:33', '', '1', 5, 2, '2025-09-16 20:20:34', '2025-09-16 20:20:34');
INSERT INTO `history_patient` VALUES (9, 12, NULL, '2025-09-16 20:23:05', '2025-09-16 20:33:53', '', '1', 5, 2, '2025-09-16 20:23:06', '2025-09-16 20:34:04');
INSERT INTO `history_patient` VALUES (10, 10, NULL, '2025-09-16 20:34:30', '2025-09-16 20:40:01', '', '1', 3, 5, '2025-09-16 20:34:31', '2025-09-16 20:40:04');
INSERT INTO `history_patient` VALUES (11, 10, NULL, '2025-09-16 20:41:03', '2025-09-16 20:43:34', '', '1', 3, 5, '2025-09-16 20:41:04', '2025-09-16 20:43:35');
INSERT INTO `history_patient` VALUES (15, 10, NULL, '2025-09-16 20:49:41', '2025-09-16 20:55:08', '', '0', 3, 5, '2025-09-16 20:49:42', '2025-09-16 20:55:10');
INSERT INTO `history_patient` VALUES (18, 10, NULL, '2025-09-16 20:59:33', '2025-09-16 21:03:26', '', '0', 3, 5, '2025-09-16 20:59:34', '2025-09-16 21:03:28');
INSERT INTO `history_patient` VALUES (27, 10, NULL, '2025-09-16 21:22:22', NULL, '', '0', 3, 5, '2025-09-16 21:22:23', '2025-09-16 21:22:23');
INSERT INTO `history_patient` VALUES (28, 10, NULL, '2025-09-16 21:23:34', '2025-09-16 21:27:53', '', '1', 3, 5, '2025-09-16 21:23:35', '2025-09-16 21:27:54');
INSERT INTO `history_patient` VALUES (29, 12, NULL, '2025-09-16 21:28:26', '2025-09-16 21:28:34', '', '1', 5, 5, '2025-09-16 21:28:27', '2025-09-16 21:28:35');
INSERT INTO `history_patient` VALUES (30, 9, NULL, '2025-09-16 21:29:29', '2025-09-16 21:29:36', '', '1', 2, 2, '2025-09-16 21:29:30', '2025-09-16 21:29:37');
INSERT INTO `history_patient` VALUES (31, 9, NULL, '2025-09-16 21:30:04', '2025-09-16 21:30:31', '', '1', 2, 2, '2025-09-16 21:30:06', '2025-09-16 21:30:32');
INSERT INTO `history_patient` VALUES (32, 9, NULL, '2025-09-16 21:30:39', '2025-09-16 21:39:37', '', '1', 2, 2, '2025-09-16 21:30:40', '2025-09-16 21:39:38');
INSERT INTO `history_patient` VALUES (35, 9, NULL, '2025-09-16 22:02:55', '2025-09-16 23:55:02', '', '1', 2, 5, '2025-09-16 22:02:56', '2025-09-17 06:55:02');
INSERT INTO `history_patient` VALUES (36, 9, NULL, '2025-09-16 22:03:14', '2025-09-16 22:04:04', '', '1', 2, 2, '2025-09-16 22:03:15', '2025-09-16 22:04:05');
INSERT INTO `history_patient` VALUES (37, 10, NULL, '2025-09-16 22:04:27', '2025-09-16 22:05:34', '', '1', 3, 2, '2025-09-16 22:04:28', '2025-09-16 22:05:35');
INSERT INTO `history_patient` VALUES (38, 10, NULL, '2025-09-16 22:05:58', '2025-09-16 22:06:51', '', '1', 3, 2, '2025-09-16 22:05:59', '2025-09-16 22:06:52');
INSERT INTO `history_patient` VALUES (39, 10, NULL, '2025-09-16 22:09:15', '2025-09-16 22:09:33', '', '1', 3, 2, '2025-09-16 22:09:16', '2025-09-16 22:09:34');
INSERT INTO `history_patient` VALUES (40, 10, NULL, '2025-09-16 22:09:44', '2025-09-16 22:16:13', '', '1', 2, 2, '2025-09-16 22:09:45', '2025-09-16 22:16:14');
INSERT INTO `history_patient` VALUES (41, 10, NULL, '2025-09-16 22:16:20', '2025-09-16 22:17:42', '', '1', 2, 2, '2025-09-16 22:16:21', '2025-09-16 22:17:43');
INSERT INTO `history_patient` VALUES (42, 10, NULL, '2025-09-16 22:18:33', '2025-09-16 22:18:51', '', '1', 2, 2, '2025-09-16 22:18:34', '2025-09-16 22:18:52');
INSERT INTO `history_patient` VALUES (43, 13, NULL, '2025-09-16 22:19:47', '2025-09-16 22:20:04', '', '1', 2, 2, '2025-09-16 22:19:48', '2025-09-16 22:20:05');
INSERT INTO `history_patient` VALUES (44, 7, NULL, '2025-09-16 22:36:52', '2025-09-16 22:37:33', '', '1', 2, 2, '2025-09-16 22:36:53', '2025-09-16 22:37:34');
INSERT INTO `history_patient` VALUES (45, 7, NULL, '2025-09-16 22:38:00', NULL, '', '0', 2, 2, '2025-09-16 22:38:01', '2025-09-16 22:38:01');
INSERT INTO `history_patient` VALUES (46, 9, NULL, '2025-09-16 22:42:10', '2025-09-16 23:37:59', '', '1', 2, 2, '2025-09-16 22:42:11', '2025-09-16 23:38:00');
INSERT INTO `history_patient` VALUES (47, 9, NULL, '2025-09-16 16:56:23', NULL, '', '0', 2, 2, '2025-09-16 23:56:23', '2025-09-16 23:56:23');
INSERT INTO `history_patient` VALUES (48, 13, NULL, '2025-09-16 17:05:00', '2025-09-16 23:58:02', '', '1', 2, 5, '2025-09-17 00:05:00', '2025-09-17 06:58:02');
INSERT INTO `history_patient` VALUES (49, 13, NULL, '2025-09-16 23:58:19', '2025-09-16 23:58:28', '', '1', 2, 5, '2025-09-17 06:58:19', '2025-09-17 06:58:27');
INSERT INTO `history_patient` VALUES (50, 1, NULL, '2025-09-17 02:01:29', '2025-09-17 02:01:43', '', '1', 1, 2, '2025-09-17 09:01:26', '2025-09-17 09:01:40');
INSERT INTO `history_patient` VALUES (51, 1, NULL, '2025-09-17 02:01:57', NULL, '', '0', 1, 2, '2025-09-17 09:01:54', '2025-09-17 09:01:54');
INSERT INTO `history_patient` VALUES (52, 14, NULL, '2025-09-17 16:57:11', NULL, '', '0', 3, 3, '2025-09-17 23:57:10', '2025-09-17 23:57:10');
INSERT INTO `history_patient` VALUES (55, 4, NULL, '2025-09-18 00:18:08', NULL, '', '0', 1, 2, '2025-09-18 00:18:08', '2025-09-18 00:18:08');
INSERT INTO `history_patient` VALUES (57, 17, NULL, '2025-09-18 00:38:31', NULL, '', '0', 3, 3, '2025-09-18 00:38:31', '2025-09-18 00:38:31');
INSERT INTO `history_patient` VALUES (58, 18, NULL, '2025-09-17 18:03:48', '2025-09-17 18:04:21', '', '1', 3, 3, '2025-09-18 01:03:47', '2025-09-18 01:04:21');
INSERT INTO `history_patient` VALUES (59, 19, NULL, '2025-09-17 18:04:56', NULL, '', '0', 3, 3, '2025-09-18 01:04:55', '2025-09-18 01:04:55');

-- ----------------------------
-- Table structure for history_status_sensors
-- ----------------------------
DROP TABLE IF EXISTS `history_status_sensors`;
CREATE TABLE `history_status_sensors`  (
  `hss_id` int NOT NULL AUTO_INCREMENT,
  `sensors_id` int NOT NULL,
  `status_id` int NOT NULL,
  `device_id` int NOT NULL,
  `active` int NOT NULL,
  `ts` datetime NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT NULL,
  `updated_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`hss_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of history_status_sensors
-- ----------------------------

-- ----------------------------
-- Table structure for master_sensors
-- ----------------------------
DROP TABLE IF EXISTS `master_sensors`;
CREATE TABLE `master_sensors`  (
  `sensors_id` int NOT NULL,
  `sensors_code` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `sensors_code_bottom` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `sensors_type` int NOT NULL,
  `room` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `floor` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `building` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `site_id` int NULL DEFAULT NULL,
  `remark` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL,
  `status` varchar(1) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `create_user_id` int NOT NULL,
  `update_user_id` int NOT NULL,
  `camera_url` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `guid` int NOT NULL COMMENT 'global unique',
  `hash` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `device_id` int NOT NULL,
  `gdevices_id` int NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT NULL,
  `updated_at` datetime NULL DEFAULT NULL,
  INDEX `fk_master_sensors_device`(`device_id` ASC) USING BTREE,
  CONSTRAINT `fk_master_sensors_device` FOREIGN KEY (`device_id`) REFERENCES `sensor` (`sensor_id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of master_sensors
-- ----------------------------

-- ----------------------------
-- Table structure for master_status
-- ----------------------------
DROP TABLE IF EXISTS `master_status`;
CREATE TABLE `master_status`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `create_userlogin` int NOT NULL,
  `update_userlogin` int NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `name_img` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `status_group` int NOT NULL,
  `active` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `created_at` datetime NULL DEFAULT NULL,
  `updated_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 10 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of master_status
-- ----------------------------
INSERT INTO `master_status` VALUES (1, 2, 2, 'ไม่อยู่เตียง', '/uploads/temp/1752681599525-692293375.png', 1, '1', '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `master_status` VALUES (2, 2, 2, 'นั่ง', '/uploads/temp/1752681624395-514532468.png', 1, '1', '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `master_status` VALUES (3, 2, 2, 'นอนกลาง', '/uploads/temp/1752681650017-747858108.png', 1, '1', '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `master_status` VALUES (4, 2, 2, 'นอนซ้าย', '/uploads/temp/1752681684867-123588100.png', 1, '1', '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `master_status` VALUES (5, 2, 2, 'นอนขวา', '/uploads/temp/1752681693999-344162969.png', 1, '1', '2025-07-18 02:12:08', '2025-07-18 02:12:08');
INSERT INTO `master_status` VALUES (6, 4, 4, 'test', '', 2, '1', '2025-08-13 09:38:38', '2025-08-13 09:38:38');
INSERT INTO `master_status` VALUES (7, 4, 4, 'test', '', 2, '1', '2025-08-13 09:39:03', '2025-08-13 09:39:03');
INSERT INTO `master_status` VALUES (8, 4, 4, 'การเต้นของหัวใจต่ำ', '/uploads/sensor/1757664410035-303193357.webp', 2, '1', '2025-09-12 08:06:50', '2025-09-12 08:06:50');
INSERT INTO `master_status` VALUES (9, 4, 4, 'ฟหก', '/uploads/sensor/1757929104124-605325806.jpg', 1, '0', '2025-09-15 09:38:24', '2025-09-15 09:38:24');

-- ----------------------------
-- Table structure for migrations
-- ----------------------------
DROP TABLE IF EXISTS `migrations`;
CREATE TABLE `migrations`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `timestamp` bigint NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of migrations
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
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 82 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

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
INSERT INTO `notification_setting` VALUES (37, 7, 1, 1, '{\"alert_positions\": [3, 4, 5]}', '2025-09-16 15:00:38');
INSERT INTO `notification_setting` VALUES (38, 7, 2, 1, '{\"threshold_low\": 60, \"threshold_high\": 100}', '2025-09-16 15:00:38');
INSERT INTO `notification_setting` VALUES (39, 7, 3, 1, '{\"threshold_low\": 90}', '2025-09-16 15:00:38');
INSERT INTO `notification_setting` VALUES (40, 9, 1, 1, '{\"alert_positions\": [3, 4, 5]}', '2025-09-16 15:02:51');
INSERT INTO `notification_setting` VALUES (41, 9, 2, 1, '{\"threshold_low\": 60, \"threshold_high\": 100}', '2025-09-16 15:02:51');
INSERT INTO `notification_setting` VALUES (42, 9, 3, 1, '{\"threshold_low\": 90}', '2025-09-16 15:02:51');
INSERT INTO `notification_setting` VALUES (43, 9, 1, 1, '{\"alert_positions\": [3, 4, 5]}', '2025-09-16 15:02:56');
INSERT INTO `notification_setting` VALUES (44, 9, 2, 1, '{\"threshold_low\": 60, \"threshold_high\": 100}', '2025-09-16 15:02:56');
INSERT INTO `notification_setting` VALUES (45, 9, 3, 1, '{\"threshold_low\": 90}', '2025-09-16 15:02:56');
INSERT INTO `notification_setting` VALUES (46, 9, 1, 1, '{\"alert_positions\": [3, 4, 5]}', '2025-09-16 15:03:15');
INSERT INTO `notification_setting` VALUES (47, 9, 2, 1, '{\"threshold_low\": 60, \"threshold_high\": 100}', '2025-09-16 15:03:15');
INSERT INTO `notification_setting` VALUES (48, 9, 3, 1, '{\"threshold_low\": 90}', '2025-09-16 15:03:15');
INSERT INTO `notification_setting` VALUES (49, 10, 1, 1, '{\"alert_positions\": [3, 4, 5]}', '2025-09-16 15:09:45');
INSERT INTO `notification_setting` VALUES (50, 10, 2, 1, '{\"threshold_low\": 60, \"threshold_high\": 100}', '2025-09-16 15:09:45');
INSERT INTO `notification_setting` VALUES (51, 10, 3, 1, '{\"threshold_low\": 90}', '2025-09-16 15:09:45');
INSERT INTO `notification_setting` VALUES (52, 10, 1, 1, '{\"alert_positions\": [3, 4, 5]}', '2025-09-16 15:16:21');
INSERT INTO `notification_setting` VALUES (53, 10, 2, 1, '{\"threshold_low\": 60, \"threshold_high\": 100}', '2025-09-16 15:16:21');
INSERT INTO `notification_setting` VALUES (54, 10, 3, 1, '{\"threshold_low\": 90}', '2025-09-16 15:16:21');
INSERT INTO `notification_setting` VALUES (55, 13, 1, 1, '{\"alert_positions\": [3, 4, 5]}', '2025-09-16 15:19:48');
INSERT INTO `notification_setting` VALUES (56, 13, 2, 1, '{\"threshold_low\": 60, \"threshold_high\": 100}', '2025-09-16 15:19:48');
INSERT INTO `notification_setting` VALUES (57, 13, 3, 1, '{\"threshold_low\": 90}', '2025-09-16 15:19:48');
INSERT INTO `notification_setting` VALUES (58, 7, 1, 1, '{\"alert_positions\": [3, 4, 5]}', '2025-09-16 15:36:53');
INSERT INTO `notification_setting` VALUES (59, 7, 2, 1, '{\"threshold_low\": 60, \"threshold_high\": 100}', '2025-09-16 15:36:53');
INSERT INTO `notification_setting` VALUES (60, 7, 3, 1, '{\"threshold_low\": 90}', '2025-09-16 15:36:53');
INSERT INTO `notification_setting` VALUES (61, 14, 1, 1, '{\"alert_positions\": [3, 4, 5]}', '2025-09-17 16:57:10');
INSERT INTO `notification_setting` VALUES (62, 14, 2, 1, '{\"threshold_low\": 60, \"threshold_high\": 100}', '2025-09-17 16:57:10');
INSERT INTO `notification_setting` VALUES (63, 14, 3, 1, '{\"threshold_low\": 90}', '2025-09-17 16:57:10');
INSERT INTO `notification_setting` VALUES (64, 15, 1, 1, '{\"alert_positions\": [3, 4, 5]}', '2025-09-17 16:58:18');
INSERT INTO `notification_setting` VALUES (65, 15, 2, 1, '{\"threshold_low\": 60, \"threshold_high\": 100}', '2025-09-17 16:58:18');
INSERT INTO `notification_setting` VALUES (66, 15, 3, 1, '{\"threshold_low\": 90}', '2025-09-17 16:58:18');
INSERT INTO `notification_setting` VALUES (67, 16, 1, 1, '{\"alert_positions\": [3, 4, 5]}', '2025-09-17 17:33:30');
INSERT INTO `notification_setting` VALUES (68, 16, 2, 1, '{\"threshold_low\": 60, \"threshold_high\": 100}', '2025-09-17 17:33:30');
INSERT INTO `notification_setting` VALUES (69, 16, 3, 1, '{\"threshold_low\": 90}', '2025-09-17 17:33:30');
INSERT INTO `notification_setting` VALUES (70, 17, 1, 1, '{\"alert_positions\": [3, 4, 5]}', '2025-09-17 17:38:30');
INSERT INTO `notification_setting` VALUES (71, 17, 2, 1, '{\"threshold_low\": 60, \"threshold_high\": 100}', '2025-09-17 17:38:31');
INSERT INTO `notification_setting` VALUES (72, 17, 3, 1, '{\"threshold_low\": 90}', '2025-09-17 17:38:31');
INSERT INTO `notification_setting` VALUES (73, 18, 1, 1, '{\"alert_positions\": [3, 4, 5]}', '2025-09-17 18:03:47');
INSERT INTO `notification_setting` VALUES (74, 18, 2, 1, '{\"threshold_low\": 60, \"threshold_high\": 100}', '2025-09-17 18:03:47');
INSERT INTO `notification_setting` VALUES (75, 18, 3, 1, '{\"threshold_low\": 90}', '2025-09-17 18:03:47');
INSERT INTO `notification_setting` VALUES (76, 19, 1, 1, '{\"alert_positions\": [3, 4, 5]}', '2025-09-17 18:04:55');
INSERT INTO `notification_setting` VALUES (77, 19, 2, 1, '{\"threshold_low\": 60, \"threshold_high\": 100}', '2025-09-17 18:04:55');
INSERT INTO `notification_setting` VALUES (78, 19, 3, 1, '{\"threshold_low\": 90}', '2025-09-17 18:04:55');

-- ----------------------------
-- Table structure for notifications
-- ----------------------------
DROP TABLE IF EXISTS `notifications`;
CREATE TABLE `notifications`  (
  `notification_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NULL DEFAULT NULL,
  `noti_id` int NULL DEFAULT NULL COMMENT 'Notification ID',
  `sensor_id` int NULL DEFAULT NULL,
  `active` tinyint NULL DEFAULT NULL COMMENT '0=inactive,1=active',
  `status` tinyint NULL DEFAULT NULL COMMENT '0 = ok, 1=inprocess, 2=accept',
  `created_at` datetime NULL DEFAULT NULL,
  `updated_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`notification_id`) USING BTREE,
  INDEX `fk_notifications_user`(`user_id` ASC) USING BTREE,
  INDEX `fk_notifications_sensor`(`sensor_id` ASC) USING BTREE,
  CONSTRAINT `fk_notifications_sensor` FOREIGN KEY (`sensor_id`) REFERENCES `sensor` (`sensor_id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `fk_notifications_user` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of notifications
-- ----------------------------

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
) ENGINE = InnoDB AUTO_INCREMENT = 21 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of patient
-- ----------------------------
INSERT INTO `patient` VALUES (1, 'สมใจ ใจชายดี', 'แพ้ถั่ว ท้องเสีย อาหารเป็นพิษ ค่า oxygen ต่ำ', '1', 1, 3, 'M', '0900998989', '/uploads/patient/1758041982463-209548852.png', 102, 1, 1, 1, '2023-02-15 00:00:00', 1, '2025-07-16 22:35:27', '2025-07-18 02:12:08', '2025-09-18 14:46:18', '6666666666664');
INSERT INTO `patient` VALUES (2, 'หวานตา ดวงใจ', 'ป่วยไข้สูงมาหลายๆวัน', '1', 1, 1, 'M', '232323232', '', 101, 2, 2, 2, '2005-09-15 19:57:17', 1, '2025-07-16 23:10:48', '2025-07-18 02:12:08', '2025-09-15 19:58:40', '3333333333333');
INSERT INTO `patient` VALUES (3, 'มาดีมีใจ', '', '1', 1, 1, 'M', '', '', 101, 3, 2, 3, '1995-09-15 19:57:15', 1, '2025-07-19 06:10:31', '2025-07-19 06:10:48', '2025-09-15 19:58:26', '2222222222222');
INSERT INTO `patient` VALUES (4, 'บอส', 'ไข้เลือดออก เป็นมา 1 อาทิตย์ เบื่ออาหาร', '1', 1, 2, 'M', '1222222222s', '/uploads/patient/1758044771979-971650730.jpg', 102, 1, 1, 1, '2005-09-05 19:29:41', 2, '2025-07-17 07:00:00', '2025-07-19 06:11:00', '2025-09-18 00:18:08', '1119992224444');
INSERT INTO `patient` VALUES (6, 'นอน โรงบาล', NULL, '0', 3, 3, 'F', '', '', 102, 2, 2, 2, '2005-08-14 07:00:00', 1, '2025-08-15 07:00:00', '2025-08-15 04:08:40', '2025-09-17 08:53:21', '5555555555555');
INSERT INTO `patient` VALUES (7, 'หยอด น้ำเกลือ', NULL, '1', 2, 2, 'F', '07070', '', 101, 3, 1, 3, '2016-05-02 07:00:00', 3, '2025-08-15 07:00:00', '2025-08-15 04:37:13', '2025-09-16 22:38:01', '7070707070701');
INSERT INTO `patient` VALUES (9, 'Dominic Toretto', NULL, '0', 2, 5, 'M', '122', '/uploads/patient/1758039600666-317251971.jfif', 102, 1, 1, 4, '2025-09-08 07:00:00', 1, '2025-09-08 07:00:00', '2025-09-08 18:28:44', '2025-09-18 00:13:20', '4444444444444');
INSERT INTO `patient` VALUES (10, 'asdawee', 'asdasd', '0', 2, 2, 'M', 'asdasd', '/uploads/patient/1757680189765-966262617.jpg', 102, 2, 1, 1, '2025-09-12 00:00:00', 2, '2025-09-25 00:00:00', '2025-09-12 18:59:08', '2025-09-18 00:13:22', '2468013579021');
INSERT INTO `patient` VALUES (12, 'we', 'ewwe', '0', 5, 5, 'F', '22', '', NULL, 1, 1, 2, '2025-09-15 07:00:00', NULL, '2025-09-15 07:00:00', '2025-09-15 19:56:31', '2025-09-18 00:11:48', '1111111111111');
INSERT INTO `patient` VALUES (13, 'r3yty', NULL, '0', 2, 5, 'F', '3', '', NULL, 2, 1, 3, '2012-06-06 07:00:00', NULL, '2025-09-16 07:00:00', '2025-09-16 22:19:48', '2025-09-18 00:13:29', '1212123232123');
INSERT INTO `patient` VALUES (14, 'dfsdf', '333r', '1', 3, 3, 'F', '3333', '/uploads/patient/1758128230637-263562301.png', NULL, 1, 1, 2, '2025-09-12 00:00:00', NULL, '2025-09-27 00:00:00', '2025-09-17 23:57:10', '2025-09-18 00:11:53', '2323333333333');
INSERT INTO `patient` VALUES (17, 'ww', NULL, '1', 3, 3, 'F', 'dww', '', NULL, 1, 1, NULL, '2025-09-18 07:00:00', NULL, '2025-09-18 07:00:00', '2025-09-18 00:38:30', '2025-09-18 00:38:30', '1123123123123');
INSERT INTO `patient` VALUES (18, 'dddd', 'asdasd', '0', 3, 3, 'M', '1234567890', '/uploads/patient/1758132228063-499657721.png', NULL, 1, 1, NULL, '2025-09-02 00:00:00', NULL, '2025-09-17 00:00:00', '2025-09-18 01:03:47', '2025-09-18 01:04:21', '1111111111111');
INSERT INTO `patient` VALUES (19, 'sadasd', 'ty', '1', 3, 3, 'F', '657567', '/uploads/patient/1758132295907-547708518.png', NULL, 2, 1, NULL, '2025-09-12 00:00:00', NULL, '2025-09-03 00:00:00', '2025-09-18 01:04:55', '2025-09-18 01:04:55', '5465464566666');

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
  `sites_id` int NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT NULL,
  `updated_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`profile_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 17 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of profile
-- ----------------------------
INSERT INTO `profile` VALUES (1, 'Superadmin ', 'Superadmin', '69@gmail.com', '@#@#sdsw', '/uploads/patient/1758039600666-317251971.jfif', 1, '2025-07-18 02:12:08', '2025-09-17 07:00:15');
INSERT INTO `profile` VALUES (2, 'Admin', '1', 'Super', 'Super', '/uploads/profile/1758080867766-496597192.jpg', 1, '2025-08-09 18:00:14', '2025-09-17 10:47:47');
INSERT INTO `profile` VALUES (3, 'Joy1', 'Jaidee', 'Joy@gmail.com', 'Joy1234', 'https://backendbedproject-production.up.railway.app/uploads/profile/1758080851774-906855782.jpg', 1, '2025-08-09 18:04:57', '2025-09-18 00:05:10');
INSERT INTO `profile` VALUES (4, 'somsee', 'meehong', 'chompooh191@gmail.com', 'chomchom', '/uploads/profile/1754853265236-297272896.jpg', 2, '2025-08-11 02:14:23', '2025-09-17 06:59:39');
INSERT INTO `profile` VALUES (5, 'recp', 'thong', 'test1@gmail.com', 'oop1', 'http://localhost:3000/uploads/profile/1754853732242-584815967.jpg', 1, '2025-08-11 02:22:10', '2025-09-18 01:30:46');
INSERT INTO `profile` VALUES (6, 'Jaideea', 'nurse', 'test1@gmail.com', 'oop1', 'https://backendbedproject-production.up.railway.app/uploads/profile/1755238268875-397437069.jpg', 2, '2025-08-11 02:23:45', '2025-09-18 08:06:23');
INSERT INTO `profile` VALUES (7, 'Recep1', 'Tion', 'test', 'oop13', '/uploads/profile/1758041935426-851901653.jpg', 1, '2025-08-11 02:24:44', '2025-09-16 23:58:55');
INSERT INTO `profile` VALUES (8, 'สมศรี', 'มีของ', 'test', 'oop1', 'https://backendbedproject-production.up.railway.app/uploads/profile/1754854340752-994436740.jpg', 2, '2025-08-11 02:32:18', '2025-09-17 10:48:37');
INSERT INTO `profile` VALUES (9, 'ying', 'yang', 'ying@gmail.com', 'yingyang', '', 1, '2025-08-31 21:03:53', '2025-08-31 21:03:53');
INSERT INTO `profile` VALUES (10, 'หฟก', 'หฟก', 'ฟหกฟหก', 'ฟหก', '', 11, '2025-09-15 19:41:41', '2025-09-15 19:41:41');
INSERT INTO `profile` VALUES (11, 'asd', 'asd', 'asd', 'asd', '', 10, '2025-09-15 19:42:49', '2025-09-15 19:42:49');
INSERT INTO `profile` VALUES (12, 'jokk', 'lll', 'sdasd', 'asdasd', '', 2, '2025-09-18 01:25:11', '2025-09-18 01:25:11');
INSERT INTO `profile` VALUES (13, 'boat', 'jaidee', '223', '2222', '', 3, '2025-09-18 01:27:37', '2025-09-18 01:27:37');
INSERT INTO `profile` VALUES (14, '123', 'ewe', 'asd', 'ee', '', 2, '2025-09-18 01:28:57', '2025-09-18 01:28:57');
INSERT INTO `profile` VALUES (15, 'qwfwqf', 'qwfqwf', 'qfqfq', 'qfqfq', '', 2, '2025-09-18 08:05:20', '2025-09-18 08:05:20');
INSERT INTO `profile` VALUES (16, 'q', 'q', 'q', 'q', '', 3, '2025-09-18 08:07:33', '2025-09-18 08:07:33');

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
  `sensorType_Id` int NOT NULL,
  `mac` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `description` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `hash` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  `patient_id` int NULL DEFAULT NULL,
  PRIMARY KEY (`sensor_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 25 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of sensor
-- ----------------------------
INSERT INTO `sensor` VALUES (1, 1, 'C4:4F:33:0C:AB:99', 'Bed1', 'asdsadas', NULL, '2025-07-18 02:12:08', '2025-09-17 00:30:51', 1);
INSERT INTO `sensor` VALUES (2, 2, 'B4:4F:33:0C:AB:99', 'Heart Rate Huwei', 'wdsss', NULL, '2025-07-18 02:12:08', '2025-09-17 05:53:11', 1);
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
INSERT INTO `sensor` VALUES (24, 1, 'test', 'test', 'test', NULL, '2025-09-18 09:18:13', '2025-09-18 09:18:13', NULL);

-- ----------------------------
-- Table structure for sensor_profile
-- ----------------------------
DROP TABLE IF EXISTS `sensor_profile`;
CREATE TABLE `sensor_profile`  (
  `sensor_profile_id` int NOT NULL AUTO_INCREMENT,
  `sensorType_Id` int NOT NULL,
  `config` json NOT NULL,
  `sensorId` int NULL DEFAULT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `updated_at` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
  PRIMARY KEY (`sensor_profile_id`) USING BTREE,
  UNIQUE INDEX `REL_2cf8fb9d4c5adff7d1f55af234`(`sensorId` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 22 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sensor_profile
-- ----------------------------
INSERT INTO `sensor_profile` VALUES (1, 1, '{\"poses\": [{\"name\": \"ไม่อยู่เตียง\", \"delay\": 1, \"active\": true, \"repeat\": 1, \"name_img\": \"noimg.png\", \"sensitivity\": 19}, {\"name\": \"นั่ง\", \"delay\": 1, \"active\": true, \"repeat\": 1, \"name_img\": \"noimg.png\", \"sensitivity\": 4}, {\"name\": \"นอนซ้าย\", \"delay\": 1, \"active\": true, \"repeat\": 1, \"name_img\": \"noimg.png\", \"sensitivity\": 2}, {\"name\": \"นอนกลาง\", \"delay\": 1, \"active\": true, \"repeat\": 1, \"name_img\": \"noimg.png\", \"sensitivity\": 2}, {\"name\": \"นอนขวา\", \"delay\": 1, \"active\": true, \"repeat\": 1, \"name_img\": \"noimg.png\", \"sensitivity\": 2}], \"globalSensitivity\": 5}', 1, '2025-07-18 02:12:08.000000', '2025-07-17 23:31:48.000000');
INSERT INTO `sensor_profile` VALUES (2, 2, '{\"poses\": [], \"globalSensitivity\": 0}', 2, '2025-07-18 02:12:08.000000', '2025-07-18 02:12:08.000000');
INSERT INTO `sensor_profile` VALUES (5, 1, '{\"poses\": [{\"name\": \"ไม่อยู่เตียง\", \"delay\": 1, \"active\": false, \"repeat\": 1, \"name_img\": \"noimg.png\", \"sensitivity\": 1}, {\"name\": \"นั่ง\", \"delay\": 1, \"active\": false, \"repeat\": 1, \"name_img\": \"noimg.png\", \"sensitivity\": 1}, {\"name\": \"นอนซ้าย\", \"delay\": 1, \"active\": false, \"repeat\": 1, \"name_img\": \"noimg.png\", \"sensitivity\": 1}, {\"name\": \"นอนกลาง\", \"delay\": 1, \"active\": false, \"repeat\": 1, \"name_img\": \"noimg.png\", \"sensitivity\": 1}, {\"name\": \"นอนขวา\", \"delay\": 1, \"active\": false, \"repeat\": 1, \"name_img\": \"noimg.png\", \"sensitivity\": 1}], \"globalSensitivity\": 5}', 5, '2025-07-19 05:28:52.000000', '2025-07-19 05:28:52.000000');
INSERT INTO `sensor_profile` VALUES (6, 1, '{\"poses\": [{\"name\": \"ไม่อยู่เตียง\", \"delay\": 1, \"active\": false, \"repeat\": 1, \"name_img\": \"noimg.png\", \"sensitivity\": 1}, {\"name\": \"นั่ง\", \"delay\": 1, \"active\": false, \"repeat\": 1, \"name_img\": \"noimg.png\", \"sensitivity\": 1}, {\"name\": \"นอนซ้าย\", \"delay\": 1, \"active\": false, \"repeat\": 1, \"name_img\": \"noimg.png\", \"sensitivity\": 1}, {\"name\": \"นอนกลาง\", \"delay\": 1, \"active\": false, \"repeat\": 1, \"name_img\": \"noimg.png\", \"sensitivity\": 1}, {\"name\": \"นอนขวา\", \"delay\": 1, \"active\": false, \"repeat\": 1, \"name_img\": \"noimg.png\", \"sensitivity\": 1}], \"globalSensitivity\": 5}', 6, '2025-07-19 05:29:55.000000', '2025-07-19 05:31:30.000000');
INSERT INTO `sensor_profile` VALUES (7, 1, '{\"poses\": [{\"name\": \"ไม่อยู่เตียง\", \"delay\": 1, \"active\": false, \"repeat\": 1, \"name_img\": \"noimg.png\", \"sensitivity\": 1}, {\"name\": \"นั่ง\", \"delay\": 1, \"active\": false, \"repeat\": 1, \"name_img\": \"noimg.png\", \"sensitivity\": 1}, {\"name\": \"นอนซ้าย\", \"delay\": 1, \"active\": false, \"repeat\": 1, \"name_img\": \"noimg.png\", \"sensitivity\": 1}, {\"name\": \"นอนกลาง\", \"delay\": 1, \"active\": false, \"repeat\": 1, \"name_img\": \"noimg.png\", \"sensitivity\": 1}, {\"name\": \"นอนขวา\", \"delay\": 1, \"active\": false, \"repeat\": 1, \"name_img\": \"noimg.png\", \"sensitivity\": 1}], \"globalSensitivity\": 5}', 7, '2025-07-19 05:30:15.000000', '2025-07-19 05:31:21.000000');
INSERT INTO `sensor_profile` VALUES (9, 1, '{\"poses\": [{\"name\": \"ไม่อยู่เตียง\", \"delay\": 1, \"active\": false, \"repeat\": 1, \"name_img\": \"noimg.png\", \"sensitivity\": 1}, {\"name\": \"นั่ง\", \"delay\": 1, \"active\": false, \"repeat\": 1, \"name_img\": \"noimg.png\", \"sensitivity\": 1}, {\"name\": \"นอนซ้าย\", \"delay\": 1, \"active\": false, \"repeat\": 1, \"name_img\": \"noimg.png\", \"sensitivity\": 1}, {\"name\": \"นอนกลาง\", \"delay\": 1, \"active\": false, \"repeat\": 1, \"name_img\": \"noimg.png\", \"sensitivity\": 1}, {\"name\": \"นอนขวา\", \"delay\": 1, \"active\": false, \"repeat\": 1, \"name_img\": \"noimg.png\", \"sensitivity\": 1}], \"globalSensitivity\": 5}', 9, '2025-07-19 07:29:56.000000', '2025-07-19 07:29:56.000000');
INSERT INTO `sensor_profile` VALUES (10, 3, '{\"poses\": [], \"globalSensitivity\": 0}', 10, '2025-07-20 02:53:39.000000', '2025-07-20 02:53:39.000000');
INSERT INTO `sensor_profile` VALUES (11, 1, '{\"poses\": [{\"name\": \"ไม่อยู่เตียง\", \"delay\": 1, \"active\": false, \"repeat\": 1, \"name_img\": \"noimg.png\", \"sensitivity\": 1}, {\"name\": \"นั่ง\", \"delay\": 1, \"active\": false, \"repeat\": 1, \"name_img\": \"noimg.png\", \"sensitivity\": 1}, {\"name\": \"นอนซ้าย\", \"delay\": 1, \"active\": false, \"repeat\": 1, \"name_img\": \"noimg.png\", \"sensitivity\": 1}, {\"name\": \"นอนกลาง\", \"delay\": 1, \"active\": false, \"repeat\": 1, \"name_img\": \"noimg.png\", \"sensitivity\": 1}, {\"name\": \"นอนขวา\", \"delay\": 1, \"active\": false, \"repeat\": 1, \"name_img\": \"noimg.png\", \"sensitivity\": 1}], \"globalSensitivity\": 5}', 11, '2025-07-24 06:48:28.000000', '2025-07-24 06:48:28.000000');
INSERT INTO `sensor_profile` VALUES (12, 1, '{\"poses\": [{\"name\": \"ไม่อยู่เตียง\", \"delay\": 1, \"active\": false, \"repeat\": 1, \"name_img\": \"noimg.png\", \"sensitivity\": 1}, {\"name\": \"นั่ง\", \"delay\": 1, \"active\": false, \"repeat\": 1, \"name_img\": \"noimg.png\", \"sensitivity\": 1}, {\"name\": \"นอนซ้าย\", \"delay\": 1, \"active\": false, \"repeat\": 1, \"name_img\": \"noimg.png\", \"sensitivity\": 1}, {\"name\": \"นอนกลาง\", \"delay\": 1, \"active\": false, \"repeat\": 1, \"name_img\": \"noimg.png\", \"sensitivity\": 1}, {\"name\": \"นอนขวา\", \"delay\": 1, \"active\": false, \"repeat\": 1, \"name_img\": \"noimg.png\", \"sensitivity\": 1}], \"globalSensitivity\": 5}', 15, '2025-07-24 06:48:58.000000', '2025-07-24 06:48:58.000000');
INSERT INTO `sensor_profile` VALUES (14, 1, '{\"poses\": [{\"name\": \"ไม่อยู่เตียง\", \"delay\": 1, \"active\": false, \"repeat\": 1, \"name_img\": \"noimg.png\", \"sensitivity\": 1}, {\"name\": \"นั่ง\", \"delay\": 1, \"active\": false, \"repeat\": 1, \"name_img\": \"noimg.png\", \"sensitivity\": 1}, {\"name\": \"นอนซ้าย\", \"delay\": 1, \"active\": false, \"repeat\": 1, \"name_img\": \"noimg.png\", \"sensitivity\": 1}, {\"name\": \"นอนกลาง\", \"delay\": 1, \"active\": false, \"repeat\": 1, \"name_img\": \"noimg.png\", \"sensitivity\": 1}, {\"name\": \"นอนขวา\", \"delay\": 1, \"active\": false, \"repeat\": 1, \"name_img\": \"noimg.png\", \"sensitivity\": 1}], \"globalSensitivity\": 5}', 17, '2025-07-24 06:49:15.000000', '2025-07-24 06:49:15.000000');
INSERT INTO `sensor_profile` VALUES (15, 1, '{\"poses\": [{\"name\": \"ไม่อยู่เตียง\", \"delay\": 1, \"active\": false, \"repeat\": 1, \"name_img\": \"noimg.png\", \"sensitivity\": 1}, {\"name\": \"นั่ง\", \"delay\": 1, \"active\": false, \"repeat\": 1, \"name_img\": \"noimg.png\", \"sensitivity\": 1}, {\"name\": \"นอนซ้าย\", \"delay\": 1, \"active\": false, \"repeat\": 1, \"name_img\": \"noimg.png\", \"sensitivity\": 1}, {\"name\": \"นอนกลาง\", \"delay\": 1, \"active\": false, \"repeat\": 1, \"name_img\": \"noimg.png\", \"sensitivity\": 1}, {\"name\": \"นอนขวา\", \"delay\": 1, \"active\": false, \"repeat\": 1, \"name_img\": \"noimg.png\", \"sensitivity\": 1}], \"globalSensitivity\": 5}', 18, '2025-07-24 06:49:24.000000', '2025-07-24 06:49:24.000000');
INSERT INTO `sensor_profile` VALUES (16, 1, '{\"poses\": [{\"name\": \"ไม่อยู่เตียง\", \"delay\": 1, \"active\": false, \"repeat\": 1, \"name_img\": \"noimg.png\", \"sensitivity\": 1}, {\"name\": \"นั่ง\", \"delay\": 1, \"active\": false, \"repeat\": 1, \"name_img\": \"noimg.png\", \"sensitivity\": 1}, {\"name\": \"นอนซ้าย\", \"delay\": 1, \"active\": true, \"repeat\": 1, \"name_img\": \"noimg.png\", \"sensitivity\": 1}, {\"name\": \"นอนกลาง\", \"delay\": 1, \"active\": false, \"repeat\": 1, \"name_img\": \"noimg.png\", \"sensitivity\": 1}, {\"name\": \"นอนขวา\", \"delay\": 1, \"active\": false, \"repeat\": 1, \"name_img\": \"noimg.png\", \"sensitivity\": 1}], \"globalSensitivity\": 5}', 19, '2025-07-24 06:49:32.000000', '2025-07-24 23:29:51.000000');
INSERT INTO `sensor_profile` VALUES (21, 1, '{\"poses\": [{\"name\": \"ไม่อยู่เตียง\", \"delay\": 1, \"active\": false, \"repeat\": 1, \"name_img\": \"noimg.png\", \"sensitivity\": 1}, {\"name\": \"นั่ง\", \"delay\": 1, \"active\": false, \"repeat\": 1, \"name_img\": \"noimg.png\", \"sensitivity\": 1}, {\"name\": \"นอนซ้าย\", \"delay\": 1, \"active\": false, \"repeat\": 1, \"name_img\": \"noimg.png\", \"sensitivity\": 1}, {\"name\": \"นอนกลาง\", \"delay\": 1, \"active\": false, \"repeat\": 1, \"name_img\": \"noimg.png\", \"sensitivity\": 1}, {\"name\": \"นอนขวา\", \"delay\": 1, \"active\": false, \"repeat\": 1, \"name_img\": \"noimg.png\", \"sensitivity\": 1}], \"globalSensitivity\": 5}', 24, '2025-09-18 09:18:12.923699', '2025-09-18 09:18:12.923699');

-- ----------------------------
-- Table structure for sensor_template
-- ----------------------------
DROP TABLE IF EXISTS `sensor_template`;
CREATE TABLE `sensor_template`  (
  `sensor_template_id` int NOT NULL AUTO_INCREMENT,
  `sensorType_Id` int NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `config` json NOT NULL,
  `created_at` datetime NULL DEFAULT NULL,
  `updated_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`sensor_template_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sensor_template
-- ----------------------------
INSERT INTO `sensor_template` VALUES (1, 1, 'Bed Style A', '{\"poses\": [{\"name\": \"ไม่อยู่เตียง\", \"delay\": 1, \"active\": false, \"repeat\": 1, \"name_img\": \"noimg.png\", \"sensitivity\": 1}, {\"name\": \"นั่ง\", \"delay\": 1, \"active\": false, \"repeat\": 1, \"name_img\": \"noimg.png\", \"sensitivity\": 1}, {\"name\": \"นอนซ้าย\", \"delay\": 1, \"active\": false, \"repeat\": 1, \"name_img\": \"noimg.png\", \"sensitivity\": 1}, {\"name\": \"นอนกลาง\", \"delay\": 1, \"active\": false, \"repeat\": 1, \"name_img\": \"noimg.png\", \"sensitivity\": 1}, {\"name\": \"นอนขวา\", \"delay\": 1, \"active\": false, \"repeat\": 1, \"name_img\": \"noimg.png\", \"sensitivity\": 1}], \"globalSensitivity\": 5}', '2025-07-18 02:12:08', '2025-07-18 02:12:08');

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
  PRIMARY KEY (`site_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 17 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of sites
-- ----------------------------
INSERT INTO `sites` VALUES (1, 1, 1, 'โรงพยาบาลศรีธัญญา', 13.846365, 100.516464, '-', 12, '2025-07-18 02:12:08', '2025-09-09 21:24:01', '/uploads/site/1756656280605-40868038.jpg');
INSERT INTO `sites` VALUES (2, 1, 1, 'โรงพยาบาลชลบุรี', 13.351719, 100.982590, '-', 12, '2025-07-18 02:12:08', '2025-09-12 15:54:26', '/uploads/site/1756657227993-145883246.jpg');
INSERT INTO `sites` VALUES (3, 1, 1, 'โรงพยาบาลสมเด็จพระบรมราชเทวี ณ ศรีราชา', 13.161575, 100.919182, '-', 12, '2025-07-18 02:12:08', '2025-09-18 01:34:43', '/uploads/site/1758134083700-767628219.jpg');
INSERT INTO `sites` VALUES (10, 1, 11, 'โรงพยาบาลมหาวิทยาลัยบูรพา', 13.284560, 100.920486, '169/382 ถนน ลงหาดบางแสน ตำบลแสนสุข อำเภอเมืองชลบุรี ชลบุรี 20131', NULL, '2025-08-31 23:37:29', '2025-09-16 23:02:04', '/uploads/site/1758038524500-303659903.jfif');
INSERT INTO `sites` VALUES (11, 2, 1, 'Test', 13.723425, 100.500267, 'wd', NULL, '2025-09-03 15:32:37', '2025-09-16 23:01:51', '/uploads/site/1758038511210-171945728.jpg');
INSERT INTO `sites` VALUES (16, 1, 11, 'sad', 13.735122, 100.522438, 'asd', NULL, '2025-09-16 22:55:21', '2025-09-16 23:58:16', '/uploads/site/1758041896102-764976452.png');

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
  `sites_id` int NOT NULL,
  `user_password` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `last_name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `user_name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `build_id` int NOT NULL,
  `status` int NOT NULL DEFAULT (0),
  `role_id` int NOT NULL,
  `floor_id` int UNSIGNED NOT NULL,
  `roles_code` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `updated_at` datetime NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT NULL,
  `department_id` int NULL DEFAULT NULL,
  PRIMARY KEY (`user_id`) USING BTREE,
  INDEX `department_id`(`department_id` ASC) USING BTREE,
  CONSTRAINT `department_id` FOREIGN KEY (`department_id`) REFERENCES `departments` (`department_id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 14 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of user
-- ----------------------------
INSERT INTO `user` VALUES (1, 6, 2, '$2b$10$wymCwwvtZ1zDAlY6.u0ny.duVUSM/C8GDhkbyA/B66aOmU.jXHNtm', 'Jaideea', 'nurse', 'nurse2', 1, 1, 1, 1, 'US', '2025-09-18 08:26:48', '2025-08-06 00:18:04', 1);
INSERT INTO `user` VALUES (2, 7, 1, '$2b$10$cKyOpy.i/sZK2KfBFi3ttON3u1P3rokvFs4Gq2/WThqOM9BPnkXLe', 'Recep1', 'Tion', 'recep', 1, 1, 4, 1, 'RC', '2025-09-18 08:26:46', '2025-08-06 00:18:05', 1);
INSERT INTO `user` VALUES (3, 3, 1, '$2b$10$twFEKU6FwHnA6BnHXl/5sesVyE0rYX.9EY.Dof8U8ENw8ub2kbGkC', 'Joy1', 'Jaidee', 'nurse', 1, 1, 1, 2, 'US', '2025-09-18 08:26:43', '2025-08-06 00:18:05', 2);
INSERT INTO `user` VALUES (4, 2, 1, '$2b$10$HfrS81mzQgdIEzkwCzwfcOQKmBUu.ugPxtNb9kknCeB3T8wlSNhIW', 'Admin', '1', 'admin', 1, 1, 2, 1, 'NA', '2025-09-17 10:47:46', '2025-08-06 00:18:06', 1);
INSERT INTO `user` VALUES (5, 1, 1, '$2b$10$QQexk11ZmZ1ePKuMUVdJeeqEUUfSDucE8q0mh5rS5qD8nd79iAJQy', 'Superadmin ', 'Superadmin', 'Superadmin', 1, 1, 3, 1, 'SA', '2025-09-18 08:26:54', '2025-08-09 16:25:47', 1);
INSERT INTO `user` VALUES (7, 4, 1, '$2b$10$8i/fsRbw5XOpNoraQMi2m.JUiSX24YvY7m0MTM1JWySjkkkFH2Zly', 'Super', 'Super', 'Super', 1, 1, 3, 2, 'SA', '2025-09-18 08:26:54', '2025-08-09 18:04:57', 2);
INSERT INTO `user` VALUES (10, 5, 1, '$2b$12$0Xgruhyufbrk/rI5j7ffr.n8rTa.jGBVTJE5JqAm/VLqgSmRLD0z6', 'recp', 'thong', 'recep', 1, 1, 4, 1, 'RC', '2025-09-18 08:05:42', '2025-08-13 21:36:12', 1);
INSERT INTO `user` VALUES (12, 8, 2, '$2b$10$l0duRuotRll57MH2TMi0Qev31EagWZOesu0EEJy6/kqnbHtNiTO8G', 'สมศรี', 'มีของ', 'ชมพู้', 4, 1, 1, 2, 'US', '2025-09-18 08:06:57', '2025-08-11 02:32:18', 2);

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
-- Triggers structure for table history_status_sensors
-- ----------------------------
DROP TRIGGER IF EXISTS `before_history_status_sensors_insert`;
delimiter ;;
CREATE TRIGGER `before_history_status_sensors_insert` BEFORE INSERT ON `history_status_sensors` FOR EACH ROW BEGIN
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
-- Triggers structure for table history_status_sensors
-- ----------------------------
DROP TRIGGER IF EXISTS `before_history_status_sensors_update`;
delimiter ;;
CREATE TRIGGER `before_history_status_sensors_update` BEFORE UPDATE ON `history_status_sensors` FOR EACH ROW BEGIN
        SET NEW.updated_at = CONVERT_TZ(UTC_TIMESTAMP(), '+00:00', '+07:00');
    END
;;
delimiter ;

-- ----------------------------
-- Triggers structure for table master_sensors
-- ----------------------------
DROP TRIGGER IF EXISTS `before_master_sensors_insert`;
delimiter ;;
CREATE TRIGGER `before_master_sensors_insert` BEFORE INSERT ON `master_sensors` FOR EACH ROW BEGIN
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
-- Triggers structure for table master_sensors
-- ----------------------------
DROP TRIGGER IF EXISTS `before_master_sensors_update`;
delimiter ;;
CREATE TRIGGER `before_master_sensors_update` BEFORE UPDATE ON `master_sensors` FOR EACH ROW BEGIN
        SET NEW.updated_at = CONVERT_TZ(UTC_TIMESTAMP(), '+00:00', '+07:00');
    END
;;
delimiter ;

-- ----------------------------
-- Triggers structure for table master_status
-- ----------------------------
DROP TRIGGER IF EXISTS `before_master_status_insert`;
delimiter ;;
CREATE TRIGGER `before_master_status_insert` BEFORE INSERT ON `master_status` FOR EACH ROW BEGIN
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
-- Triggers structure for table master_status
-- ----------------------------
DROP TRIGGER IF EXISTS `before_master_status_update`;
delimiter ;;
CREATE TRIGGER `before_master_status_update` BEFORE UPDATE ON `master_status` FOR EACH ROW BEGIN
        SET NEW.updated_at = CONVERT_TZ(UTC_TIMESTAMP(), '+00:00', '+07:00');
    END
;;
delimiter ;

-- ----------------------------
-- Triggers structure for table notifications
-- ----------------------------
DROP TRIGGER IF EXISTS `before_notifications_insert`;
delimiter ;;
CREATE TRIGGER `before_notifications_insert` BEFORE INSERT ON `notifications` FOR EACH ROW BEGIN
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
-- Triggers structure for table notifications
-- ----------------------------
DROP TRIGGER IF EXISTS `before_notifications_update`;
delimiter ;;
CREATE TRIGGER `before_notifications_update` BEFORE UPDATE ON `notifications` FOR EACH ROW BEGIN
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
-- Triggers structure for table sensor_profile
-- ----------------------------
DROP TRIGGER IF EXISTS `before_sensor_profile_insert`;
delimiter ;;
CREATE TRIGGER `before_sensor_profile_insert` BEFORE INSERT ON `sensor_profile` FOR EACH ROW BEGIN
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
-- Triggers structure for table sensor_profile
-- ----------------------------
DROP TRIGGER IF EXISTS `before_sensor_profile_update`;
delimiter ;;
CREATE TRIGGER `before_sensor_profile_update` BEFORE UPDATE ON `sensor_profile` FOR EACH ROW BEGIN
        SET NEW.updated_at = CONVERT_TZ(UTC_TIMESTAMP(), '+00:00', '+07:00');
    END
;;
delimiter ;

-- ----------------------------
-- Triggers structure for table sensor_template
-- ----------------------------
DROP TRIGGER IF EXISTS `before_sensor_template_insert`;
delimiter ;;
CREATE TRIGGER `before_sensor_template_insert` BEFORE INSERT ON `sensor_template` FOR EACH ROW BEGIN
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
-- Triggers structure for table sensor_template
-- ----------------------------
DROP TRIGGER IF EXISTS `before_sensor_template_update`;
delimiter ;;
CREATE TRIGGER `before_sensor_template_update` BEFORE UPDATE ON `sensor_template` FOR EACH ROW BEGIN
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
