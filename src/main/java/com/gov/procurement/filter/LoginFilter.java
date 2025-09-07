package com.gov.procurement.filter;

import com.gov.procurement.entity.User;

import javax.servlet.*;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

/**
 * 登录验证过滤器
 */
public class LoginFilter implements Filter {
    
    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
        // 初始化
    }
    
    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        
        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;
        
        // 获取请求URI
        String uri = httpRequest.getRequestURI();
        String contextPath = httpRequest.getContextPath();
        
        // 添加调试日志
        System.out.println("=== LoginFilter 处理请求 ===");
        System.out.println("请求URI: " + uri);
        System.out.println("上下文路径: " + contextPath);
        
        // 排除不需要登录验证的路径
        if (uri.endsWith("/login") || uri.endsWith("/login.jsp") || 
            uri.endsWith(".css") || uri.endsWith(".js") || uri.endsWith(".png") || 
            uri.endsWith(".jpg") || uri.endsWith(".gif") || uri.endsWith(".ico") ||
            uri.contains("/evaluator-test/")) {
            System.out.println("跳过登录验证: " + uri);
            chain.doFilter(request, response);
            return;
        }
        
        // 检查用户是否已登录
        HttpSession session = httpRequest.getSession(false);
        User currentUser = null;
        if (session != null) {
            currentUser = (User) session.getAttribute("currentUser");
        }
        
        if (currentUser == null) {
            System.err.println("用户未登录，重定向到登录页面: " + uri);
            // 用户未登录，重定向到登录页面
            httpResponse.sendRedirect(contextPath + "/login.jsp");
            return;
        }
        
        // 检查用户权限
        String userRole = currentUser.getRole();
        System.out.println("用户角色: " + userRole + ", 用户: " + currentUser.getRealName());
        
        // 管理员页面权限控制
        if (uri.contains("/admin/") && !"ADMIN".equals(userRole)) {
            System.err.println("访问admin页面权限不足: " + userRole);
            httpResponse.sendError(HttpServletResponse.SC_FORBIDDEN, "权限不足");
            return;
        }
        
        // 管理方用户页面权限控制
        if (uri.contains("/manager/") && !"MANAGER".equals(userRole) && !"ADMIN".equals(userRole)) {
            System.err.println("访问manager页面权限不足: " + userRole);
            httpResponse.sendError(HttpServletResponse.SC_FORBIDDEN, "权限不足");
            return;
        }
        
        // 评价方用户页面权限控制
        if (uri.contains("/evaluator/") && !"EVALUATOR".equals(userRole)) {
            System.err.println("访问evaluator页面权限不足: 当前角色=" + userRole + ", 需要角色=EVALUATOR");
            httpResponse.sendError(HttpServletResponse.SC_FORBIDDEN, "权限不足，您的角色是: " + userRole);
            return;
        }
        
        // 用户管理权限控制：只有管理员和管理方用户可以访问
        if (uri.contains("/user/") && !"ADMIN".equals(userRole) && !"MANAGER".equals(userRole)) {
            System.err.println("访问user页面权限不足: " + userRole);
            httpResponse.sendError(HttpServletResponse.SC_FORBIDDEN, "权限不足");
            return;
        }
        
        // 部门管理权限控制：只有管理员和管理方用户可以访问
        if (uri.contains("/department/") && !"ADMIN".equals(userRole) && !"MANAGER".equals(userRole)) {
            System.err.println("访问department页面权限不足: " + userRole);
            httpResponse.sendError(HttpServletResponse.SC_FORBIDDEN, "权限不足");
            return;
        }
        
        // 项目管理权限控制：只有管理员和管理方用户可以访问
        if (uri.contains("/project/") && !"ADMIN".equals(userRole) && !"MANAGER".equals(userRole)) {
            System.err.println("访问project页面权限不足: " + userRole);
            httpResponse.sendError(HttpServletResponse.SC_FORBIDDEN, "权限不足");
            return;
        }
        
        // 指标管理权限控制：只有管理员和管理方用户可以访问
        if (uri.contains("/indicator/") && !"ADMIN".equals(userRole) && !"MANAGER".equals(userRole)) {
            System.err.println("访问indicator页面权限不足: " + userRole);
            httpResponse.sendError(HttpServletResponse.SC_FORBIDDEN, "权限不足");
            return;
        }
        
        // 评价管理权限控制：只有管理员和管理方用户可以访问
        if (uri.contains("/evaluation/") && !"ADMIN".equals(userRole) && !"MANAGER".equals(userRole)) {
            System.err.println("访问evaluation页面权限不足: " + userRole);
            httpResponse.sendError(HttpServletResponse.SC_FORBIDDEN, "权限不足");
            return;
        }
        
        System.out.println("权限验证通过，继续处理请求: " + uri);
        // 继续执行
        chain.doFilter(request, response);
    }
    
    @Override
    public void destroy() {
        // 清理资源
    }
} 