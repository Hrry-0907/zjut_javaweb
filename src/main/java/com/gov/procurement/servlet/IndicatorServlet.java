package com.gov.procurement.servlet;

import com.gov.procurement.dao.IndicatorDAO;
import com.gov.procurement.entity.FirstIndicator;
import com.gov.procurement.entity.SecondIndicator;
import com.gov.procurement.entity.User;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.math.BigDecimal;
import java.util.List;

/**
 * 指标管理控制器
 */
public class IndicatorServlet extends HttpServlet {
    private IndicatorDAO indicatorDAO = new IndicatorDAO();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String pathInfo = request.getPathInfo();
        
        if (pathInfo == null || "/list".equals(pathInfo)) {
            // 显示指标列表
            listIndicators(request, response);
        } else if ("/first/add".equals(pathInfo)) {
            // 显示添加一级指标页面
            showAddFirstIndicatorForm(request, response);
        } else if ("/first/edit".equals(pathInfo)) {
            // 显示编辑一级指标页面
            showEditFirstIndicatorForm(request, response);
        } else if ("/first/delete".equals(pathInfo)) {
            // 删除一级指标
            deleteFirstIndicator(request, response);
        } else if ("/second/add".equals(pathInfo)) {
            // 显示添加二级指标页面
            showAddSecondIndicatorForm(request, response);
        } else if ("/second/edit".equals(pathInfo)) {
            // 显示编辑二级指标页面
            showEditSecondIndicatorForm(request, response);
        } else if ("/second/delete".equals(pathInfo)) {
            // 删除二级指标
            deleteSecondIndicator(request, response);
        } else if ("/second/list".equals(pathInfo)) {
            // 查看某一级指标下的二级指标
            listSecondIndicators(request, response);
        } else {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String pathInfo = request.getPathInfo();
        
        if ("/first/add".equals(pathInfo)) {
            // 添加一级指标
            addFirstIndicator(request, response);
        } else if ("/first/edit".equals(pathInfo)) {
            // 更新一级指标
            updateFirstIndicator(request, response);
        } else if ("/second/add".equals(pathInfo)) {
            // 添加二级指标
            addSecondIndicator(request, response);
        } else if ("/second/edit".equals(pathInfo)) {
            // 更新二级指标
            updateSecondIndicator(request, response);
        } else {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }
    
    /**
     * 显示指标列表
     */
    private void listIndicators(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        List<FirstIndicator> firstIndicators = indicatorDAO.findAllFirstIndicators();
        List<SecondIndicator> secondIndicators = indicatorDAO.findAllSecondIndicators();
        
        request.setAttribute("firstIndicators", firstIndicators);
        request.setAttribute("secondIndicators", secondIndicators);
        
        // 根据当前用户角色跳转到不同页面
        HttpSession session = request.getSession();
        User currentUser = (User) session.getAttribute("currentUser");
        
        if (currentUser != null && "MANAGER".equals(currentUser.getRole())) {
            // 管理方用户跳转到管理方页面
            request.getRequestDispatcher("/manager/indicator-list.jsp").forward(request, response);
        } else {
            // 系统管理员跳转到管理员页面
            request.getRequestDispatcher("/admin/indicator-list.jsp").forward(request, response);
        }
    }
    
    /**
     * 显示某一级指标下的二级指标
     */
    private void listSecondIndicators(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String firstIdStr = request.getParameter("firstId");
        if (firstIdStr == null || firstIdStr.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/indicator/list");
            return;
        }
        
        try {
            Integer firstId = Integer.parseInt(firstIdStr);
            FirstIndicator firstIndicator = indicatorDAO.findFirstIndicatorById(firstId);
            List<SecondIndicator> secondIndicators = indicatorDAO.findSecondIndicatorsByFirstId(firstId);
            
            request.setAttribute("firstIndicator", firstIndicator);
            request.setAttribute("secondIndicators", secondIndicators);
            request.getRequestDispatcher("/admin/second-indicator-list.jsp").forward(request, response);
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/indicator/list");
        }
    }
    
    /**
     * 显示添加一级指标表单
     */
    private void showAddFirstIndicatorForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/admin/first-indicator-add.jsp").forward(request, response);
    }
    
    /**
     * 显示编辑一级指标表单
     */
    private void showEditFirstIndicatorForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String idStr = request.getParameter("id");
        if (idStr == null || idStr.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/indicator/list");
            return;
        }
        
