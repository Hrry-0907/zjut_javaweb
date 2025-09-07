package com.gov.procurement.servlet;

import com.gov.procurement.dao.EvaluationTaskDAO;
import com.gov.procurement.dao.ProjectDAO;
import com.gov.procurement.entity.EvaluationTask;
import com.gov.procurement.entity.Project;
import com.gov.procurement.entity.User;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.Timestamp;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.List;

/**
 * 评价管理控制器
 */
public class EvaluationServlet extends HttpServlet {
    
    private EvaluationTaskDAO evaluationTaskDAO = new EvaluationTaskDAO();
    private ProjectDAO projectDAO = new ProjectDAO();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String pathInfo = request.getPathInfo();
        
        try {
            if (pathInfo == null || "/list".equals(pathInfo)) {
                // 显示评价任务列表
                showTaskList(request, response);
            } else if ("/add".equals(pathInfo)) {
                // 显示添加评价任务页面
                showAddTaskForm(request, response);
            } else if ("/edit".equals(pathInfo)) {
                // 显示编辑评价任务页面
                showEditTaskForm(request, response);
            } else if ("/view".equals(pathInfo)) {
                // 显示评价任务详情
                showTaskDetail(request, response);
            } else if ("/delete".equals(pathInfo)) {
                // 删除评价任务
                deleteTask(request, response);
            } else {
                response.sendError(HttpServletResponse.SC_NOT_FOUND);
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "操作失败：" + e.getMessage());
            request.getRequestDispatcher("/error/500.jsp").forward(request, response);
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String pathInfo = request.getPathInfo();
        
        try {
            if ("/add".equals(pathInfo)) {
                // 添加评价任务
                addTask(request, response);
            } else if ("/edit".equals(pathInfo)) {
                // 编辑评价任务
                editTask(request, response);
            } else {
                response.sendError(HttpServletResponse.SC_NOT_FOUND);
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "操作失败：" + e.getMessage());
            request.getRequestDispatcher("/error/500.jsp").forward(request, response);
        }
    }
    
    /**
     * 显示评价任务列表
     */
    private void showTaskList(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String keyword = request.getParameter("keyword");
        String status = request.getParameter("status");
        
        List<EvaluationTask> tasks;
        
        if (keyword != null && !keyword.trim().isEmpty()) {
            tasks = evaluationTaskDAO.findByKeyword(keyword.trim());
            request.setAttribute("keyword", keyword);
        } else if (status != null && !status.trim().isEmpty()) {
            tasks = evaluationTaskDAO.findByStatus(status);
            request.setAttribute("selectedStatus", status);
        } else {
            tasks = evaluationTaskDAO.findAll();
        }
        
        request.setAttribute("tasks", tasks);
        
        // 根据当前用户角色跳转到不同页面
        HttpSession session = request.getSession();
        User currentUser = (User) session.getAttribute("currentUser");
        
        if (currentUser != null && "MANAGER".equals(currentUser.getRole())) {
            // 管理方用户跳转到管理方页面
            request.getRequestDispatcher("/manager/evaluation-list.jsp").forward(request, response);
        } else {
            // 系统管理员跳转到管理员页面
            request.getRequestDispatcher("/admin/evaluation-list.jsp").forward(request, response);
        }
    }
    
