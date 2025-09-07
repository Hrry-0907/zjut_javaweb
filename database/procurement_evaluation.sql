/*
 Navicat Premium Dump SQL

 Source Server         : root
 Source Server Type    : MySQL
 Source Server Version : 80031 (8.0.31)
 Source Host           : localhost:3306
 Source Schema         : procurement_evaluation

 Target Server Type    : MySQL
 Target Server Version : 80031 (8.0.31)
 File Encoding         : 65001

 Date: 13/06/2025 10:50:50
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for departments
-- ----------------------------
DROP TABLE IF EXISTS `departments`;
CREATE TABLE `departments`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `dept_code` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '部门编号',
  `dept_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '部门名称',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '部门描述',
  `leader_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '负责人姓名',
  `leader_phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '负责人电话',
  `status` tinyint NULL DEFAULT 1 COMMENT '状态：1-启用，0-禁用',
  `create_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `dept_code`(`dept_code` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '部门表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of departments
-- ----------------------------
INSERT INTO `departments` VALUES (1, 'DEPT001', '信息技术部', '负责政府信息化建设和维护', '张三', '13800138001', 1, '2025-06-12 22:04:06', '2025-06-12 22:04:06');
INSERT INTO `departments` VALUES (2, 'DEPT002', '财务部', '负责财务管理和预算控制', '李四', '13800138002', 1, '2025-06-12 22:04:06', '2025-06-12 22:04:06');
INSERT INTO `departments` VALUES (3, 'DEPT003', '采购部', '负责政府采购相关工作', '王五', '13800138003', 1, '2025-06-12 22:04:06', '2025-06-12 22:04:06');
INSERT INTO `departments` VALUES (4, 'DEPT004', '审计部', '负责内部审计和监督', '赵六', '13800138004', 1, '2025-06-12 22:04:06', '2025-06-12 22:04:06');

-- ----------------------------
-- Table structure for evaluation_records
-- ----------------------------
DROP TABLE IF EXISTS `evaluation_records`;
CREATE TABLE `evaluation_records`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '评价记录ID',
  `task_id` int NOT NULL COMMENT '评价任务ID',
  `evaluator_id` int NOT NULL COMMENT '评价员ID',
  `evaluator_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '评价员姓名',
  `goal_clarity` int NOT NULL COMMENT '项目目标明确性评分',
  `requirement_analysis` int NOT NULL COMMENT '项目需求分析充分性评分',
  `management_standard` int NOT NULL COMMENT '项目管理规范性评分',
  `schedule_control` int NOT NULL COMMENT '进度控制有效性评分',
  `overall_score` int NOT NULL COMMENT '总体评分',
  `goal_clarity_comment` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '项目目标明确性评价说明',
  `requirement_analysis_comment` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '项目需求分析充分性评价说明',
  `management_standard_comment` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '项目管理规范性评价说明',
  `schedule_control_comment` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '进度控制有效性评价说明',
  `overall_comment` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '总体评价意见',
  `total_score` decimal(5, 2) NOT NULL COMMENT '总分(0-100)',
  `evaluation_level` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '评价等级',
  `create_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_task_evaluator`(`task_id` ASC, `evaluator_id` ASC) USING BTREE,
  INDEX `idx_task_id`(`task_id` ASC) USING BTREE,
  INDEX `idx_evaluator_id`(`evaluator_id` ASC) USING BTREE,
  INDEX `idx_create_time`(`create_time` ASC) USING BTREE,
  CONSTRAINT `evaluation_records_ibfk_1` FOREIGN KEY (`task_id`) REFERENCES `evaluation_tasks` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `evaluation_records_ibfk_2` FOREIGN KEY (`evaluator_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '评价记录表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of evaluation_records
-- ----------------------------
INSERT INTO `evaluation_records` VALUES (2, 7, 4, '王评价员', 5, 3, 5, 3, 5, '', '', '', '', '1', 84.00, '良好', '2025-06-13 10:36:07', '2025-06-13 10:36:07');

-- ----------------------------
-- Table structure for evaluation_records_backup
-- ----------------------------
DROP TABLE IF EXISTS `evaluation_records_backup`;
CREATE TABLE `evaluation_records_backup`  (
  `id` int NOT NULL DEFAULT 0,
  `task_id` int NOT NULL COMMENT '任务ID',
  `evaluator_id` int NOT NULL COMMENT '评价人ID',
  `second_indicator_id` int NOT NULL COMMENT '二级指标ID',
  `score` decimal(5, 2) NOT NULL COMMENT '评分',
  `comment` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '评价意见',
  `create_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间'
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of evaluation_records_backup
-- ----------------------------

-- ----------------------------
-- Table structure for evaluation_results
-- ----------------------------
DROP TABLE IF EXISTS `evaluation_results`;
CREATE TABLE `evaluation_results`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `task_id` int NOT NULL COMMENT '任务ID',
  `total_score` decimal(8, 2) NOT NULL COMMENT '总分',
  `average_score` decimal(5, 2) NOT NULL COMMENT '平均分',
  `grade` enum('EXCELLENT','GOOD','AVERAGE','POOR') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '评价等级',
  `summary` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '评价总结',
  `feedback` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '反馈意见',
  `create_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_task_result`(`task_id` ASC) USING BTREE,
  CONSTRAINT `evaluation_results_ibfk_1` FOREIGN KEY (`task_id`) REFERENCES `evaluation_tasks` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '评价结果表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of evaluation_results
-- ----------------------------

-- ----------------------------
-- Table structure for evaluation_tasks
-- ----------------------------
DROP TABLE IF EXISTS `evaluation_tasks`;
CREATE TABLE `evaluation_tasks`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `task_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '任务名称',
  `project_id` int NOT NULL COMMENT '项目ID',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '任务描述',
  `start_time` datetime NOT NULL COMMENT '评价开始时间',
  `end_time` datetime NOT NULL COMMENT '评价结束时间',
  `status` enum('NOT_STARTED','IN_PROGRESS','COMPLETED') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT 'NOT_STARTED' COMMENT '任务状态',
  `creator_id` int NOT NULL COMMENT '创建人ID',
  `create_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `project_id`(`project_id` ASC) USING BTREE,
  INDEX `creator_id`(`creator_id` ASC) USING BTREE,
  CONSTRAINT `evaluation_tasks_ibfk_1` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `evaluation_tasks_ibfk_2` FOREIGN KEY (`creator_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '绩效评价任务表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of evaluation_tasks
-- ----------------------------
INSERT INTO `evaluation_tasks` VALUES (6, '1', 4, '1', '2025-06-13 00:21:00', '2025-07-13 00:21:00', 'NOT_STARTED', 1, '2025-06-13 00:21:36', '2025-06-13 00:21:36');
INSERT INTO `evaluation_tasks` VALUES (7, '11111', 2, '11', '2025-06-13 00:27:00', '2025-07-13 00:27:00', 'COMPLETED', 1, '2025-06-13 00:27:41', '2025-06-13 10:36:07');

-- ----------------------------
-- Table structure for first_indicators
-- ----------------------------
DROP TABLE IF EXISTS `first_indicators`;
CREATE TABLE `first_indicators`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `indicator_code` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '指标编号',
  `indicator_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '指标名称',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '指标描述',
  `weight` decimal(5, 2) NULL DEFAULT 0.00 COMMENT '权重',
  `sort_order` int NULL DEFAULT 0 COMMENT '排序',
  `status` tinyint NULL DEFAULT 1 COMMENT '状态：1-启用，0-禁用',
  `create_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `indicator_code`(`indicator_code` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 14 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '一级指标表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of first_indicators
-- ----------------------------
INSERT INTO `first_indicators` VALUES (1, 'F001', '项目管理', '项目管理相关指标', 30.00, 1, 1, '2025-06-12 22:04:07', '2025-06-12 22:04:07');
INSERT INTO `first_indicators` VALUES (2, 'F002', '技术实现', '技术实现相关指标', 40.00, 2, 1, '2025-06-12 22:04:07', '2025-06-12 22:04:07');
INSERT INTO `first_indicators` VALUES (3, 'F003', '用户满意度', '用户满意度相关指标', 20.00, 3, 1, '2025-06-12 22:04:07', '2025-06-12 22:04:07');
INSERT INTO `first_indicators` VALUES (4, 'F004', '成本控制', '成本控制相关指标', 10.00, 4, 1, '2025-06-12 22:04:07', '2025-06-12 22:04:07');
INSERT INTO `first_indicators` VALUES (5, 'A01', '项目管理能力', '评价项目在规划、实施、监控等各个阶段的管理水平，包括项目组织架构、进度控制、质量管理、风险管控等方面的能力。', 25.00, 1, 1, '2025-06-12 22:20:03', '2025-06-12 22:42:42');
INSERT INTO `first_indicators` VALUES (6, 'A02', '技术实现能力', '评价项目在技术选型、系统架构、开发实施、测试部署等技术层面的实现能力和水平。', 25.00, 2, 1, '2025-06-12 22:20:03', '2025-06-12 22:42:42');
INSERT INTO `first_indicators` VALUES (7, 'A03', '经济效益', '评价项目实施后在成本节约、效率提升、资源优化等方面产生的直接和间接经济效益。', 25.00, 3, 1, '2025-06-12 22:20:03', '2025-06-12 22:42:42');
INSERT INTO `first_indicators` VALUES (8, 'A04', '社会效益', '评价项目对提升政府服务水平、改善民生、促进社会发展等方面产生的积极影响。', 25.00, 4, 1, '2025-06-12 22:20:03', '2025-06-12 22:42:42');
INSERT INTO `first_indicators` VALUES (9, '1', '12', '1', NULL, 0, 0, '2025-06-12 23:02:41', '2025-06-12 23:02:48');
INSERT INTO `first_indicators` VALUES (10, '11', '111', '', NULL, 0, 0, '2025-06-13 00:21:15', '2025-06-13 00:21:23');
INSERT INTO `first_indicators` VALUES (13, '111', '111', '1', NULL, 0, 0, '2025-06-13 00:26:59', '2025-06-13 00:27:04');

-- ----------------------------
-- Table structure for projects
-- ----------------------------
DROP TABLE IF EXISTS `projects`;
CREATE TABLE `projects`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `project_code` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '项目编号',
  `project_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '项目名称',
  `project_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '项目类型',
  `department_id` int NULL DEFAULT NULL COMMENT '所属部门ID',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '项目描述',
  `budget` decimal(15, 2) NULL DEFAULT NULL COMMENT '项目预算（万元）',
  `start_date` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '开始日期',
  `end_date` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '结束日期',
  `project_manager` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '项目经理',
  `manager_phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '项目经理电话',
  `document_path` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '项目文档路径',
  `status` tinyint NULL DEFAULT 1 COMMENT '项目状态：1-进行中，2-已完成，3-已暂停，0-已删除',
  `create_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `project_code`(`project_code` ASC) USING BTREE,
  INDEX `fk_projects_department`(`department_id` ASC) USING BTREE,
  CONSTRAINT `fk_projects_department` FOREIGN KEY (`department_id`) REFERENCES `departments` (`id`) ON DELETE SET NULL ON UPDATE RESTRICT,
  CONSTRAINT `projects_ibfk_1` FOREIGN KEY (`department_id`) REFERENCES `departments` (`id`) ON DELETE SET NULL ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 11 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '项目表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of projects
-- ----------------------------
INSERT INTO `projects` VALUES (1, 'PROJ001', '政务服务平台建设项目', '系统开发', 1, '建设统一的政务服务平台，提供一站式政务服务，提升政务服务效率和用户体验。', 500.00, '2024-01-01', '2024-12-31', '张经理', '13900139002', NULL, 1, '2025-06-12 22:04:07', '2025-06-12 22:04:07');
INSERT INTO `projects` VALUES (2, 'PROJ002', '数据中心基础设施升级', '基础设施', 2, '升级现有数据中心的硬件设施，提升系统性能和稳定性，确保数据安全。', 800.00, '2024-02-01', '2024-08-31', '李经理', '13900139003', NULL, 1, '2025-06-12 22:04:07', '2025-06-12 22:04:07');
INSERT INTO `projects` VALUES (3, 'PROJ003', '移动办公应用开发', '应用软件', 1, '开发移动端办公应用，支持移动审批、移动办公等功能，提升工作效率。', 300.00, '2024-03-01', '2024-09-30', '王评价员', '13900139004', NULL, 1, '2025-06-12 22:04:07', '2025-06-12 22:04:07');
INSERT INTO `projects` VALUES (4, 'PROJ004', '网络安全防护系统', '网络安全', 3, '建设完善的网络安全防护体系，包括防火墙、入侵检测、安全审计等功能。', 600.00, '2024-01-15', '2024-10-15', '刘评价员', '13900139005', NULL, 2, '2025-06-12 22:04:07', '2025-06-12 22:04:07');
INSERT INTO `projects` VALUES (5, 'PROJ005', '档案管理系统', '系统开发', 4, '建设电子档案管理系统，实现档案的数字化管理和检索。', 250.00, '2023-10-01', '2024-06-30', '陈评价员', '13900139006', NULL, 2, '2025-06-12 22:04:07', '2025-06-12 22:04:07');
INSERT INTO `projects` VALUES (6, 'PROJ006', '视频会议系统升级', '应用软件', 2, '升级现有视频会议系统，支持高清视频、多方会议等功能。', 150.00, '2024-04-01', '2024-07-31', '李经理', '13900139003', NULL, 1, '2025-06-12 22:04:07', '2025-06-12 22:04:07');
INSERT INTO `projects` VALUES (10, '1', '11', '数据库', 3, '1', NULL, '', '', '', '', NULL, 0, '2025-06-13 00:20:56', '2025-06-13 00:21:07');

-- ----------------------------
-- Table structure for second_indicators
-- ----------------------------
DROP TABLE IF EXISTS `second_indicators`;
CREATE TABLE `second_indicators`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `indicator_code` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '指标编号',
  `indicator_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '指标名称',
  `first_indicator_id` int NOT NULL COMMENT '所属一级指标ID',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '指标描述',
  `weight` decimal(5, 2) NULL DEFAULT 0.00 COMMENT '权重',
  `max_score` decimal(5, 2) NULL DEFAULT 100.00 COMMENT '满分',
  `sort_order` int NULL DEFAULT 0 COMMENT '排序',
  `status` tinyint NULL DEFAULT 1 COMMENT '状态：1-启用，0-禁用',
  `create_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `indicator_code`(`indicator_code` ASC) USING BTREE,
  INDEX `first_indicator_id`(`first_indicator_id` ASC) USING BTREE,
  CONSTRAINT `second_indicators_ibfk_1` FOREIGN KEY (`first_indicator_id`) REFERENCES `first_indicators` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 25 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '二级指标表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of second_indicators
-- ----------------------------
INSERT INTO `second_indicators` VALUES (1, 'S001', '项目进度管理', 1, '项目进度计划和执行情况', 50.00, 100.00, 1, 1, '2025-06-12 22:04:07', '2025-06-12 22:04:07');
INSERT INTO `second_indicators` VALUES (2, 'S002', '项目质量管理', 1, '项目质量控制和保证', 50.00, 100.00, 2, 1, '2025-06-12 22:04:07', '2025-06-12 22:04:07');
INSERT INTO `second_indicators` VALUES (3, 'S003', '系统功能完整性', 2, '系统功能的完整性和正确性', 40.00, 100.00, 1, 1, '2025-06-12 22:04:07', '2025-06-12 22:04:07');
INSERT INTO `second_indicators` VALUES (4, 'S004', '系统性能', 2, '系统响应速度和稳定性', 30.00, 100.00, 2, 1, '2025-06-12 22:04:07', '2025-06-12 22:04:07');
INSERT INTO `second_indicators` VALUES (5, 'S005', '系统安全性', 2, '系统安全防护能力', 30.00, 100.00, 3, 1, '2025-06-12 22:04:07', '2025-06-12 22:04:07');
INSERT INTO `second_indicators` VALUES (6, 'S006', '界面友好性', 3, '用户界面设计和易用性', 60.00, 100.00, 1, 1, '2025-06-12 22:04:07', '2025-06-12 22:04:07');
INSERT INTO `second_indicators` VALUES (7, 'S007', '用户培训效果', 3, '用户培训和支持效果', 40.00, 100.00, 2, 1, '2025-06-12 22:04:07', '2025-06-12 22:04:07');
INSERT INTO `second_indicators` VALUES (8, 'S008', '预算执行', 4, '项目预算执行情况', 100.00, 100.00, 1, 1, '2025-06-12 22:04:07', '2025-06-12 22:04:07');
INSERT INTO `second_indicators` VALUES (9, 'A0101', '项目计划制定', 1, '评价项目组织架构的合理性、团队配置的专业性、角色职责的明确性等。', 30.00, 30.00, 1, 1, '2025-06-12 22:20:03', '2025-06-12 22:42:42');
INSERT INTO `second_indicators` VALUES (10, 'A0102', '进度控制', 1, '评价项目进度计划的科学性、里程碑设置的合理性、进度控制的有效性等。', 25.00, 25.00, 2, 1, '2025-06-12 22:20:03', '2025-06-12 22:42:42');
INSERT INTO `second_indicators` VALUES (11, 'A0103', '质量管理', 1, '评价项目质量管理体系的完善性、质量控制措施的有效性、质量标准的执行情况等。', 25.00, 25.00, 3, 1, '2025-06-12 22:20:03', '2025-06-12 22:42:42');
INSERT INTO `second_indicators` VALUES (12, 'A0104', '风险控制', 1, '评价项目风险识别的全面性、风险评估的准确性、风险应对措施的有效性等。', 20.00, 20.00, 4, 1, '2025-06-12 22:20:03', '2025-06-12 22:42:42');
INSERT INTO `second_indicators` VALUES (13, 'A0201', '技术方案设计', 2, '评价技术方案的先进性、适用性、可扩展性和技术路线的合理性。', 35.00, 35.00, 1, 1, '2025-06-12 22:20:03', '2025-06-12 22:42:42');
INSERT INTO `second_indicators` VALUES (14, 'A0202', '系统架构', 2, '评价系统架构设计的合理性、模块化程度、接口设计的规范性等。', 25.00, 25.00, 2, 1, '2025-06-12 22:20:03', '2025-06-12 22:42:42');
INSERT INTO `second_indicators` VALUES (15, 'A0203', '功能实现', 2, '评价代码质量、开发规范执行情况、系统功能实现的完整性等。', 25.00, 25.00, 3, 1, '2025-06-12 22:20:03', '2025-06-12 22:42:42');
INSERT INTO `second_indicators` VALUES (16, 'A0204', '技术创新', 2, '评价系统的稳定性、可靠性、安全性和运维保障能力。', 15.00, 15.00, 4, 1, '2025-06-12 22:20:03', '2025-06-12 22:42:42');
INSERT INTO `second_indicators` VALUES (17, 'A0301', '成本控制', 3, '评价项目实施后在减少人力成本、提高工作效率等方面的直接经济效益。', 40.00, 40.00, 1, 1, '2025-06-12 22:20:03', '2025-06-12 22:42:42');
INSERT INTO `second_indicators` VALUES (18, 'A0302', '投资回报', 3, '评价项目投资回报率、成本效益比等投资效益指标。', 30.00, 30.00, 2, 1, '2025-06-12 22:20:03', '2025-06-12 22:42:42');
INSERT INTO `second_indicators` VALUES (19, 'A0303', '运营成本', 3, '评价项目在优化资源配置、减少资源浪费等方面的效果。', 20.00, 20.00, 3, 1, '2025-06-12 22:20:03', '2025-06-12 22:42:42');
INSERT INTO `second_indicators` VALUES (20, 'A0304', '资源利用', 3, '评价项目的可持续发展能力和长期经济效益。', 10.00, 10.00, 4, 1, '2025-06-12 22:20:03', '2025-06-12 22:42:42');
INSERT INTO `second_indicators` VALUES (21, 'A0401', '服务效率提升', 4, '评价项目对提升政府服务效率、改善服务质量的效果。', 30.00, 30.00, 1, 1, '2025-06-12 22:20:03', '2025-06-12 22:42:42');
INSERT INTO `second_indicators` VALUES (22, 'A0402', '公众满意度', 4, '评价项目对提升公众满意度、改善用户体验的效果。', 30.00, 30.00, 2, 1, '2025-06-12 22:20:03', '2025-06-12 22:42:42');
INSERT INTO `second_indicators` VALUES (23, 'A0403', '透明度改善', 4, '评价项目对促进政府数字化转型、提升治理能力的作用。', 25.00, 25.00, 3, 1, '2025-06-12 22:20:03', '2025-06-12 22:42:42');
INSERT INTO `second_indicators` VALUES (24, 'A0404', '环境影响', 4, '评价项目的示范效应和对其他地区、部门的推广价值。', 15.00, 15.00, 4, 1, '2025-06-12 22:20:03', '2025-06-12 22:42:42');

-- ----------------------------
-- Table structure for task_indicators
-- ----------------------------
DROP TABLE IF EXISTS `task_indicators`;
CREATE TABLE `task_indicators`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `task_id` int NOT NULL COMMENT '任务ID',
  `second_indicator_id` int NOT NULL COMMENT '二级指标ID',
  `weight` decimal(5, 2) NOT NULL COMMENT '权重',
  `max_score` decimal(5, 2) NOT NULL COMMENT '满分',
  `create_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_task_indicator`(`task_id` ASC, `second_indicator_id` ASC) USING BTREE,
  INDEX `second_indicator_id`(`second_indicator_id` ASC) USING BTREE,
  CONSTRAINT `task_indicators_ibfk_1` FOREIGN KEY (`task_id`) REFERENCES `evaluation_tasks` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `task_indicators_ibfk_2` FOREIGN KEY (`second_indicator_id`) REFERENCES `second_indicators` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '评价任务指标关联表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of task_indicators
-- ----------------------------

-- ----------------------------
-- Table structure for users
-- ----------------------------
DROP TABLE IF EXISTS `users`;
CREATE TABLE `users`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户名',
  `password` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '密码',
  `real_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '真实姓名',
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '邮箱',
  `phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '电话',
  `role` enum('ADMIN','MANAGER','EVALUATOR') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '角色：管理员/管理方/评价方',
  `department_id` int NULL DEFAULT NULL COMMENT '部门ID',
  `status` tinyint NULL DEFAULT 1 COMMENT '状态：1-启用，0-禁用',
  `create_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `username`(`username` ASC) USING BTREE,
  INDEX `department_id`(`department_id` ASC) USING BTREE,
  CONSTRAINT `users_ibfk_1` FOREIGN KEY (`department_id`) REFERENCES `departments` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 9 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '用户表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of users
-- ----------------------------
INSERT INTO `users` VALUES (1, 'admin', 'e10adc3949ba59abbe56e057f20f883e', '系统管理员', 'admin@gov.cn', '13900139001', 'ADMIN', NULL, 1, '2025-06-12 22:04:07', '2025-06-12 22:04:07');
INSERT INTO `users` VALUES (2, 'manager1', 'e10adc3949ba59abbe56e057f20f883e', '张经理', 'manager1@gov.cn', '13900139002', 'MANAGER', 1, 1, '2025-06-12 22:04:07', '2025-06-12 22:04:07');
INSERT INTO `users` VALUES (3, 'manager2', 'e10adc3949ba59abbe56e057f20f883e', '李经理', 'manager2@gov.cn', '13900139003', 'MANAGER', 2, 1, '2025-06-12 22:04:07', '2025-06-12 22:04:07');
INSERT INTO `users` VALUES (4, 'evaluator1', 'e10adc3949ba59abbe56e057f20f883e', '王评价员', 'eval1@gov.cn', '13900139004', 'EVALUATOR', 1, 1, '2025-06-12 22:04:07', '2025-06-12 22:04:07');
INSERT INTO `users` VALUES (5, 'evaluator2', 'e10adc3949ba59abbe56e057f20f883e', '刘评价员', 'eval2@gov.cn', '13900139005', 'EVALUATOR', 2, 1, '2025-06-12 22:04:07', '2025-06-12 22:04:07');
INSERT INTO `users` VALUES (6, 'evaluator3', 'e10adc3949ba59abbe56e057f20f883e', '陈评价员', 'eval3@gov.cn', '13900139006', 'EVALUATOR', 3, 1, '2025-06-12 22:04:07', '2025-06-12 22:04:07');

SET FOREIGN_KEY_CHECKS = 1;
