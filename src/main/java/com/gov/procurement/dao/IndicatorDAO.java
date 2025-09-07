package com.gov.procurement.dao;

import com.gov.procurement.entity.FirstIndicator;
import com.gov.procurement.entity.SecondIndicator;
import com.gov.procurement.util.DBUtil;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * 指标管理数据访问对象
 */
public class IndicatorDAO {
    
    // ==================== 一级指标相关方法 ====================
    
    /**
     * 查询所有一级指标
     */
    public List<FirstIndicator> findAllFirstIndicators() {
        String sql = "SELECT * FROM first_indicators WHERE status = 1 ORDER BY sort_order ASC, id ASC";
        List<FirstIndicator> indicators = new ArrayList<>();
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            
            while (rs.next()) {
                indicators.add(mapResultSetToFirstIndicator(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return indicators;
    }
    
    /**
     * 根据ID查询一级指标
     */
    public FirstIndicator findFirstIndicatorById(Integer id) {
        String sql = "SELECT * FROM first_indicators WHERE id = ?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, id);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    return mapResultSetToFirstIndicator(rs);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
    
    /**
     * 添加一级指标
     */
    public boolean insertFirstIndicator(FirstIndicator indicator) {
        String sql = "INSERT INTO first_indicators (indicator_code, indicator_name, description, " +
                    "weight, sort_order, status) VALUES (?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, indicator.getIndicatorCode());
            pstmt.setString(2, indicator.getIndicatorName());
            pstmt.setString(3, indicator.getDescription());
            if (indicator.getWeight() != null) {
                pstmt.setBigDecimal(4, indicator.getWeight());
            } else {
                pstmt.setNull(4, Types.DECIMAL);
            }
            pstmt.setInt(5, indicator.getSortOrder() != null ? indicator.getSortOrder() : 0);
            pstmt.setInt(6, indicator.getStatus() != null ? indicator.getStatus() : 1);
            
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    /**
     * 更新一级指标
     */
    public boolean updateFirstIndicator(FirstIndicator indicator) {
        String sql = "UPDATE first_indicators SET indicator_name = ?, description = ?, " +
                    "weight = ?, sort_order = ?, status = ? WHERE id = ?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, indicator.getIndicatorName());
            pstmt.setString(2, indicator.getDescription());
            if (indicator.getWeight() != null) {
                pstmt.setBigDecimal(3, indicator.getWeight());
            } else {
                pstmt.setNull(3, Types.DECIMAL);
            }
            pstmt.setInt(4, indicator.getSortOrder());
            pstmt.setInt(5, indicator.getStatus());
            pstmt.setInt(6, indicator.getId());
            
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    /**
     * 删除一级指标（逻辑删除）
     */
    public boolean deleteFirstIndicator(Integer id) {
        String sql = "UPDATE first_indicators SET status = 0 WHERE id = ?";
        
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
     * 检查一级指标编号是否存在
     */
    public boolean existsFirstIndicatorCode(String indicatorCode) {
        String sql = "SELECT COUNT(*) FROM first_indicators WHERE indicator_code = ? AND status = 1";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, indicatorCode);
            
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
    
    // ==================== 二级指标相关方法 ====================
    
    /**
     * 查询所有二级指标
     */
    public List<SecondIndicator> findAllSecondIndicators() {
        String sql = "SELECT s.*, f.indicator_name as first_indicator_name " +
                    "FROM second_indicators s " +
                    "LEFT JOIN first_indicators f ON s.first_indicator_id = f.id " +
                    "WHERE s.status = 1 " +
                    "ORDER BY s.first_indicator_id ASC, s.sort_order ASC, s.id ASC";
        List<SecondIndicator> indicators = new ArrayList<>();
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            
            while (rs.next()) {
                indicators.add(mapResultSetToSecondIndicator(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return indicators;
    }
    
    /**
     * 根据一级指标ID查询二级指标
     */
    public List<SecondIndicator> findSecondIndicatorsByFirstId(Integer firstIndicatorId) {
        String sql = "SELECT s.*, f.indicator_name as first_indicator_name " +
                    "FROM second_indicators s " +
                    "LEFT JOIN first_indicators f ON s.first_indicator_id = f.id " +
                    "WHERE s.first_indicator_id = ? AND s.status = 1 " +
                    "ORDER BY s.sort_order ASC, s.id ASC";
        List<SecondIndicator> indicators = new ArrayList<>();
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, firstIndicatorId);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    indicators.add(mapResultSetToSecondIndicator(rs));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return indicators;
    }
    
    /**
     * 根据ID查询二级指标
     */
    public SecondIndicator findSecondIndicatorById(Integer id) {
        String sql = "SELECT s.*, f.indicator_name as first_indicator_name " +
                    "FROM second_indicators s " +
                    "LEFT JOIN first_indicators f ON s.first_indicator_id = f.id " +
                    "WHERE s.id = ?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, id);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    return mapResultSetToSecondIndicator(rs);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
    
    /**
     * 添加二级指标
     */
    public boolean insertSecondIndicator(SecondIndicator indicator) {
        String sql = "INSERT INTO second_indicators (indicator_code, indicator_name, first_indicator_id, " +
                    "description, weight, max_score, sort_order, status) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, indicator.getIndicatorCode());
            pstmt.setString(2, indicator.getIndicatorName());
            pstmt.setInt(3, indicator.getFirstIndicatorId());
            pstmt.setString(4, indicator.getDescription());
            if (indicator.getWeight() != null) {
                pstmt.setBigDecimal(5, indicator.getWeight());
            } else {
                pstmt.setNull(5, Types.DECIMAL);
            }
            if (indicator.getMaxScore() != null) {
                pstmt.setBigDecimal(6, indicator.getMaxScore());
            } else {
                pstmt.setNull(6, Types.DECIMAL);
            }
            pstmt.setInt(7, indicator.getSortOrder() != null ? indicator.getSortOrder() : 0);
            pstmt.setInt(8, indicator.getStatus() != null ? indicator.getStatus() : 1);
            
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    /**
     * 更新二级指标
     */
    public boolean updateSecondIndicator(SecondIndicator indicator) {
        String sql = "UPDATE second_indicators SET indicator_name = ?, first_indicator_id = ?, " +
                    "description = ?, weight = ?, max_score = ?, sort_order = ?, status = ? WHERE id = ?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, indicator.getIndicatorName());
            pstmt.setInt(2, indicator.getFirstIndicatorId());
            pstmt.setString(3, indicator.getDescription());
            if (indicator.getWeight() != null) {
                pstmt.setBigDecimal(4, indicator.getWeight());
            } else {
                pstmt.setNull(4, Types.DECIMAL);
            }
            if (indicator.getMaxScore() != null) {
                pstmt.setBigDecimal(5, indicator.getMaxScore());
            } else {
                pstmt.setNull(5, Types.DECIMAL);
            }
            pstmt.setInt(6, indicator.getSortOrder());
            pstmt.setInt(7, indicator.getStatus());
            pstmt.setInt(8, indicator.getId());
            
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    /**
     * 删除二级指标（逻辑删除）
     */
    public boolean deleteSecondIndicator(Integer id) {
        String sql = "UPDATE second_indicators SET status = 0 WHERE id = ?";
        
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
     * 检查二级指标编号是否存在
     */
    public boolean existsSecondIndicatorCode(String indicatorCode) {
        String sql = "SELECT COUNT(*) FROM second_indicators WHERE indicator_code = ? AND status = 1";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, indicatorCode);
            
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
    
    // ==================== 私有辅助方法 ====================
    
    /**
     * 映射ResultSet到FirstIndicator对象
     */
    private FirstIndicator mapResultSetToFirstIndicator(ResultSet rs) throws SQLException {
        FirstIndicator indicator = new FirstIndicator();
        indicator.setId(rs.getInt("id"));
        indicator.setIndicatorCode(rs.getString("indicator_code"));
        indicator.setIndicatorName(rs.getString("indicator_name"));
        indicator.setDescription(rs.getString("description"));
        indicator.setWeight(rs.getBigDecimal("weight"));
        indicator.setSortOrder(rs.getInt("sort_order"));
        indicator.setStatus(rs.getInt("status"));
        indicator.setCreateTime(rs.getTimestamp("create_time"));
        indicator.setUpdateTime(rs.getTimestamp("update_time"));
        return indicator;
    }
    
    /**
     * 映射ResultSet到SecondIndicator对象
     */
    private SecondIndicator mapResultSetToSecondIndicator(ResultSet rs) throws SQLException {
        SecondIndicator indicator = new SecondIndicator();
        indicator.setId(rs.getInt("id"));
        indicator.setIndicatorCode(rs.getString("indicator_code"));
        indicator.setIndicatorName(rs.getString("indicator_name"));
        indicator.setFirstIndicatorId(rs.getInt("first_indicator_id"));
        indicator.setFirstIndicatorName(rs.getString("first_indicator_name"));
        indicator.setDescription(rs.getString("description"));
        indicator.setWeight(rs.getBigDecimal("weight"));
        indicator.setMaxScore(rs.getBigDecimal("max_score"));
        indicator.setSortOrder(rs.getInt("sort_order"));
        indicator.setStatus(rs.getInt("status"));
        indicator.setCreateTime(rs.getTimestamp("create_time"));
        indicator.setUpdateTime(rs.getTimestamp("update_time"));
        return indicator;
    }
    
    /**
     * 统计所有指标数量（一级+二级）
     */
    public int countAllIndicators() {
        String sql = "SELECT " +
                    "(SELECT COUNT(*) FROM first_indicators WHERE status = 1) + " +
                    "(SELECT COUNT(*) FROM second_indicators WHERE status = 1) as total";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            
            if (rs.next()) {
                return rs.getInt("total");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }
} 