    /**
     * 显示添加评价任务表单
     */
    private void showAddTaskForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // 获取所有项目供选择
        List<Project> projects = projectDAO.findAll();
        request.setAttribute("projects", projects);
        request.getRequestDispatcher("/admin/evaluation-add.jsp").forward(request, response);
    }
    
    /**
     * 显示编辑评价任务表单
     */
    private void showEditTaskForm(HttpServletRequest request, HttpServletResponse response)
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
            
            // 获取所有项目供选择
            List<Project> projects = projectDAO.findAll();
            
            request.setAttribute("task", task);
            request.setAttribute("projects", projects);
            request.getRequestDispatcher("/admin/evaluation-edit.jsp").forward(request, response);
            
        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "无效的任务ID");
        }
    }
    
    /**
     * 显示评价任务详情
     */
    private void showTaskDetail(HttpServletRequest request, HttpServletResponse response)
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
            
            request.setAttribute("task", task);
            request.getRequestDispatcher("/admin/evaluation-view.jsp").forward(request, response);
            
        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "无效的任务ID");
        }
    }
    
    /**
     * 添加评价任务
     */
    private void addTask(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String taskName = request.getParameter("taskName");
        String projectIdStr = request.getParameter("projectId");
        String description = request.getParameter("description");
        String startTimeStr = request.getParameter("startTime");
        String endTimeStr = request.getParameter("endTime");
        String status = request.getParameter("status");
        
        // 参数验证
        if (taskName == null || taskName.trim().isEmpty() ||
            projectIdStr == null || projectIdStr.trim().isEmpty() ||
            startTimeStr == null || startTimeStr.trim().isEmpty() ||
            endTimeStr == null || endTimeStr.trim().isEmpty()) {
            
            request.setAttribute("error", "请填写所有必填字段");
            showAddTaskForm(request, response);
            return;
        }
        
        try {
            Integer projectId = Integer.parseInt(projectIdStr);
            
            // 验证项目是否存在
            Project project = projectDAO.findById(projectId);
            if (project == null) {
                request.setAttribute("error", "选择的项目不存在");
                showAddTaskForm(request, response);
                return;
            }
            
            // 解析时间 - 处理datetime-local格式
            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd'T'HH:mm");
            Timestamp startTime = new Timestamp(sdf.parse(startTimeStr).getTime());
            Timestamp endTime = new Timestamp(sdf.parse(endTimeStr).getTime());
            
            // 验证时间逻辑
            if (endTime.before(startTime)) {
                request.setAttribute("error", "结束时间不能早于开始时间");
                showAddTaskForm(request, response);
                return;
            }
            
            // 获取当前用户
            HttpSession session = request.getSession();
            User currentUser = (User) session.getAttribute("currentUser");
            
            // 创建评价任务
            EvaluationTask task = new EvaluationTask();
            task.setTaskName(taskName.trim());
            task.setProjectId(projectId);
            task.setDescription(description != null ? description.trim() : "");
            task.setStartTime(startTime);
            task.setEndTime(endTime);
            task.setStatus(status != null ? status : "NOT_STARTED");
            task.setCreatorId(currentUser.getId());
            
            boolean success = evaluationTaskDAO.insert(task);
            
            if (success) {
                response.sendRedirect(request.getContextPath() + "/evaluation/list?success=add");
            } else {
                request.setAttribute("error", "添加评价任务失败");
                showAddTaskForm(request, response);
            }
            
        } catch (NumberFormatException e) {
            request.setAttribute("error", "项目ID格式错误");
            showAddTaskForm(request, response);
        } catch (ParseException e) {
            request.setAttribute("error", "时间格式错误，请选择正确的日期和时间");
            showAddTaskForm(request, response);
        }
    }
    
    /**
     * 编辑评价任务
     */
    private void editTask(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String idStr = request.getParameter("id");
        String taskName = request.getParameter("taskName");
        String projectIdStr = request.getParameter("projectId");
        String description = request.getParameter("description");
        String startTimeStr = request.getParameter("startTime");
        String endTimeStr = request.getParameter("endTime");
        String status = request.getParameter("status");
        
        // 参数验证
        if (idStr == null || idStr.trim().isEmpty() ||
            taskName == null || taskName.trim().isEmpty() ||
            projectIdStr == null || projectIdStr.trim().isEmpty() ||
            startTimeStr == null || startTimeStr.trim().isEmpty() ||
            endTimeStr == null || endTimeStr.trim().isEmpty()) {
            
            request.setAttribute("error", "请填写所有必填字段");
            showEditTaskForm(request, response);
            return;
        }
        
        try {
            Integer id = Integer.parseInt(idStr);
            Integer projectId = Integer.parseInt(projectIdStr);
            
            // 验证任务是否存在
            EvaluationTask existingTask = evaluationTaskDAO.findById(id);
            if (existingTask == null) {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "评价任务不存在");
                return;
            }
            
            // 验证项目是否存在
            Project project = projectDAO.findById(projectId);
            if (project == null) {
                request.setAttribute("error", "选择的项目不存在");
                showEditTaskForm(request, response);
                return;
            }
            
            // 解析时间 - 处理datetime-local格式
            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd'T'HH:mm");
            Timestamp startTime = new Timestamp(sdf.parse(startTimeStr).getTime());
            Timestamp endTime = new Timestamp(sdf.parse(endTimeStr).getTime());
            
            // 验证时间逻辑
            if (endTime.before(startTime)) {
                request.setAttribute("error", "结束时间不能早于开始时间");
                showEditTaskForm(request, response);
                return;
            }
            
            // 更新评价任务
            existingTask.setTaskName(taskName.trim());
            existingTask.setProjectId(projectId);
            existingTask.setDescription(description != null ? description.trim() : "");
            existingTask.setStartTime(startTime);
            existingTask.setEndTime(endTime);
            existingTask.setStatus(status);
            
            boolean success = evaluationTaskDAO.update(existingTask);
            
            if (success) {
                response.sendRedirect(request.getContextPath() + "/evaluation/list?success=edit");
            } else {
                request.setAttribute("error", "更新评价任务失败");
                showEditTaskForm(request, response);
            }
            
        } catch (NumberFormatException e) {
            request.setAttribute("error", "ID或项目ID格式错误");
            showEditTaskForm(request, response);
        } catch (ParseException e) {
            request.setAttribute("error", "时间格式错误，请选择正确的日期和时间");
            showEditTaskForm(request, response);
        }
    }
    
    /**
     * 删除评价任务
     */
    private void deleteTask(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String idStr = request.getParameter("id");
        if (idStr == null || idStr.trim().isEmpty()) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "缺少任务ID参数");
            return;
        }
        
        try {
            Integer id = Integer.parseInt(idStr);
            
            // 验证任务是否存在
            EvaluationTask task = evaluationTaskDAO.findById(id);
            if (task == null) {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "评价任务不存在");
                return;
            }
            
            boolean success = evaluationTaskDAO.delete(id);
            
            if (success) {
                response.sendRedirect(request.getContextPath() + "/evaluation/list?success=delete");
            } else {
                response.sendRedirect(request.getContextPath() + "/evaluation/list?error=delete");
            }
            
        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "无效的任务ID");
        }
    }
} 