        try {
            Integer id = Integer.parseInt(idStr);
            FirstIndicator indicator = indicatorDAO.findFirstIndicatorById(id);
            if (indicator == null) {
                response.sendRedirect(request.getContextPath() + "/indicator/list");
                return;
            }
            
            request.setAttribute("indicator", indicator);
            request.getRequestDispatcher("/admin/first-indicator-edit.jsp").forward(request, response);
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/indicator/list");
        }
    }
    
    /**
     * 显示添加二级指标表单
     */
    private void showAddSecondIndicatorForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        List<FirstIndicator> firstIndicators = indicatorDAO.findAllFirstIndicators();
        request.setAttribute("firstIndicators", firstIndicators);
        
        // 如果指定了一级指标ID，则预选
        String firstIdStr = request.getParameter("firstId");
        if (firstIdStr != null && !firstIdStr.trim().isEmpty()) {
            try {
                Integer firstId = Integer.parseInt(firstIdStr);
                request.setAttribute("selectedFirstId", firstId);
            } catch (NumberFormatException e) {
                // 忽略无效ID
            }
        }
        
        request.getRequestDispatcher("/admin/second-indicator-add.jsp").forward(request, response);
    }
    
    /**
     * 显示编辑二级指标表单
     */
    private void showEditSecondIndicatorForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String idStr = request.getParameter("id");
        if (idStr == null || idStr.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/indicator/list");
            return;
        }
        
        try {
            Integer id = Integer.parseInt(idStr);
            SecondIndicator indicator = indicatorDAO.findSecondIndicatorById(id);
            if (indicator == null) {
                response.sendRedirect(request.getContextPath() + "/indicator/list");
                return;
            }
            
            List<FirstIndicator> firstIndicators = indicatorDAO.findAllFirstIndicators();
            request.setAttribute("indicator", indicator);
            request.setAttribute("firstIndicators", firstIndicators);
            request.getRequestDispatcher("/admin/second-indicator-edit.jsp").forward(request, response);
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/indicator/list");
        }
    }
    
    /**
     * 添加一级指标
     */
    private void addFirstIndicator(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String indicatorCode = request.getParameter("indicatorCode");
        String indicatorName = request.getParameter("indicatorName");
        String description = request.getParameter("description");
        String weightStr = request.getParameter("weight");
        String sortOrderStr = request.getParameter("sortOrder");
        
        // 参数验证
        if (indicatorCode == null || indicatorCode.trim().isEmpty() ||
            indicatorName == null || indicatorName.trim().isEmpty()) {
            
            request.setAttribute("error", "指标编号和指标名称不能为空");
            showAddFirstIndicatorForm(request, response);
            return;
        }
        
        // 检查指标编号是否已存在
        if (indicatorDAO.existsFirstIndicatorCode(indicatorCode.trim())) {
            request.setAttribute("error", "指标编号已存在");
            showAddFirstIndicatorForm(request, response);
            return;
        }
        
        // 创建指标对象
        FirstIndicator indicator = new FirstIndicator();
        indicator.setIndicatorCode(indicatorCode.trim());
        indicator.setIndicatorName(indicatorName.trim());
        indicator.setDescription(description != null ? description.trim() : null);
        indicator.setStatus(1);
        
        // 设置权重
        if (weightStr != null && !weightStr.trim().isEmpty()) {
            try {
                indicator.setWeight(new BigDecimal(weightStr));
            } catch (NumberFormatException e) {
                request.setAttribute("error", "权重格式不正确");
                showAddFirstIndicatorForm(request, response);
                return;
            }
        }
        
        // 设置排序
        if (sortOrderStr != null && !sortOrderStr.trim().isEmpty()) {
            try {
                indicator.setSortOrder(Integer.parseInt(sortOrderStr));
            } catch (NumberFormatException e) {
                indicator.setSortOrder(0);
            }
        } else {
            indicator.setSortOrder(0);
        }
        
        // 保存指标
        if (indicatorDAO.insertFirstIndicator(indicator)) {
            response.sendRedirect(request.getContextPath() + "/indicator/list");
        } else {
            request.setAttribute("error", "添加指标失败");
            showAddFirstIndicatorForm(request, response);
        }
    }
    
    /**
     * 更新一级指标
     */
    private void updateFirstIndicator(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String idStr = request.getParameter("id");
        String indicatorName = request.getParameter("indicatorName");
        String description = request.getParameter("description");
        String weightStr = request.getParameter("weight");
        String sortOrderStr = request.getParameter("sortOrder");
        String statusStr = request.getParameter("status");
        
        if (idStr == null || idStr.trim().isEmpty() ||
            indicatorName == null || indicatorName.trim().isEmpty()) {
            
            request.setAttribute("error", "ID和指标名称不能为空");
            showEditFirstIndicatorForm(request, response);
            return;
        }
        
        try {
            Integer id = Integer.parseInt(idStr);
            FirstIndicator indicator = indicatorDAO.findFirstIndicatorById(id);
            if (indicator == null) {
                response.sendRedirect(request.getContextPath() + "/indicator/list");
                return;
            }
            
            // 更新指标信息
            indicator.setIndicatorName(indicatorName.trim());
            indicator.setDescription(description != null ? description.trim() : null);
            indicator.setStatus(statusStr != null ? Integer.parseInt(statusStr) : 1);
            
            // 设置权重
            if (weightStr != null && !weightStr.trim().isEmpty()) {
                try {
                    indicator.setWeight(new BigDecimal(weightStr));
                } catch (NumberFormatException e) {
                    request.setAttribute("error", "权重格式不正确");
                    showEditFirstIndicatorForm(request, response);
                    return;
                }
            } else {
                indicator.setWeight(null);
            }
            
            // 设置排序
            if (sortOrderStr != null && !sortOrderStr.trim().isEmpty()) {
                try {
                    indicator.setSortOrder(Integer.parseInt(sortOrderStr));
                } catch (NumberFormatException e) {
                    indicator.setSortOrder(0);
                }
            } else {
                indicator.setSortOrder(0);
            }
            
            // 更新指标
            if (indicatorDAO.updateFirstIndicator(indicator)) {
                response.sendRedirect(request.getContextPath() + "/indicator/list");
            } else {
                request.setAttribute("error", "更新指标失败");
                showEditFirstIndicatorForm(request, response);
            }
        } catch (NumberFormatException e) {
            request.setAttribute("error", "参数格式错误");
            showEditFirstIndicatorForm(request, response);
        }
    }
    
    /**
     * 删除一级指标
     */
    private void deleteFirstIndicator(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String idStr = request.getParameter("id");
        if (idStr == null || idStr.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/indicator/list");
            return;
        }
        
        try {
            Integer id = Integer.parseInt(idStr);
            indicatorDAO.deleteFirstIndicator(id);
        } catch (NumberFormatException e) {
            // 忽略无效ID
        }
        
        response.sendRedirect(request.getContextPath() + "/indicator/list");
    }
    
    /**
     * 添加二级指标
     */
    private void addSecondIndicator(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String indicatorCode = request.getParameter("indicatorCode");
        String indicatorName = request.getParameter("indicatorName");
        String firstIndicatorIdStr = request.getParameter("firstIndicatorId");
        String description = request.getParameter("description");
        String weightStr = request.getParameter("weight");
        String maxScoreStr = request.getParameter("maxScore");
        String sortOrderStr = request.getParameter("sortOrder");
        
        // 参数验证
        if (indicatorCode == null || indicatorCode.trim().isEmpty() ||
            indicatorName == null || indicatorName.trim().isEmpty() ||
            firstIndicatorIdStr == null || firstIndicatorIdStr.trim().isEmpty()) {
            
            request.setAttribute("error", "指标编号、指标名称和所属一级指标不能为空");
            showAddSecondIndicatorForm(request, response);
            return;
        }
        
        // 检查指标编号是否已存在
        if (indicatorDAO.existsSecondIndicatorCode(indicatorCode.trim())) {
            request.setAttribute("error", "指标编号已存在");
            showAddSecondIndicatorForm(request, response);
            return;
        }
        
        try {
            // 创建指标对象
            SecondIndicator indicator = new SecondIndicator();
            indicator.setIndicatorCode(indicatorCode.trim());
            indicator.setIndicatorName(indicatorName.trim());
            indicator.setFirstIndicatorId(Integer.parseInt(firstIndicatorIdStr));
            indicator.setDescription(description != null ? description.trim() : null);
            indicator.setStatus(1);
            
            // 设置权重
            if (weightStr != null && !weightStr.trim().isEmpty()) {
                try {
                    indicator.setWeight(new BigDecimal(weightStr));
                } catch (NumberFormatException e) {
                    request.setAttribute("error", "权重格式不正确");
                    showAddSecondIndicatorForm(request, response);
                    return;
                }
            }
            
            // 设置满分
            if (maxScoreStr != null && !maxScoreStr.trim().isEmpty()) {
                try {
                    indicator.setMaxScore(new BigDecimal(maxScoreStr));
                } catch (NumberFormatException e) {
                    request.setAttribute("error", "满分格式不正确");
                    showAddSecondIndicatorForm(request, response);
                    return;
                }
            }
            
            // 设置排序
            if (sortOrderStr != null && !sortOrderStr.trim().isEmpty()) {
                try {
                    indicator.setSortOrder(Integer.parseInt(sortOrderStr));
                } catch (NumberFormatException e) {
                    indicator.setSortOrder(0);
                }
            } else {
                indicator.setSortOrder(0);
            }
            
            // 保存指标
            if (indicatorDAO.insertSecondIndicator(indicator)) {
                response.sendRedirect(request.getContextPath() + "/indicator/list");
            } else {
                request.setAttribute("error", "添加指标失败");
                showAddSecondIndicatorForm(request, response);
            }
        } catch (NumberFormatException e) {
            request.setAttribute("error", "参数格式错误");
            showAddSecondIndicatorForm(request, response);
        }
    }
    
    /**
     * 更新二级指标
     */
    private void updateSecondIndicator(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String idStr = request.getParameter("id");
        String indicatorName = request.getParameter("indicatorName");
        String firstIndicatorIdStr = request.getParameter("firstIndicatorId");
        String description = request.getParameter("description");
        String weightStr = request.getParameter("weight");
        String maxScoreStr = request.getParameter("maxScore");
        String sortOrderStr = request.getParameter("sortOrder");
        String statusStr = request.getParameter("status");
        
        if (idStr == null || idStr.trim().isEmpty() ||
            indicatorName == null || indicatorName.trim().isEmpty() ||
            firstIndicatorIdStr == null || firstIndicatorIdStr.trim().isEmpty()) {
            
            request.setAttribute("error", "ID、指标名称和所属一级指标不能为空");
            showEditSecondIndicatorForm(request, response);
            return;
        }
        
        try {
            Integer id = Integer.parseInt(idStr);
            SecondIndicator indicator = indicatorDAO.findSecondIndicatorById(id);
            if (indicator == null) {
                response.sendRedirect(request.getContextPath() + "/indicator/list");
                return;
            }
            
            // 更新指标信息
            indicator.setIndicatorName(indicatorName.trim());
            indicator.setFirstIndicatorId(Integer.parseInt(firstIndicatorIdStr));
            indicator.setDescription(description != null ? description.trim() : null);
            indicator.setStatus(statusStr != null ? Integer.parseInt(statusStr) : 1);
            
            // 设置权重
            if (weightStr != null && !weightStr.trim().isEmpty()) {
                try {
                    indicator.setWeight(new BigDecimal(weightStr));
                } catch (NumberFormatException e) {
                    request.setAttribute("error", "权重格式不正确");
                    showEditSecondIndicatorForm(request, response);
                    return;
                }
            } else {
                indicator.setWeight(null);
            }
            
            // 设置满分
            if (maxScoreStr != null && !maxScoreStr.trim().isEmpty()) {
                try {
                    indicator.setMaxScore(new BigDecimal(maxScoreStr));
                } catch (NumberFormatException e) {
                    request.setAttribute("error", "满分格式不正确");
                    showEditSecondIndicatorForm(request, response);
                    return;
                }
            } else {
                indicator.setMaxScore(null);
            }
            
            // 设置排序
            if (sortOrderStr != null && !sortOrderStr.trim().isEmpty()) {
                try {
                    indicator.setSortOrder(Integer.parseInt(sortOrderStr));
                } catch (NumberFormatException e) {
                    indicator.setSortOrder(0);
                }
            } else {
                indicator.setSortOrder(0);
            }
            
            // 更新指标
            if (indicatorDAO.updateSecondIndicator(indicator)) {
                response.sendRedirect(request.getContextPath() + "/indicator/list");
            } else {
                request.setAttribute("error", "更新指标失败");
                showEditSecondIndicatorForm(request, response);
            }
        } catch (NumberFormatException e) {
            request.setAttribute("error", "参数格式错误");
            showEditSecondIndicatorForm(request, response);
        }
    }
    
    /**
     * 删除二级指标
     */
    private void deleteSecondIndicator(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String idStr = request.getParameter("id");
        if (idStr == null || idStr.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/indicator/list");
            return;
        }
        
        try {
            Integer id = Integer.parseInt(idStr);
            indicatorDAO.deleteSecondIndicator(id);
        } catch (NumberFormatException e) {
            // 忽略无效ID
        }
        
        response.sendRedirect(request.getContextPath() + "/indicator/list");
    }
} 