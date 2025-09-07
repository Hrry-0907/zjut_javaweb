package com.gov.procurement.servlet;

import com.gov.procurement.dao.EvaluationTaskDAO;
import com.gov.procurement.dao.EvaluationRecordDAO;
import com.gov.procurement.dao.ProjectDAO;
import com.gov.procurement.entity.EvaluationTask;
import com.gov.procurement.entity.EvaluationRecord;
import com.gov.procurement.entity.User;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import java.util.stream.Collectors;

/**
 * 评价员功能控制器
 */
public class EvaluatorServlet extends HttpServlet {
    
    private EvaluationTaskDAO evaluationTaskDAO = new EvaluationTaskDAO();
    private EvaluationRecordDAO evaluationRecordDAO = new EvaluationRecordDAO();
    private ProjectDAO projectDAO = new ProjectDAO();
    
    @Override
    public void init() throws ServletException {
        super.init();
        System.out.println("EvaluatorServlet: 初始化完成");
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        System.out.println("=== EvaluatorServlet GET 请求开始 ===");
        
        String requestURI = request.getRequestURI();
        String contextPath = request.getContextPath();
        String pathInfo = request.getPathInfo();
        
        System.out.println("请求URI: " + requestURI);
        System.out.println("上下文路径: " + contextPath);
        System.out.println("路径信息: " + pathInfo);
        
        // 检查用户会话
        HttpSession session = request.getSession(false);
        if (session == null) {
            System.err.println("EvaluatorServlet: Session为空，重定向到登录页面");
            response.sendRedirect(contextPath + "/login.jsp");
            return;
        }
        
        User currentUser = (User) session.getAttribute("currentUser");
        if (currentUser == null) {
            System.err.println("EvaluatorServlet: 用户对象为空，重定向到登录页面");
            response.sendRedirect(contextPath + "/login.jsp");
            return;
        }
        
        System.out.println("当前用户: " + currentUser.getRealName() + ", 角色: " + currentUser.getRole());
        
        try {
            // 根据请求URI确定处理方式
            String uri = requestURI.substring(contextPath.length()); // 移除上下文路径
            System.out.println("处理的URI: " + uri);
            
            if (uri.equals("/evaluator/tasks") || uri.startsWith("/evaluator/tasks/")) {
                System.out.println("处理任务列表请求");
                handleTasksList(request, response);
            } else if (uri.equals("/evaluator/task-detail")) {
                System.out.println("处理任务详情请求");
                handleTaskDetail(request, response);
            } else if (uri.equals("/evaluator/start-evaluation")) {
                System.out.println("处理开始评价请求");
                handleStartEvaluation(request, response);
            } else if (uri.equals("/evaluator/evaluation-form")) {
                System.out.println("处理评价表单请求");
                handleEvaluationForm(request, response);
            } else if (uri.equals("/evaluator/my-evaluations")) {
                System.out.println("处理我的评价记录请求");
                handleMyEvaluations(request, response);
            } else {
                System.err.println("未知URI: " + uri);
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "页面不存在: " + uri);
            }
        } catch (Exception e) {
            System.err.println("EvaluatorServlet: 处理请求时发生异常");
            e.printStackTrace();
            request.setAttribute("error", "系统错误: " + e.getMessage());
            request.getRequestDispatcher("/error/500.jsp").forward(request, response);
        }
        
        System.out.println("=== EvaluatorServlet GET 请求结束 ===");
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        System.out.println("=== EvaluatorServlet POST 请求开始 ===");
        String requestURI = request.getRequestURI();
        String contextPath = request.getContextPath();
        String pathInfo = request.getPathInfo();
        System.out.println("POST 请求URI: " + requestURI);
        System.out.println("POST 路径信息: " + pathInfo);
        
