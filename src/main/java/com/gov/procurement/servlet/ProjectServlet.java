package com.gov.procurement.servlet;

import com.gov.procurement.dao.DepartmentDAO;
import com.gov.procurement.dao.ProjectDAO;
import com.gov.procurement.entity.Department;
import com.gov.procurement.entity.Project;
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
 * 项目管理控制器
 */
public class ProjectServlet extends HttpServlet {
    private ProjectDAO projectDAO = new ProjectDAO();
    private DepartmentDAO departmentDAO = new DepartmentDAO();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String pathInfo = request.getPathInfo();
        
        if (pathInfo == null || "/list".equals(pathInfo)) {
            // 显示项目列表
            listProjects(request, response);
        } else if ("/add".equals(pathInfo)) {
            // 显示添加项目页面
            showAddForm(request, response);
        } else if ("/edit".equals(pathInfo)) {
            // 显示编辑项目页面
            showEditForm(request, response);
        } else if ("/delete".equals(pathInfo)) {
            // 删除项目
            deleteProject(request, response);
        } else if ("/view".equals(pathInfo)) {
            // 查看项目详情
            viewProject(request, response);
        } else {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String pathInfo = request.getPathInfo();
        
        if ("/add".equals(pathInfo)) {
            // 添加项目
            addProject(request, response);
        } else if ("/edit".equals(pathInfo)) {
            // 更新项目
            updateProject(request, response);
        } else {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }
    
    /**
     * 显示项目列表
     */
    private void listProjects(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String keyword = request.getParameter("keyword");
        String deptIdStr = request.getParameter("departmentId");
        List<Project> projects;
        
        if (keyword != null && !keyword.trim().isEmpty()) {
            projects = projectDAO.findByKeyword(keyword.trim());
            request.setAttribute("keyword", keyword);
        } else if (deptIdStr != null && !deptIdStr.trim().isEmpty()) {
            try {
                Integer deptId = Integer.parseInt(deptIdStr);
                projects = projectDAO.findByDepartment(deptId);
                request.setAttribute("selectedDepartmentId", deptId);
            } catch (NumberFormatException e) {
                projects = projectDAO.findAll();
            }
        } else {
            projects = projectDAO.findAll();
        }
        
        // 加载部门列表用于筛选
        List<Department> departments = departmentDAO.findAll();
        
        request.setAttribute("projects", projects);
        request.setAttribute("departments", departments);
        
        // 根据当前用户角色跳转到不同页面
        HttpSession session = request.getSession();
        User currentUser = (User) session.getAttribute("currentUser");
        
        if (currentUser != null && "MANAGER".equals(currentUser.getRole())) {
            // 管理方用户跳转到管理方页面
            request.getRequestDispatcher("/manager/project-list.jsp").forward(request, response);
        } else {
            // 系统管理员跳转到管理员页面
            request.getRequestDispatcher("/admin/project-list.jsp").forward(request, response);
        }
    }
    
    /**
     * 显示添加项目表单
     */
    private void showAddForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // 加载部门列表
        List<Department> departments = departmentDAO.findAll();
        request.setAttribute("departments", departments);
        request.getRequestDispatcher("/admin/project-add.jsp").forward(request, response);
    }
    
    /**
     * 显示编辑项目表单
     */
    private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String idStr = request.getParameter("id");
        if (idStr == null || idStr.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/project/list");
            return;
        }
        
