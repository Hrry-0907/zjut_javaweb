package com.gov.procurement.dao;

import com.gov.procurement.entity.EvaluationRecord;
import com.gov.procurement.util.DBUtil;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * 评价记录数据访问对象
 */
public class EvaluationRecordDAO {
    
    /**
     * 保存评价记录
     */
    public boolean save(EvaluationRecord record) {
        // 首先检查表结构是否支持完整的评价记录
        if (!checkTableStructure()) {
            System.err.println("evaluation_records表结构不支持完整的评价功能，请联系管理员更新数据库结构");
            return false;
        }
        
        String sql = "INSERT INTO evaluation_records (task_id, evaluator_id, evaluator_name, " +
                    "goal_clarity, requirement_analysis, management_standard, schedule_control, overall_score, " +
                    "goal_clarity_comment, requirement_analysis_comment, management_standard_comment, " +
                    "schedule_control_comment, overall_comment, total_score, evaluation_level, " +
                    "create_time, update_time) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            
            // 计算总分和等级
            record.calculateScore();
            
            pstmt.setInt(1, record.getTaskId());
            pstmt.setInt(2, record.getEvaluatorId());
            pstmt.setString(3, record.getEvaluatorName());
            pstmt.setInt(4, record.getGoalClarity());
            pstmt.setInt(5, record.getRequirementAnalysis());
            pstmt.setInt(6, record.getManagementStandard());
            pstmt.setInt(7, record.getScheduleControl());
            pstmt.setInt(8, record.getOverallScore());
            pstmt.setString(9, record.getGoalClarityComment());
            pstmt.setString(10, record.getRequirementAnalysisComment());
            pstmt.setString(11, record.getManagementStandardComment());
            pstmt.setString(12, record.getScheduleControlComment());
            pstmt.setString(13, record.getOverallComment());
            pstmt.setDouble(14, record.getTotalScore());
            pstmt.setString(15, record.getEvaluationLevel());
            pstmt.setTimestamp(16, new Timestamp(record.getCreateTime().getTime()));
            pstmt.setTimestamp(17, new Timestamp(record.getUpdateTime().getTime()));
            
            int result = pstmt.executeUpdate();
            
            if (result > 0) {
                ResultSet rs = pstmt.getGeneratedKeys();
                if (rs.next()) {
                    record.setId(rs.getInt(1));
                }
                return true;
            }
            
        } catch (SQLException e) {
            System.err.println("保存评价记录失败: " + e.getMessage());
            System.err.println("可能原因：数据库表结构不匹配，请执行以下SQL更新表结构：");
            System.err.println(getTableUpdateSQL());
            e.printStackTrace();
        }
        return false;
    }
    
    /**
     * 检查表结构是否正确
     */
    private boolean checkTableStructure() {
        try (Connection conn = DBUtil.getConnection()) {
            DatabaseMetaData metaData = conn.getMetaData();
            ResultSet columns = metaData.getColumns(null, null, "evaluation_records", "evaluator_name");
            boolean hasEvaluatorName = columns.next();
            columns.close();
            
            if (!hasEvaluatorName) {
                return false;
            }
            
            // 检查其他关键字段
            String[] requiredColumns = {"goal_clarity", "requirement_analysis", "management_standard", 
                                       "schedule_control", "overall_score", "overall_comment", 
                                       "total_score", "evaluation_level"};
            
            for (String columnName : requiredColumns) {
                columns = metaData.getColumns(null, null, "evaluation_records", columnName);
                if (!columns.next()) {
                    columns.close();
                    return false;
                }
                columns.close();
            }
            
            return true;
            
        } catch (SQLException e) {
            System.err.println("检查表结构失败: " + e.getMessage());
            return false;
        }
    }
    
    /**
     * 获取表结构更新SQL
     */
    private String getTableUpdateSQL() {
        return "-- 更新evaluation_records表结构\n" +
               "DROP TABLE IF EXISTS evaluation_records;\n" +
               "CREATE TABLE evaluation_records (\n" +
               "    id INT AUTO_INCREMENT PRIMARY KEY COMMENT '评价记录ID',\n" +
               "    task_id INT NOT NULL COMMENT '评价任务ID',\n" +
               "    evaluator_id INT NOT NULL COMMENT '评价员ID',\n" +
               "    evaluator_name VARCHAR(100) NOT NULL COMMENT '评价员姓名',\n" +
               "    goal_clarity INT NOT NULL COMMENT '项目目标明确性评分',\n" +
               "    requirement_analysis INT NOT NULL COMMENT '项目需求分析充分性评分',\n" +
               "    management_standard INT NOT NULL COMMENT '项目管理规范性评分',\n" +
               "    schedule_control INT NOT NULL COMMENT '进度控制有效性评分',\n" +
               "    overall_score INT NOT NULL COMMENT '总体评分',\n" +
               "    goal_clarity_comment TEXT COMMENT '项目目标明确性评价说明',\n" +
               "    requirement_analysis_comment TEXT COMMENT '项目需求分析充分性评价说明',\n" +
               "    management_standard_comment TEXT COMMENT '项目管理规范性评价说明',\n" +
               "    schedule_control_comment TEXT COMMENT '进度控制有效性评价说明',\n" +
               "    overall_comment TEXT NOT NULL COMMENT '总体评价意见',\n" +
               "    total_score DECIMAL(5,2) NOT NULL COMMENT '总分(0-100)',\n" +
               "    evaluation_level VARCHAR(20) NOT NULL COMMENT '评价等级',\n" +
               "    create_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',\n" +
               "    update_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',\n" +
               "    FOREIGN KEY (task_id) REFERENCES evaluation_tasks(id) ON DELETE CASCADE,\n" +
               "    FOREIGN KEY (evaluator_id) REFERENCES users(id) ON DELETE CASCADE,\n" +
               "    UNIQUE KEY uk_task_evaluator (task_id, evaluator_id),\n" +
               "    INDEX idx_task_id (task_id),\n" +
               "    INDEX idx_evaluator_id (evaluator_id),\n" +
               "    INDEX idx_create_time (create_time)\n" +
               ") ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='评价记录表';";
    }
    
    /**
     * 根据ID查找评价记录
     */
    public EvaluationRecord findById(Integer id) {
        String sql = "SELECT * FROM evaluation_records WHERE id = ?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, id);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                return mapResultSetToRecord(rs);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
    
    /**
     * 根据任务ID查找评价记录
     */
    public List<EvaluationRecord> findByTaskId(Integer taskId) {
        String sql = "SELECT * FROM evaluation_records WHERE task_id = ? ORDER BY create_time DESC";
        List<EvaluationRecord> records = new ArrayList<>();
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, taskId);
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                records.add(mapResultSetToRecord(rs));
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return records;
    }
    
    /**
     * 根据评价员ID查找评价记录
     */
    public List<EvaluationRecord> findByEvaluatorId(Integer evaluatorId) {
        String sql = "SELECT er.*, et.task_name, et.project_id FROM evaluation_records er " +
                    "LEFT JOIN evaluation_tasks et ON er.task_id = et.id " +
                    "WHERE er.evaluator_id = ? ORDER BY er.create_time DESC";
        List<EvaluationRecord> records = new ArrayList<>();
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            if (conn == null) {
                System.err.println("EvaluationRecordDAO: 数据库连接为空");
                return records;
            }
            
            if (evaluatorId == null) {
                System.err.println("EvaluationRecordDAO: 评价员ID为空");
                return records;
            }
            
            pstmt.setInt(1, evaluatorId);
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                try {
                    EvaluationRecord record = mapResultSetToRecord(rs);
                    if (record != null) {
                        records.add(record);
                    }
                } catch (SQLException e) {
                    System.err.println("EvaluationRecordDAO: 映射记录失败 - " + e.getMessage());
                    // 继续处理下一条记录
                }
            }
            
            System.out.println("EvaluationRecordDAO: 成功查询评价员ID=" + evaluatorId + "的记录，数量=" + records.size());
            
        } catch (SQLException e) {
            System.err.println("EvaluationRecordDAO: 查询评价员记录失败 - " + e.getMessage());
            if (e.getMessage().contains("Unknown column")) {
                System.err.println("表结构不匹配，请更新数据库：");
                System.err.println(getTableUpdateSQL());
            }
            e.printStackTrace();
        } catch (Exception e) {
            System.err.println("EvaluationRecordDAO: 查询记录时发生未知错误 - " + e.getMessage());
            e.printStackTrace();
        }
        return records;
    }
    
    /**
     * 查找所有评价记录
     */
    public List<EvaluationRecord> findAll() {
        String sql = "SELECT er.*, et.task_name, et.project_id FROM evaluation_records er " +
                    "LEFT JOIN evaluation_tasks et ON er.task_id = et.id " +
                    "ORDER BY er.create_time DESC";
        List<EvaluationRecord> records = new ArrayList<>();
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                records.add(mapResultSetToRecord(rs));
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return records;
    }
    
    /**
     * 检查任务是否已被评价员评价过
     */
    public boolean hasEvaluated(Integer taskId, Integer evaluatorId) {
        String sql = "SELECT COUNT(*) FROM evaluation_records WHERE task_id = ? AND evaluator_id = ?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, taskId);
            pstmt.setInt(2, evaluatorId);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                return rs.getInt(1) > 0;
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    /**
     * 统计评价记录数量
     */
    public int countAll() {
        String sql = "SELECT COUNT(*) FROM evaluation_records";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            ResultSet rs = pstmt.executeQuery();
            if (rs.next()) {
                return rs.getInt(1);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }
    
    /**
     * 统计评价员的评价记录数量
     */
    public int countByEvaluatorId(Integer evaluatorId) {
        String sql = "SELECT COUNT(*) FROM evaluation_records WHERE evaluator_id = ?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, evaluatorId);
            ResultSet rs = pstmt.executeQuery();
            if (rs.next()) {
                return rs.getInt(1);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }
    
    /**
     * 删除评价记录
     */
    public boolean delete(Integer id) {
        String sql = "DELETE FROM evaluation_records WHERE id = ?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, id);
            return pstmt.executeUpdate() > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    /**
     * 将ResultSet映射为EvaluationRecord对象
     */
    private EvaluationRecord mapResultSetToRecord(ResultSet rs) throws SQLException {
        EvaluationRecord record = new EvaluationRecord();
        record.setId(rs.getInt("id"));
        record.setTaskId(rs.getInt("task_id"));
        record.setEvaluatorId(rs.getInt("evaluator_id"));
        
        // 安全地获取evaluator_name字段
        try {
            record.setEvaluatorName(rs.getString("evaluator_name"));
        } catch (SQLException e) {
            // 如果字段不存在，尝试从其他地方获取或设置默认值
            record.setEvaluatorName("未知");
        }
        
        // 安全地获取评价字段
        try {
            record.setGoalClarity(rs.getInt("goal_clarity"));
            record.setRequirementAnalysis(rs.getInt("requirement_analysis"));
            record.setManagementStandard(rs.getInt("management_standard"));
            record.setScheduleControl(rs.getInt("schedule_control"));
            record.setOverallScore(rs.getInt("overall_score"));
            record.setGoalClarityComment(rs.getString("goal_clarity_comment"));
            record.setRequirementAnalysisComment(rs.getString("requirement_analysis_comment"));
            record.setManagementStandardComment(rs.getString("management_standard_comment"));
            record.setScheduleControlComment(rs.getString("schedule_control_comment"));
            record.setOverallComment(rs.getString("overall_comment"));
            record.setTotalScore(rs.getDouble("total_score"));
            record.setEvaluationLevel(rs.getString("evaluation_level"));
        } catch (SQLException e) {
            // 如果是旧表结构，设置默认值
            record.setGoalClarity(0);
            record.setRequirementAnalysis(0);
            record.setManagementStandard(0);
            record.setScheduleControl(0);
            record.setOverallScore(0);
            record.setOverallComment("");
            record.setTotalScore(0.0);
            record.setEvaluationLevel("未评价");
        }
        
        record.setCreateTime(rs.getTimestamp("create_time"));
        record.setUpdateTime(rs.getTimestamp("update_time"));
        return record;
    }
}
