package com.gov.procurement.dao;

import com.gov.procurement.entity.Project;
import com.gov.procurement.util.DBUtil;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * 项目数据访问对象
 */
public class ProjectDAO {
    
    /**
     * 查询所有项目
     */
    public List<Project> findAll() {
        String sql = "SELECT p.*, d.dept_name FROM projects p " +
                    "LEFT JOIN departments d ON p.department_id = d.id " +
                    "WHERE p.status != 0 ORDER BY p.create_time DESC";
        List<Project> projects = new ArrayList<>();
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            
            while (rs.next()) {
                projects.add(mapResultSetToProject(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return projects;
    }
    
    /**
     * 根据ID查询项目
     */
    public Project findById(Integer id) {
        String sql = "SELECT p.*, d.dept_name FROM projects p " +
                    "LEFT JOIN departments d ON p.department_id = d.id " +
                    "WHERE p.id = ?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, id);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    return mapResultSetToProject(rs);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
    
    /**
     * 根据部门查询项目
     */
    public List<Project> findByDepartment(Integer departmentId) {
        String sql = "SELECT p.*, d.dept_name FROM projects p " +
                    "LEFT JOIN departments d ON p.department_id = d.id " +
                    "WHERE p.department_id = ? AND p.status != 0 " +
                    "ORDER BY p.create_time DESC";
        List<Project> projects = new ArrayList<>();
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, departmentId);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    projects.add(mapResultSetToProject(rs));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return projects;
    }
    
    /**
     * 模糊查询项目
     */
    public List<Project> findByKeyword(String keyword) {
        String sql = "SELECT p.*, d.dept_name FROM projects p " +
                    "LEFT JOIN departments d ON p.department_id = d.id " +
                    "WHERE p.status != 0 AND " +
                    "(p.project_name LIKE ? OR p.project_code LIKE ? OR p.description LIKE ?) " +
                    "ORDER BY p.create_time DESC";
        List<Project> projects = new ArrayList<>();
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            String searchKeyword = "%" + keyword + "%";
            pstmt.setString(1, searchKeyword);
            pstmt.setString(2, searchKeyword);
            pstmt.setString(3, searchKeyword);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    projects.add(mapResultSetToProject(rs));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return projects;
    }
    
    /**
     * 添加项目
     */
    public boolean insert(Project project) {
        String sql = "INSERT INTO projects (project_code, project_name, project_type, department_id, " +
                    "description, budget, start_date, end_date, project_manager, manager_phone, " +
                    "document_path, status) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, project.getProjectCode());
            pstmt.setString(2, project.getProjectName());
            pstmt.setString(3, project.getProjectType());
            if (project.getDepartmentId() != null) {
                pstmt.setInt(4, project.getDepartmentId());
            } else {
                pstmt.setNull(4, Types.INTEGER);
            }
            pstmt.setString(5, project.getDescription());
            if (project.getBudget() != null) {
                pstmt.setBigDecimal(6, project.getBudget());
            } else {
                pstmt.setNull(6, Types.DECIMAL);
            }
            pstmt.setString(7, project.getStartDate());
            pstmt.setString(8, project.getEndDate());
            pstmt.setString(9, project.getProjectManager());
            pstmt.setString(10, project.getManagerPhone());
            pstmt.setString(11, project.getDocumentPath());
            pstmt.setInt(12, project.getStatus() != null ? project.getStatus() : 1);
            
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    /**
     * 更新项目
     */
    public boolean update(Project project) {
        String sql = "UPDATE projects SET project_name = ?, project_type = ?, department_id = ?, " +
                    "description = ?, budget = ?, start_date = ?, end_date = ?, " +
                    "project_manager = ?, manager_phone = ?, document_path = ?, status = ? " +
                    "WHERE id = ?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, project.getProjectName());
            pstmt.setString(2, project.getProjectType());
            if (project.getDepartmentId() != null) {
                pstmt.setInt(3, project.getDepartmentId());
            } else {
                pstmt.setNull(3, Types.INTEGER);
            }
            pstmt.setString(4, project.getDescription());
            if (project.getBudget() != null) {
                pstmt.setBigDecimal(5, project.getBudget());
            } else {
                pstmt.setNull(5, Types.DECIMAL);
            }
            pstmt.setString(6, project.getStartDate());
            pstmt.setString(7, project.getEndDate());
            pstmt.setString(8, project.getProjectManager());
            pstmt.setString(9, project.getManagerPhone());
            pstmt.setString(10, project.getDocumentPath());
            pstmt.setInt(11, project.getStatus());
            pstmt.setInt(12, project.getId());
            
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    /**
     * 删除项目（逻辑删除）
     */
    public boolean delete(Integer id) {
        String sql = "UPDATE projects SET status = 0 WHERE id = ?";
        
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
     * 检查项目编号是否存在
     */
    public boolean existsByCode(String projectCode) {
        String sql = "SELECT COUNT(*) FROM projects WHERE project_code = ? AND status != 0";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, projectCode);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1) > 0;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    /**
     * 映射ResultSet到Project对象
     */
    private Project mapResultSetToProject(ResultSet rs) throws SQLException {
        Project project = new Project();
        project.setId(rs.getInt("id"));
        project.setProjectCode(rs.getString("project_code"));
        project.setProjectName(rs.getString("project_name"));
        project.setProjectType(rs.getString("project_type"));
        project.setDepartmentId(rs.getInt("department_id"));
        project.setDepartmentName(rs.getString("dept_name"));
        project.setDescription(rs.getString("description"));
        project.setBudget(rs.getBigDecimal("budget"));
        project.setStartDate(rs.getString("start_date"));
        project.setEndDate(rs.getString("end_date"));
        project.setProjectManager(rs.getString("project_manager"));
        project.setManagerPhone(rs.getString("manager_phone"));
        project.setDocumentPath(rs.getString("document_path"));
        project.setStatus(rs.getInt("status"));
        project.setCreateTime(rs.getTimestamp("create_time"));
        project.setUpdateTime(rs.getTimestamp("update_time"));
        return project;
    }
    
    /**
     * 统计活跃项目数量
     */
    public int countActiveProjects() {
        String sql = "SELECT COUNT(*) FROM projects WHERE status = 1";
        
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
     * 根据部门统计项目数量
     */
    public int countProjectsByDepartment(Integer departmentId) {
        String sql = "SELECT COUNT(*) FROM projects WHERE department_id = ? AND status != 0";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, departmentId);
            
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
     * 统计所有项目数量（兼容方法）
     */
    public int countAll() {
        return countActiveProjects();
    }
}
