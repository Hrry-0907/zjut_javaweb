package com.gov.procurement.servlet;

import com.gov.procurement.dao.*;
import com.gov.procurement.entity.User;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

/**
 * 控制台页面控制器
 */
public class DashboardServlet extends HttpServlet {
    
    private UserDAO userDAO = new UserDAO();
    private DepartmentDAO departmentDAO = new DepartmentDAO();
    private ProjectDAO projectDAO = new ProjectDAO();
    private EvaluationTaskDAO evaluationTaskDAO = new EvaluationTaskDAO();
    private EvaluationRecordDAO evaluationRecordDAO = new EvaluationRecordDAO();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User currentUser = (User) session.getAttribute("currentUser");
        
        if (currentUser == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }
        
        String role = currentUser.getRole();
        System.out.println("DashboardServlet: 收到请求");
        System.out.println("DashboardServlet: 用户角色 = " + role);
        
        try {
            if ("ADMIN".equals(role)) {
                // 系统管理员统计数据
                System.out.println("DashboardServlet: 加载管理员统计数据");
                loadAdminStats(request);
                System.out.println("DashboardServlet: 转发到管理员控制台页面");
                request.getRequestDispatcher("/admin/dashboard.jsp").forward(request, response);
            } else if ("MANAGER".equals(role)) {
                // 管理方用户统计数据
                System.out.println("DashboardServlet: 加载管理方用户统计数据");
                loadManagerStats(request);
                System.out.println("DashboardServlet: 转发到管理方控制台页面");
                request.getRequestDispatcher("/manager/dashboard.jsp").forward(request, response);
            } else if ("EVALUATOR".equals(role)) {
                // 评价方用户统计数据
                System.out.println("DashboardServlet: 加载评价方用户统计数据");
                loadEvaluatorStats(request, currentUser);
                System.out.println("DashboardServlet: 转发到评价员控制台页面");
                
                // 使用正确的转发路径，避免被EvaluatorServlet拦截
                String forwardPath = "/evaluator-dashboard.jsp";
                System.out.println("DashboardServlet: 使用转发路径 = " + forwardPath);
                
                try {
                    request.getRequestDispatcher(forwardPath).forward(request, response);
                    System.out.println("DashboardServlet: 转发成功");
                } catch (Exception e) {
                    System.err.println("DashboardServlet: 转发失败 - " + e.getMessage());
                    e.printStackTrace();
                    
                    // 如果转发失败，直接输出HTML内容
                    response.setContentType("text/html;charset=UTF-8");
                    response.getWriter().println("<html><body><h1>评价员控制台</h1><p>欢迎，" + currentUser.getRealName() + "</p></body></html>");
                }
            } else {
                response.sendError(HttpServletResponse.SC_FORBIDDEN, "无效的用户角色");
            }
        } catch (Exception e) {
            System.err.println("DashboardServlet: 处理请求时发生错误 - " + e.getMessage());
            e.printStackTrace();
            request.setAttribute("error", "加载控制台数据失败：" + e.getMessage());
            request.getRequestDispatcher("/error/500.jsp").forward(request, response);
        }
    }
    
    /**
     * 加载管理员统计数据
     */
    private void loadAdminStats(HttpServletRequest request) {
        try {
            int totalUsers = userDAO.countAll();
            int totalDepartments = departmentDAO.countAll();
            int totalProjects = projectDAO.countAll();
            int totalTasks = evaluationTaskDAO.countAll();
            
            request.setAttribute("totalUsers", totalUsers);
            request.setAttribute("totalDepartments", totalDepartments);
            request.setAttribute("totalProjects", totalProjects);
            request.setAttribute("totalTasks", totalTasks);
            
            System.out.println("管理员统计数据加载完成: 用户=" + totalUsers + ", 部门=" + totalDepartments + 
                             ", 项目=" + totalProjects + ", 任务=" + totalTasks);
        } catch (Exception e) {
            System.err.println("加载管理员统计数据失败: " + e.getMessage());
            e.printStackTrace();
        }
    }
    
    /**
     * 加载管理方用户统计数据
     */
    private void loadManagerStats(HttpServletRequest request) {
        try {
            int totalUsers = userDAO.countAll();
            int totalDepartments = departmentDAO.countAll();
            int totalProjects = projectDAO.countAll();
            int totalTasks = evaluationTaskDAO.countAll();
            
            request.setAttribute("totalUsers", totalUsers);
            request.setAttribute("totalDepartments", totalDepartments);
            request.setAttribute("totalProjects", totalProjects);
            request.setAttribute("totalTasks", totalTasks);
            
            System.out.println("管理方统计数据加载完成: 用户=" + totalUsers + ", 部门=" + totalDepartments + 
                             ", 项目=" + totalProjects + ", 任务=" + totalTasks);
        } catch (Exception e) {
            System.err.println("加载管理方统计数据失败: " + e.getMessage());
            e.printStackTrace();
        }
    }
    
    /**
     * 加载评价方用户统计数据
     */
    private void loadEvaluatorStats(HttpServletRequest request, User currentUser) {
        try {
            // 获取所有评价任务
            int totalTasks = evaluationTaskDAO.countAll();
            
            // 获取当前用户的评价记录数量
            int completedEvaluations = evaluationRecordDAO.countByEvaluatorId(currentUser.getId());
            
            // 计算待评价任务数量（总任务数 - 已评价数量）
            int pendingTasks = Math.max(0, totalTasks - completedEvaluations);
            
            // 进行中的任务（这里简化处理，假设为0）
            int inProgressTasks = 0;
            
            // 计算完成率
            double completionRate = totalTasks > 0 ? (completedEvaluations * 100.0 / totalTasks) : 0;
            
            request.setAttribute("pendingTasks", pendingTasks);
            request.setAttribute("inProgressTasks", inProgressTasks);
            request.setAttribute("completedTasks", completedEvaluations);
            request.setAttribute("completionRate", String.format("%.1f", completionRate));
            
            System.out.println("评价员统计数据加载完成: 待评价=" + pendingTasks + 
                             ", 进行中=" + inProgressTasks + ", 已完成=" + completedEvaluations);
        } catch (Exception e) {
            System.err.println("加载评价员统计数据失败: " + e.getMessage());
            e.printStackTrace();
            
            // 设置默认值
            request.setAttribute("pendingTasks", 0);
            request.setAttribute("inProgressTasks", 0);
            request.setAttribute("completedTasks", 0);
            request.setAttribute("completionRate", "0.0");
        }
    }
} 