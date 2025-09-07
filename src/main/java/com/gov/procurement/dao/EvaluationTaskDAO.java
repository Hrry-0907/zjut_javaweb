package com.gov.procurement.dao;

import com.gov.procurement.entity.EvaluationTask;
import com.gov.procurement.util.DBUtil;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * 评价任务数据访问对象
 */
public class EvaluationTaskDAO {
    
    /**
     * 查询所有评价任务
     */
    public List<EvaluationTask> findAll() {
        String sql = "SELECT et.*, p.project_name, u.real_name as creator_name " +
                    "FROM evaluation_tasks et " +
                    "LEFT JOIN projects p ON et.project_id = p.id " +
                    "LEFT JOIN users u ON et.creator_id = u.id " +
                    "ORDER BY et.create_time DESC";
        List<EvaluationTask> tasks = new ArrayList<>();
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            
            while (rs.next()) {
                tasks.add(mapResultSetToEvaluationTask(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return tasks;
    }
    
    /**
     * 根据ID查询评价任务
     */
    public EvaluationTask findById(Integer id) {
        String sql = "SELECT et.*, p.project_name, u.real_name as creator_name " +
                    "FROM evaluation_tasks et " +
                    "LEFT JOIN projects p ON et.project_id = p.id " +
                    "LEFT JOIN users u ON et.creator_id = u.id " +
                    "WHERE et.id = ?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, id);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    return mapResultSetToEvaluationTask(rs);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
    
    /**
     * 根据项目ID查询评价任务
     */
    public List<EvaluationTask> findByProjectId(Integer projectId) {
        String sql = "SELECT et.*, p.project_name, u.real_name as creator_name " +
                    "FROM evaluation_tasks et " +
                    "LEFT JOIN projects p ON et.project_id = p.id " +
                    "LEFT JOIN users u ON et.creator_id = u.id " +
                    "WHERE et.project_id = ? " +
                    "ORDER BY et.create_time DESC";
        List<EvaluationTask> tasks = new ArrayList<>();
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, projectId);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    tasks.add(mapResultSetToEvaluationTask(rs));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return tasks;
    }
    
    /**
     * 根据状态查询评价任务
     */
    public List<EvaluationTask> findByStatus(String status) {
        String sql = "SELECT et.*, p.project_name, u.real_name as creator_name " +
                    "FROM evaluation_tasks et " +
                    "LEFT JOIN projects p ON et.project_id = p.id " +
                    "LEFT JOIN users u ON et.creator_id = u.id " +
                    "WHERE et.status = ? " +
                    "ORDER BY et.create_time DESC";
        List<EvaluationTask> tasks = new ArrayList<>();
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            if (conn == null) {
                System.err.println("EvaluationTaskDAO: 数据库连接为空");
                return tasks;
            }
            
            pstmt.setString(1, status);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    EvaluationTask task = mapResultSetToEvaluationTask(rs);
                    if (task != null) {
                        tasks.add(task);
                    }
                }
            }
            System.out.println("EvaluationTaskDAO: 成功查询状态为'" + status + "'的任务，数量=" + tasks.size());
            
        } catch (SQLException e) {
            System.err.println("EvaluationTaskDAO: 查询状态为'" + status + "'的任务失败 - " + e.getMessage());
            e.printStackTrace();
        } catch (Exception e) {
            System.err.println("EvaluationTaskDAO: 查询任务时发生未知错误 - " + e.getMessage());
            e.printStackTrace();
        }
        return tasks;
    }
    
    /**
     * 根据关键词搜索评价任务
     */
    public List<EvaluationTask> findByKeyword(String keyword) {
        String sql = "SELECT et.*, p.project_name, u.real_name as creator_name " +
                    "FROM evaluation_tasks et " +
                    "LEFT JOIN projects p ON et.project_id = p.id " +
                    "LEFT JOIN users u ON et.creator_id = u.id " +
                    "WHERE et.task_name LIKE ? OR p.project_name LIKE ? OR et.description LIKE ? " +
                    "ORDER BY et.create_time DESC";
        List<EvaluationTask> tasks = new ArrayList<>();
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            String searchKeyword = "%" + keyword + "%";
            pstmt.setString(1, searchKeyword);
            pstmt.setString(2, searchKeyword);
            pstmt.setString(3, searchKeyword);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    tasks.add(mapResultSetToEvaluationTask(rs));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return tasks;
    }
    
    /**
     * 添加评价任务
     */
    public boolean insert(EvaluationTask task) {
        String sql = "INSERT INTO evaluation_tasks (task_name, project_id, description, " +
                    "start_time, end_time, status, creator_id) VALUES (?, ?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, task.getTaskName());
            pstmt.setInt(2, task.getProjectId());
            pstmt.setString(3, task.getDescription());
            pstmt.setTimestamp(4, task.getStartTime());
            pstmt.setTimestamp(5, task.getEndTime());
            pstmt.setString(6, task.getStatus() != null ? task.getStatus() : "NOT_STARTED");
            pstmt.setInt(7, task.getCreatorId());
            
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    /**
     * 更新评价任务
     */
    public boolean update(EvaluationTask task) {
        String sql = "UPDATE evaluation_tasks SET task_name = ?, project_id = ?, " +
                    "description = ?, start_time = ?, end_time = ?, status = ? WHERE id = ?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, task.getTaskName());
            pstmt.setInt(2, task.getProjectId());
            pstmt.setString(3, task.getDescription());
            pstmt.setTimestamp(4, task.getStartTime());
            pstmt.setTimestamp(5, task.getEndTime());
            pstmt.setString(6, task.getStatus());
            pstmt.setInt(7, task.getId());
            
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    /**
     * 删除评价任务
     */
    public boolean delete(Integer id) {
        String sql = "DELETE FROM evaluation_tasks WHERE id = ?";
        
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
     * 统计评价任务数量
     */
    public int countAll() {
        String sql = "SELECT COUNT(*) FROM evaluation_tasks";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }
    
    /**
     * 根据状态统计评价任务数量
     */
    public int countByStatus(String status) {
        String sql = "SELECT COUNT(*) FROM evaluation_tasks WHERE status = ?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, status);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }
    
    /**
     * 根据创建人统计评价任务数量
     */
    public int countByCreator(Integer creatorId) {
        String sql = "SELECT COUNT(*) FROM evaluation_tasks WHERE creator_id = ?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, creatorId);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }
    
    /**
     * 映射ResultSet到EvaluationTask对象
     */
    private EvaluationTask mapResultSetToEvaluationTask(ResultSet rs) throws SQLException {
        EvaluationTask task = new EvaluationTask();
        task.setId(rs.getInt("id"));
        task.setTaskName(rs.getString("task_name"));
        task.setProjectId(rs.getInt("project_id"));
        task.setProjectName(rs.getString("project_name"));
        task.setDescription(rs.getString("description"));
        task.setStartTime(rs.getTimestamp("start_time"));
        task.setEndTime(rs.getTimestamp("end_time"));
        task.setStatus(rs.getString("status"));
        task.setCreatorId(rs.getInt("creator_id"));
        task.setCreatorName(rs.getString("creator_name"));
        task.setCreateTime(rs.getTimestamp("create_time"));
        task.setUpdateTime(rs.getTimestamp("update_time"));
        return task;
    }
} 