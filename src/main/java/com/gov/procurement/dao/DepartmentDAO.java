package com.gov.procurement.dao;

import com.gov.procurement.entity.Department;
import com.gov.procurement.util.DBUtil;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * 部门数据访问对象
 */
public class DepartmentDAO {
    
    /**
     * 查询所有部门
     */
    public List<Department> findAll() {
        String sql = "SELECT * FROM departments WHERE status = 1 ORDER BY create_time DESC";
        List<Department> departments = new ArrayList<>();
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            
            while (rs.next()) {
                departments.add(mapResultSetToDepartment(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return departments;
    }
    
    /**
     * 根据ID查询部门
     */
    public Department findById(Integer id) {
        String sql = "SELECT * FROM departments WHERE id = ?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, id);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    return mapResultSetToDepartment(rs);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
    
    /**
     * 根据部门编号查询部门
     */
    public Department findByCode(String deptCode) {
        String sql = "SELECT * FROM departments WHERE dept_code = ?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, deptCode);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    return mapResultSetToDepartment(rs);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
    
    /**
     * 模糊查询部门
     */
    public List<Department> findByKeyword(String keyword) {
        String sql = "SELECT * FROM departments WHERE status = 1 AND " +
                    "(dept_name LIKE ? OR dept_code LIKE ? OR description LIKE ?) " +
                    "ORDER BY create_time DESC";
        List<Department> departments = new ArrayList<>();
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            String searchKeyword = "%" + keyword + "%";
            pstmt.setString(1, searchKeyword);
            pstmt.setString(2, searchKeyword);
            pstmt.setString(3, searchKeyword);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    departments.add(mapResultSetToDepartment(rs));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return departments;
    }
    
    /**
     * 添加部门
     */
    public boolean insert(Department department) {
        String sql = "INSERT INTO departments (dept_code, dept_name, description, leader_name, leader_phone, status) " +
                    "VALUES (?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, department.getDeptCode());
            pstmt.setString(2, department.getDeptName());
            pstmt.setString(3, department.getDescription());
            pstmt.setString(4, department.getLeaderName());
            pstmt.setString(5, department.getLeaderPhone());
            pstmt.setInt(6, department.getStatus() != null ? department.getStatus() : 1);
            
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    /**
     * 更新部门
     */
    public boolean update(Department department) {
        String sql = "UPDATE departments SET dept_name = ?, description = ?, " +
                    "leader_name = ?, leader_phone = ?, status = ? WHERE id = ?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, department.getDeptName());
            pstmt.setString(2, department.getDescription());
            pstmt.setString(3, department.getLeaderName());
            pstmt.setString(4, department.getLeaderPhone());
            pstmt.setInt(5, department.getStatus());
            pstmt.setInt(6, department.getId());
            
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    /**
     * 删除部门
     */
    public boolean delete(Integer id) {
        String sql = "DELETE FROM departments WHERE id = ?";
        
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
     * 检查部门编号是否存在
     */
    public boolean existsByCode(String deptCode) {
        String sql = "SELECT COUNT(*) FROM departments WHERE dept_code = ?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, deptCode);
            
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
     * 检查部门是否有关联用户
     */
    public boolean hasUsers(Integer departmentId) {
        String sql = "SELECT COUNT(*) FROM users WHERE department_id = ?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, departmentId);
            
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
     * 映射ResultSet到Department对象
     */
    private Department mapResultSetToDepartment(ResultSet rs) throws SQLException {
        Department department = new Department();
        department.setId(rs.getInt("id"));
        department.setDeptCode(rs.getString("dept_code"));
        department.setDeptName(rs.getString("dept_name"));
        department.setDescription(rs.getString("description"));
        department.setLeaderName(rs.getString("leader_name"));
        department.setLeaderPhone(rs.getString("leader_phone"));
        department.setStatus(rs.getInt("status"));
        department.setCreateTime(rs.getTimestamp("create_time"));
        department.setUpdateTime(rs.getTimestamp("update_time"));
        return department;
    }
    
    /**
     * 统计活跃部门数量
     */
    public int countActiveDepartments() {
        String sql = "SELECT COUNT(*) FROM departments WHERE status = 1";
        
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
     * 统计所有部门数量（兼容方法）
     */
    public int countAll() {
        return countActiveDepartments();
    }
} 