        try {
            Integer id = Integer.parseInt(idStr);
            Project project = projectDAO.findById(id);
            if (project == null) {
                response.sendRedirect(request.getContextPath() + "/project/list");
                return;
            }
            
            // 加载部门列表
            List<Department> departments = departmentDAO.findAll();
            request.setAttribute("project", project);
            request.setAttribute("departments", departments);
            request.getRequestDispatcher("/admin/project-edit.jsp").forward(request, response);
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/project/list");
        }
    }
    
    /**
     * 查看项目详情
     */
    private void viewProject(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String idStr = request.getParameter("id");
        if (idStr == null || idStr.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/project/list");
            return;
        }
        
        try {
            Integer id = Integer.parseInt(idStr);
            Project project = projectDAO.findById(id);
            if (project == null) {
                response.sendRedirect(request.getContextPath() + "/project/list");
                return;
            }
            
            request.setAttribute("project", project);
            request.getRequestDispatcher("/admin/project-view.jsp").forward(request, response);
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/project/list");
        }
    }
    
    /**
     * 添加项目
     */
    private void addProject(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String projectCode = request.getParameter("projectCode");
        String projectName = request.getParameter("projectName");
        String projectType = request.getParameter("projectType");
        String departmentIdStr = request.getParameter("departmentId");
        String description = request.getParameter("description");
        String budgetStr = request.getParameter("budget");
        String startDate = request.getParameter("startDate");
        String endDate = request.getParameter("endDate");
        String projectManager = request.getParameter("projectManager");
        String managerPhone = request.getParameter("managerPhone");
        
        // 参数验证
        if (projectCode == null || projectCode.trim().isEmpty() ||
            projectName == null || projectName.trim().isEmpty() ||
            projectType == null || projectType.trim().isEmpty()) {
            
            request.setAttribute("error", "项目编号、项目名称和项目类型不能为空");
            showAddForm(request, response);
            return;
        }
        
        // 检查项目编号是否已存在
        if (projectDAO.existsByCode(projectCode.trim())) {
            request.setAttribute("error", "项目编号已存在");
            showAddForm(request, response);
            return;
        }
        
        // 创建项目对象
        Project project = new Project();
        project.setProjectCode(projectCode.trim());
        project.setProjectName(projectName.trim());
        project.setProjectType(projectType.trim());
        project.setDescription(description != null ? description.trim() : null);
        project.setStartDate(startDate != null ? startDate.trim() : null);
        project.setEndDate(endDate != null ? endDate.trim() : null);
        project.setProjectManager(projectManager != null ? projectManager.trim() : null);
        project.setManagerPhone(managerPhone != null ? managerPhone.trim() : null);
        project.setStatus(1);
        
        // 设置部门ID
        if (departmentIdStr != null && !departmentIdStr.trim().isEmpty()) {
            try {
                project.setDepartmentId(Integer.parseInt(departmentIdStr));
            } catch (NumberFormatException e) {
                // 忽略无效的部门ID
            }
        }
        
        // 设置预算
        if (budgetStr != null && !budgetStr.trim().isEmpty()) {
            try {
                project.setBudget(new BigDecimal(budgetStr));
            } catch (NumberFormatException e) {
                request.setAttribute("error", "预算格式不正确");
                showAddForm(request, response);
                return;
            }
        }
        
        // 保存项目
        if (projectDAO.insert(project)) {
            response.sendRedirect(request.getContextPath() + "/project/list");
        } else {
            request.setAttribute("error", "添加项目失败");
            showAddForm(request, response);
        }
    }
    
    /**
     * 更新项目
     */
    private void updateProject(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String idStr = request.getParameter("id");
        String projectName = request.getParameter("projectName");
        String projectType = request.getParameter("projectType");
        String departmentIdStr = request.getParameter("departmentId");
        String description = request.getParameter("description");
        String budgetStr = request.getParameter("budget");
        String startDate = request.getParameter("startDate");
        String endDate = request.getParameter("endDate");
        String projectManager = request.getParameter("projectManager");
        String managerPhone = request.getParameter("managerPhone");
        String statusStr = request.getParameter("status");
        
        if (idStr == null || idStr.trim().isEmpty() ||
            projectName == null || projectName.trim().isEmpty() ||
            projectType == null || projectType.trim().isEmpty()) {
            
            request.setAttribute("error", "ID、项目名称和项目类型不能为空");
            showEditForm(request, response);
            return;
        }
        
        try {
            Integer id = Integer.parseInt(idStr);
            Project project = projectDAO.findById(id);
            if (project == null) {
                response.sendRedirect(request.getContextPath() + "/project/list");
                return;
            }
            
            // 更新项目信息
            project.setProjectName(projectName.trim());
            project.setProjectType(projectType.trim());
            project.setDescription(description != null ? description.trim() : null);
            project.setStartDate(startDate != null ? startDate.trim() : null);
            project.setEndDate(endDate != null ? endDate.trim() : null);
            project.setProjectManager(projectManager != null ? projectManager.trim() : null);
            project.setManagerPhone(managerPhone != null ? managerPhone.trim() : null);
            project.setStatus(statusStr != null ? Integer.parseInt(statusStr) : 1);
            
            // 设置部门ID
            if (departmentIdStr != null && !departmentIdStr.trim().isEmpty()) {
                project.setDepartmentId(Integer.parseInt(departmentIdStr));
            } else {
                project.setDepartmentId(null);
            }
            
            // 设置预算
            if (budgetStr != null && !budgetStr.trim().isEmpty()) {
                try {
                    project.setBudget(new BigDecimal(budgetStr));
                } catch (NumberFormatException e) {
                    request.setAttribute("error", "预算格式不正确");
                    showEditForm(request, response);
                    return;
                }
            } else {
                project.setBudget(null);
            }
            
            // 更新项目
            if (projectDAO.update(project)) {
                response.sendRedirect(request.getContextPath() + "/project/list");
            } else {
                request.setAttribute("error", "更新项目失败");
                showEditForm(request, response);
            }
        } catch (NumberFormatException e) {
            request.setAttribute("error", "参数格式错误");
            showEditForm(request, response);
        }
    }
    
    /**
     * 删除项目
     */
    private void deleteProject(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String idStr = request.getParameter("id");
        if (idStr == null || idStr.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/project/list");
            return;
        }
        
        try {
            Integer id = Integer.parseInt(idStr);
            projectDAO.delete(id);
        } catch (NumberFormatException e) {
            // 忽略无效ID
        }
        
        response.sendRedirect(request.getContextPath() + "/project/list");
    }
} 