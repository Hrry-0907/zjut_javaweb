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
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.List;

/**
 * 用户管理控制器
 */
public class UserServlet extends HttpServlet {
    private UserDAO userDAO = new UserDAO();
    private DepartmentDAO departmentDAO = new DepartmentDAO();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String pathInfo = request.getPathInfo();
        
        if (pathInfo == null || "/list".equals(pathInfo)) {
            // 显示用户列表
            listUsers(request, response);
        } else if ("/add".equals(pathInfo)) {
            // 显示添加用户页面
            showAddForm(request, response);
        } else if ("/edit".equals(pathInfo)) {
            // 显示编辑用户页面
            showEditForm(request, response);
        } else if ("/delete".equals(pathInfo)) {
            // 删除用户
            deleteUser(request, response);
        } else {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String pathInfo = request.getPathInfo();
        
        if ("/add".equals(pathInfo)) {
            // 添加用户
            addUser(request, response);
        } else if ("/edit".equals(pathInfo)) {
            // 更新用户
            updateUser(request, response);
        } else {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }
    
    /**
     * 显示用户列表
     */
    private void listUsers(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        List<User> users = userDAO.findAll();
        request.setAttribute("users", users);
        
        // 根据当前用户角色跳转到不同页面
        HttpSession session = request.getSession();
        User currentUser = (User) session.getAttribute("currentUser");
        
        if (currentUser != null && "MANAGER".equals(currentUser.getRole())) {
            // 管理方用户跳转到管理方页面
            request.getRequestDispatcher("/manager/user-list.jsp").forward(request, response);
        } else {
            // 系统管理员跳转到管理员页面
            request.getRequestDispatcher("/admin/user-list.jsp").forward(request, response);
        }
    }
    
    /**
     * 显示添加用户表单
     */
    private void showAddForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        List<Department> departments = departmentDAO.findAll();
        request.setAttribute("departments", departments);
        request.getRequestDispatcher("/admin/user-add.jsp").forward(request, response);
    }
    
    /**
     * 显示编辑用户表单
     */
    private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String idStr = request.getParameter("id");
        if (idStr == null || idStr.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/user/list");
            return;
        }
        
        try {
            Integer id = Integer.parseInt(idStr);
            User user = userDAO.findById(id);
            if (user == null) {
                response.sendRedirect(request.getContextPath() + "/user/list");
                return;
            }
            
            List<Department> departments = departmentDAO.findAll();
            request.setAttribute("user", user);
            request.setAttribute("departments", departments);
            request.getRequestDispatcher("/admin/user-edit.jsp").forward(request, response);
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/user/list");
        }
    }
    
    /**
     * 添加用户
     */
    private void addUser(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String realName = request.getParameter("realName");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String role = request.getParameter("role");
        String departmentIdStr = request.getParameter("departmentId");
        
        // 参数验证
        if (username == null || username.trim().isEmpty() ||
            password == null || password.trim().isEmpty() ||
            realName == null || realName.trim().isEmpty() ||
            role == null || role.trim().isEmpty()) {
            
            request.setAttribute("error", "用户名、密码、真实姓名和角色不能为空");
            showAddForm(request, response);
            return;
        }
        
        // 检查用户名是否已存在
        if (userDAO.existsByUsername(username.trim())) {
            request.setAttribute("error", "用户名已存在");
            showAddForm(request, response);
            return;
        }
        
        // 创建用户对象
        User user = new User();
        user.setUsername(username.trim());
        user.setPassword(md5Encrypt(password));
        user.setRealName(realName.trim());
        user.setEmail(email != null ? email.trim() : null);
        user.setPhone(phone != null ? phone.trim() : null);
        user.setRole(role);
        user.setStatus(1);
        
        // 设置部门ID
        if (departmentIdStr != null && !departmentIdStr.trim().isEmpty()) {
            try {
                user.setDepartmentId(Integer.parseInt(departmentIdStr));
            } catch (NumberFormatException e) {
                // 忽略无效的部门ID
            }
        }
        
        // 保存用户
        if (userDAO.insert(user)) {
            response.sendRedirect(request.getContextPath() + "/user/list");
        } else {
            request.setAttribute("error", "添加用户失败");
            showAddForm(request, response);
        }
    }
    
    /**
     * 更新用户
     */
    private void updateUser(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String idStr = request.getParameter("id");
        String realName = request.getParameter("realName");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String role = request.getParameter("role");
        String departmentIdStr = request.getParameter("departmentId");
        String statusStr = request.getParameter("status");
        
        if (idStr == null || idStr.trim().isEmpty() ||
            realName == null || realName.trim().isEmpty() ||
            role == null || role.trim().isEmpty()) {
            
            request.setAttribute("error", "ID、真实姓名和角色不能为空");
            showEditForm(request, response);
            return;
        }
        
        try {
            Integer id = Integer.parseInt(idStr);
            User user = userDAO.findById(id);
            if (user == null) {
                response.sendRedirect(request.getContextPath() + "/user/list");
                return;
            }
            
            // 更新用户信息
            user.setRealName(realName.trim());
            user.setEmail(email != null ? email.trim() : null);
            user.setPhone(phone != null ? phone.trim() : null);
            user.setRole(role);
            user.setStatus(statusStr != null ? Integer.parseInt(statusStr) : 1);
            
            // 设置部门ID
            if (departmentIdStr != null && !departmentIdStr.trim().isEmpty()) {
                user.setDepartmentId(Integer.parseInt(departmentIdStr));
            } else {
                user.setDepartmentId(null);
            }
            
            // 更新用户
            if (userDAO.update(user)) {
                response.sendRedirect(request.getContextPath() + "/user/list");
            } else {
                request.setAttribute("error", "更新用户失败");
                showEditForm(request, response);
            }
        } catch (NumberFormatException e) {
            request.setAttribute("error", "参数格式错误");
            showEditForm(request, response);
        }
    }
    
    /**
     * 删除用户
     */
    private void deleteUser(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String idStr = request.getParameter("id");
        if (idStr == null || idStr.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/user/list");
            return;
        }
        
        try {
            Integer id = Integer.parseInt(idStr);
            userDAO.delete(id);
        } catch (NumberFormatException e) {
            // 忽略无效ID
        }
        
        response.sendRedirect(request.getContextPath() + "/user/list");
    }
    
    /**
     * MD5加密
     */
    private String md5Encrypt(String input) {
        try {
            MessageDigest md = MessageDigest.getInstance("MD5");
            byte[] messageDigest = md.digest(input.getBytes());
            StringBuilder hexString = new StringBuilder();
            
            for (byte b : messageDigest) {
                String hex = Integer.toHexString(0xff & b);
                if (hex.length() == 1) {
                    hexString.append('0');
                }
                hexString.append(hex);
            }
            
            return hexString.toString();
        } catch (NoSuchAlgorithmException e) {
            throw new RuntimeException("MD5加密失败", e);
        }
    }
} 