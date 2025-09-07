package com.gov.procurement.servlet;

import com.gov.procurement.dao.DepartmentDAO;
import com.gov.procurement.dao.UserDAO;
import com.gov.procurement.entity.Department;
import com.gov.procurement.entity.User;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

/**
 * 部门管理控制器
 */
public class DepartmentServlet extends HttpServlet {
    private DepartmentDAO departmentDAO = new DepartmentDAO();
    private UserDAO userDAO = new UserDAO();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String pathInfo = request.getPathInfo();
        
        if (pathInfo == null || "/list".equals(pathInfo)) {
            // 显示部门列表
            listDepartments(request, response);
        } else if ("/add".equals(pathInfo)) {
            // 显示添加部门页面
            showAddForm(request, response);
        } else if ("/edit".equals(pathInfo)) {
            // 显示编辑部门页面
            showEditForm(request, response);
        } else if ("/delete".equals(pathInfo)) {
            // 删除部门
            deleteDepartment(request, response);
        } else if ("/users".equals(pathInfo)) {
            // 查看部门用户
            viewDepartmentUsers(request, response);
        } else {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String pathInfo = request.getPathInfo();
        
        if ("/add".equals(pathInfo)) {
            // 添加部门
            addDepartment(request, response);
        } else if ("/edit".equals(pathInfo)) {
            // 更新部门
            updateDepartment(request, response);
        } else {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }
    
    /**
     * 显示部门列表
     */
    private void listDepartments(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String keyword = request.getParameter("keyword");
        List<Department> departments;
        
        if (keyword != null && !keyword.trim().isEmpty()) {
            departments = departmentDAO.findByKeyword(keyword.trim());
            request.setAttribute("keyword", keyword);
        } else {
            departments = departmentDAO.findAll();
        }
        
        request.setAttribute("departments", departments);
        
        // 根据当前用户角色跳转到不同页面
        HttpSession session = request.getSession();
        User currentUser = (User) session.getAttribute("currentUser");
        
        if (currentUser != null && "MANAGER".equals(currentUser.getRole())) {
            // 管理方用户跳转到管理方页面
            request.getRequestDispatcher("/manager/department-list.jsp").forward(request, response);
        } else {
            // 系统管理员跳转到管理员页面
            request.getRequestDispatcher("/admin/department-list.jsp").forward(request, response);
        }
    }
    
    /**
     * 显示添加部门表单
     */
    private void showAddForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.getRequestDispatcher("/admin/department-add.jsp").forward(request, response);
    }
    
    /**
     * 显示编辑部门表单
     */
    private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String idStr = request.getParameter("id");
        if (idStr == null || idStr.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/department/list");
            return;
        }
        
        try {
            Integer id = Integer.parseInt(idStr);
            Department department = departmentDAO.findById(id);
            if (department == null) {
                response.sendRedirect(request.getContextPath() + "/department/list");
                return;
            }
            
            request.setAttribute("department", department);
            request.getRequestDispatcher("/admin/department-edit.jsp").forward(request, response);
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/department/list");
        }
    }
    
    /**
     * 查看部门用户
     */
    private void viewDepartmentUsers(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String idStr = request.getParameter("id");
        if (idStr == null || idStr.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/department/list");
            return;
        }
        
        try {
            Integer id = Integer.parseInt(idStr);
            Department department = departmentDAO.findById(id);
            if (department == null) {
                response.sendRedirect(request.getContextPath() + "/department/list");
                return;
            }
            
            request.setAttribute("department", department);
            request.setAttribute("users", userDAO.findByDepartment(id));
            request.getRequestDispatcher("/admin/department-users.jsp").forward(request, response);
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/department/list");
        }
    }
    
    /**
     * 添加部门
     */
    private void addDepartment(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String deptCode = request.getParameter("deptCode");
        String deptName = request.getParameter("deptName");
        String description = request.getParameter("description");
        String leaderName = request.getParameter("leaderName");
        String leaderPhone = request.getParameter("leaderPhone");
        
        // 参数验证
        if (deptCode == null || deptCode.trim().isEmpty() ||
            deptName == null || deptName.trim().isEmpty()) {
            
            request.setAttribute("error", "部门编号和部门名称不能为空");
            showAddForm(request, response);
            return;
        }
        
        // 检查部门编号是否已存在
        if (departmentDAO.existsByCode(deptCode.trim())) {
            request.setAttribute("error", "部门编号已存在");
            showAddForm(request, response);
            return;
        }
        
        // 创建部门对象
        Department department = new Department();
        department.setDeptCode(deptCode.trim());
        department.setDeptName(deptName.trim());
        department.setDescription(description != null ? description.trim() : null);
        department.setLeaderName(leaderName != null ? leaderName.trim() : null);
        department.setLeaderPhone(leaderPhone != null ? leaderPhone.trim() : null);
        department.setStatus(1);
        
        // 保存部门
        if (departmentDAO.insert(department)) {
            response.sendRedirect(request.getContextPath() + "/department/list");
        } else {
            request.setAttribute("error", "添加部门失败");
            showAddForm(request, response);
        }
    }
    
    /**
     * 更新部门
     */
    private void updateDepartment(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String idStr = request.getParameter("id");
        String deptName = request.getParameter("deptName");
        String description = request.getParameter("description");
        String leaderName = request.getParameter("leaderName");
        String leaderPhone = request.getParameter("leaderPhone");
        String statusStr = request.getParameter("status");
        
        if (idStr == null || idStr.trim().isEmpty() ||
            deptName == null || deptName.trim().isEmpty()) {
            
            request.setAttribute("error", "ID和部门名称不能为空");
            showEditForm(request, response);
            return;
        }
        
        try {
            Integer id = Integer.parseInt(idStr);
            Department department = departmentDAO.findById(id);
            if (department == null) {
                response.sendRedirect(request.getContextPath() + "/department/list");
                return;
            }
            
            // 更新部门信息
            department.setDeptName(deptName.trim());
            department.setDescription(description != null ? description.trim() : null);
            department.setLeaderName(leaderName != null ? leaderName.trim() : null);
            department.setLeaderPhone(leaderPhone != null ? leaderPhone.trim() : null);
            department.setStatus(statusStr != null ? Integer.parseInt(statusStr) : 1);
            
            // 更新部门
            if (departmentDAO.update(department)) {
                response.sendRedirect(request.getContextPath() + "/department/list");
            } else {
                request.setAttribute("error", "更新部门失败");
                showEditForm(request, response);
            }
        } catch (NumberFormatException e) {
            request.setAttribute("error", "参数格式错误");
            showEditForm(request, response);
        }
    }
    
    /**
     * 删除部门
     */
    private void deleteDepartment(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String idStr = request.getParameter("id");
        if (idStr == null || idStr.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/department/list");
            return;
        }
        
        try {
            Integer id = Integer.parseInt(idStr);
            
            // 检查部门是否有关联用户
            if (departmentDAO.hasUsers(id)) {
                request.setAttribute("error", "该部门下还有用户，无法删除");
                listDepartments(request, response);
                return;
            }
            
            departmentDAO.delete(id);
        } catch (NumberFormatException e) {
            // 忽略无效ID
        }
        
        response.sendRedirect(request.getContextPath() + "/department/list");
    }
} 