        try {
            String uri = requestURI.substring(contextPath.length());
            System.out.println("处理的POST URI: " + uri);
            
            if (uri.equals("/evaluator/submit-evaluation")) {
                handleSubmitEvaluation(request, response);
            } else if (uri.equals("/evaluator/update-task-status")) {
                handleUpdateTaskStatus(request, response);
            } else {
                System.err.println("未知POST URI: " + uri);
                response.sendError(HttpServletResponse.SC_NOT_FOUND);
            }
        } catch (Exception e) {
            System.err.println("EvaluatorServlet: 处理POST请求时发生异常");
            e.printStackTrace();
            request.setAttribute("error", "操作失败: " + e.getMessage());
            request.getRequestDispatcher("/error/500.jsp").forward(request, response);
        }
        
        System.out.println("=== EvaluatorServlet POST 请求结束 ===");
    }
    
    /**
     * 处理任务列表请求
     */
    private void handleTasksList(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        System.out.println("开始处理任务列表...");
        
        String status = request.getParameter("status");
        System.out.println("筛选状态: " + status);
        
        try {
            // 获取所有任务
            List<EvaluationTask> allTasks = new ArrayList<>();
            
            if (status != null && !status.trim().isEmpty()) {
                System.out.println("按状态查询任务: " + status);
                allTasks = evaluationTaskDAO.findByStatus(status);
            } else {
                System.out.println("查询所有任务");
                allTasks = evaluationTaskDAO.findAll();
            }
            
            if (allTasks == null) {
                System.out.println("DAO返回null，创建空列表");
                allTasks = new ArrayList<>();
            }
            
            System.out.println("查询到任务总数: " + allTasks.size());
            
            // 按状态分类任务
            List<EvaluationTask> pendingTasks = allTasks.stream()
                    .filter(task -> "NOT_STARTED".equals(task.getStatus()))
                    .collect(Collectors.toList());
            
            List<EvaluationTask> inProgressTasks = allTasks.stream()
                    .filter(task -> "IN_PROGRESS".equals(task.getStatus()))
                    .collect(Collectors.toList());
            
            List<EvaluationTask> completedTasks = allTasks.stream()
                    .filter(task -> "COMPLETED".equals(task.getStatus()))
                    .collect(Collectors.toList());
            
            System.out.println("待开始任务: " + pendingTasks.size());
            System.out.println("进行中任务: " + inProgressTasks.size());
            System.out.println("已完成任务: " + completedTasks.size());
            
            // 设置属性
            request.setAttribute("pendingTasks", pendingTasks);
            request.setAttribute("inProgressTasks", inProgressTasks);
            request.setAttribute("completedTasks", completedTasks);
            request.setAttribute("selectedStatus", status);
            
            // 转发到JSP页面
            String jspPath = "/evaluator/evaluation-tasks.jsp";
            System.out.println("转发到: " + jspPath);
            request.getRequestDispatcher(jspPath).forward(request, response);
            
        } catch (Exception e) {
            System.err.println("处理任务列表时发生错误: " + e.getMessage());
            e.printStackTrace();
            
            // 设置空列表避免JSP错误
            request.setAttribute("pendingTasks", new ArrayList<>());
            request.setAttribute("inProgressTasks", new ArrayList<>());
            request.setAttribute("completedTasks", new ArrayList<>());
            request.setAttribute("selectedStatus", status);
            request.setAttribute("error", "加载任务列表失败: " + e.getMessage());
            
            request.getRequestDispatcher("/evaluator/evaluation-tasks.jsp").forward(request, response);
        }
    }
    
    /**
     * 处理我的评价记录请求
     */
    private void handleMyEvaluations(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        System.out.println("开始处理我的评价记录...");
        
        try {
            HttpSession session = request.getSession();
            User currentUser = (User) session.getAttribute("currentUser");
            
            if (currentUser == null) {
                System.err.println("用户会话已过期");
                response.sendRedirect(request.getContextPath() + "/login.jsp");
                return;
            }
            
            System.out.println("获取用户评价记录，用户ID: " + currentUser.getId());
            
            // 获取当前用户的评价记录
            List<EvaluationRecord> myRecords = evaluationRecordDAO.findByEvaluatorId(currentUser.getId());
            
            if (myRecords == null) {
                System.out.println("DAO返回null，创建空记录列表");
                myRecords = new ArrayList<>();
            }
            
            System.out.println("查询到评价记录数: " + myRecords.size());
            
            // 计算统计数据
            int totalRecords = myRecords.size();
            int excellentCount = (int) myRecords.stream().filter(r -> "优秀".equals(r.getEvaluationLevel())).count();
            int goodCount = (int) myRecords.stream().filter(r -> "良好".equals(r.getEvaluationLevel())).count();
            
            double avgScore = myRecords.stream()
                    .mapToDouble(EvaluationRecord::getTotalScore)
                    .average()
                    .orElse(0.0);
            
            System.out.println("统计: 总记录=" + totalRecords + ", 优秀=" + excellentCount + ", 良好=" + goodCount + ", 平均分=" + avgScore);
            
            // 设置属性
            request.setAttribute("myRecords", myRecords);
            request.setAttribute("totalRecords", totalRecords);
            request.setAttribute("excellentCount", excellentCount);
            request.setAttribute("goodCount", goodCount);
            request.setAttribute("avgScore", String.format("%.1f", avgScore));
            
            // 转发到JSP页面
            String jspPath = "/evaluator/my-evaluations.jsp";
            System.out.println("转发到: " + jspPath);
            request.getRequestDispatcher(jspPath).forward(request, response);
            
        } catch (Exception e) {
            System.err.println("处理我的评价记录时发生错误: " + e.getMessage());
            e.printStackTrace();
            
            // 设置空列表避免JSP错误
            request.setAttribute("myRecords", new ArrayList<>());
            request.setAttribute("totalRecords", 0);
            request.setAttribute("excellentCount", 0);
            request.setAttribute("goodCount", 0);
            request.setAttribute("avgScore", "0.0");
            request.setAttribute("error", "加载评价记录失败: " + e.getMessage());
            
            request.getRequestDispatcher("/evaluator/my-evaluations.jsp").forward(request, response);
        }
    }
    
    /**
     * 处理任务详情请求
     */
    private void handleTaskDetail(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String idStr = request.getParameter("id");
        if (idStr == null || idStr.trim().isEmpty()) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "缺少任务ID参数");
            return;
        }
        
        try {
            Integer id = Integer.parseInt(idStr);
            EvaluationTask task = evaluationTaskDAO.findById(id);
            
            if (task == null) {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "评价任务不存在");
                return;
            }
            
            HttpSession session = request.getSession();
            User currentUser = (User) session.getAttribute("currentUser");
            
            if (currentUser == null) {
                response.sendRedirect(request.getContextPath() + "/login.jsp");
                return;
            }
            
            boolean hasEvaluated = evaluationRecordDAO.hasEvaluated(id, currentUser.getId());
            
            request.setAttribute("task", task);
            request.setAttribute("hasEvaluated", hasEvaluated);
            request.getRequestDispatcher("/evaluator/task-detail.jsp").forward(request, response);
            
        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "无效的任务ID");
        } catch (Exception e) {
            System.err.println("处理任务详情失败: " + e.getMessage());
            e.printStackTrace();
            request.setAttribute("error", "加载任务详情失败: " + e.getMessage());
            request.getRequestDispatcher("/error/500.jsp").forward(request, response);
        }
    }
    
    /**
     * 处理开始评价请求
     */
    private void handleStartEvaluation(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String idStr = request.getParameter("id");
        if (idStr == null || idStr.trim().isEmpty()) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "缺少任务ID参数");
            return;
        }
        
        try {
            Integer id = Integer.parseInt(idStr);
            EvaluationTask task = evaluationTaskDAO.findById(id);
            
            if (task == null) {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "评价任务不存在");
                return;
            }
            
            HttpSession session = request.getSession();
            User currentUser = (User) session.getAttribute("currentUser");
            
            if (currentUser == null) {
                response.sendRedirect(request.getContextPath() + "/login.jsp");
                return;
            }
            
            // 检查是否已评价过
            if (evaluationRecordDAO.hasEvaluated(id, currentUser.getId())) {
                response.sendRedirect(request.getContextPath() + "/evaluator/task-detail?id=" + id + "&error=already_evaluated");
                return;
            }
            
            // 如果任务状态是未开始，更新为进行中
            if ("NOT_STARTED".equals(task.getStatus())) {
                task.setStatus("IN_PROGRESS");
                evaluationTaskDAO.update(task);
            }
            
            // 跳转到评价表单
            response.sendRedirect(request.getContextPath() + "/evaluator/evaluation-form?id=" + id);
            
        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "无效的任务ID");
        } catch (Exception e) {
            System.err.println("开始评价失败: " + e.getMessage());
            e.printStackTrace();
            request.setAttribute("error", "开始评价失败: " + e.getMessage());
            request.getRequestDispatcher("/error/500.jsp").forward(request, response);
        }
    }
    
    /**
     * 处理评价表单请求
     */
    private void handleEvaluationForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String idStr = request.getParameter("id");
        if (idStr == null || idStr.trim().isEmpty()) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "缺少任务ID参数");
            return;
        }
        
        try {
            Integer id = Integer.parseInt(idStr);
            EvaluationTask task = evaluationTaskDAO.findById(id);
            
            if (task == null) {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "评价任务不存在");
                return;
            }
            
            HttpSession session = request.getSession();
            User currentUser = (User) session.getAttribute("currentUser");
            
            if (currentUser == null) {
                response.sendRedirect(request.getContextPath() + "/login.jsp");
                return;
            }
            
            // 检查是否已评价过
            if (evaluationRecordDAO.hasEvaluated(id, currentUser.getId())) {
                response.sendRedirect(request.getContextPath() + "/evaluator/task-detail?id=" + id + "&error=already_evaluated");
                return;
            }
            
            request.setAttribute("task", task);
            request.getRequestDispatcher("/evaluator/evaluation-form.jsp").forward(request, response);
            
        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "无效的任务ID");
        } catch (Exception e) {
            System.err.println("显示评价表单失败: " + e.getMessage());
            e.printStackTrace();
            request.setAttribute("error", "加载评价表单失败: " + e.getMessage());
            request.getRequestDispatcher("/error/500.jsp").forward(request, response);
        }
    }
    
    /**
     * 处理提交评价请求
     */
    private void handleSubmitEvaluation(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String taskIdStr = request.getParameter("taskId");
        
        if (taskIdStr == null || taskIdStr.trim().isEmpty()) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "缺少任务ID参数");
            return;
        }
        
        try {
            Integer taskId = Integer.parseInt(taskIdStr);
            EvaluationTask task = evaluationTaskDAO.findById(taskId);
            
            if (task == null) {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "评价任务不存在");
                return;
            }
            
            HttpSession session = request.getSession();
            User currentUser = (User) session.getAttribute("currentUser");
            
            // 检查是否已评价过
            if (evaluationRecordDAO.hasEvaluated(taskId, currentUser.getId())) {
                response.sendRedirect(request.getContextPath() + "/evaluator/task-detail?id=" + taskId + "&error=already_evaluated");
                return;
            }
            
            // 创建评价记录
            EvaluationRecord record = new EvaluationRecord(taskId, currentUser.getId());
            record.setEvaluatorName(currentUser.getRealName());
            
            // 获取评价数据
            String goalClarityStr = request.getParameter("goal_clarity");
            String requirementAnalysisStr = request.getParameter("requirement_analysis");
            String managementStandardStr = request.getParameter("management_standard");
            String scheduleControlStr = request.getParameter("schedule_control");
            String overallScoreStr = request.getParameter("overall_score");
            
            // 验证必填项
            if (goalClarityStr == null || goalClarityStr.trim().isEmpty() ||
                requirementAnalysisStr == null || requirementAnalysisStr.trim().isEmpty() ||
                managementStandardStr == null || managementStandardStr.trim().isEmpty() ||
                scheduleControlStr == null || scheduleControlStr.trim().isEmpty() ||
                overallScoreStr == null || overallScoreStr.trim().isEmpty()) {
                request.setAttribute("error", "请完成所有必填项");
                request.setAttribute("task", task);  // 重新设置task属性
                request.getRequestDispatcher("/evaluator/evaluation-form.jsp").forward(request, response);
                return;
            }
            
            // 设置评分
            record.setGoalClarity(Integer.parseInt(goalClarityStr));
            record.setRequirementAnalysis(Integer.parseInt(requirementAnalysisStr));
            record.setManagementStandard(Integer.parseInt(managementStandardStr));
            record.setScheduleControl(Integer.parseInt(scheduleControlStr));
            record.setOverallScore(Integer.parseInt(overallScoreStr));
            
            // 设置评价说明
            record.setGoalClarityComment(request.getParameter("goal_clarity_comment"));
            record.setRequirementAnalysisComment(request.getParameter("requirement_analysis_comment"));
            record.setManagementStandardComment(request.getParameter("management_standard_comment"));
            record.setScheduleControlComment(request.getParameter("schedule_control_comment"));
            record.setOverallComment(request.getParameter("overall_comment"));
            
            // 验证总体评价意见
            if (record.getOverallComment() == null || record.getOverallComment().trim().isEmpty()) {
                request.setAttribute("error", "请填写总体评价意见");
                request.setAttribute("task", task);  // 重新设置task属性
                request.getRequestDispatcher("/evaluator/evaluation-form.jsp").forward(request, response);
                return;
            }
            
            // 保存评价记录
            boolean success = evaluationRecordDAO.save(record);
            
            if (success) {
                // 更新任务状态为已完成
                task.setStatus("COMPLETED");
                evaluationTaskDAO.update(task);
                
                response.sendRedirect(request.getContextPath() + "/evaluator/tasks?success=submit");
            } else {
                request.setAttribute("error", "提交评价失败，请重试");
                request.setAttribute("task", task);  // 重新设置task属性
                request.getRequestDispatcher("/evaluator/evaluation-form.jsp").forward(request, response);
            }
            
        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "无效的参数格式");
        } catch (Exception e) {
            System.err.println("提交评价失败: " + e.getMessage());
            e.printStackTrace();
            request.setAttribute("error", "提交评价失败: " + e.getMessage());
            request.getRequestDispatcher("/error/500.jsp").forward(request, response);
        }
    }
    
    /**
     * 处理更新任务状态请求
     */
    private void handleUpdateTaskStatus(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String idStr = request.getParameter("taskId");
        String status = request.getParameter("status");
        
        if (idStr == null || idStr.trim().isEmpty() || status == null || status.trim().isEmpty()) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "缺少必要参数");
            return;
        }
        
        try {
            Integer taskId = Integer.parseInt(idStr);
            EvaluationTask task = evaluationTaskDAO.findById(taskId);
            
            if (task == null) {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "评价任务不存在");
                return;
            }
            
            task.setStatus(status);
            boolean success = evaluationTaskDAO.update(task);
            
            if (success) {
                response.sendRedirect(request.getContextPath() + "/evaluator/tasks?success=update");
            } else {
                response.sendRedirect(request.getContextPath() + "/evaluator/tasks?error=update");
            }
            
        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "无效的任务ID");
        } catch (Exception e) {
            System.err.println("更新任务状态失败: " + e.getMessage());
            e.printStackTrace();
            request.setAttribute("error", "更新任务状态失败: " + e.getMessage());
            request.getRequestDispatcher("/error/500.jsp").forward(request, response);
        }
    }
} 