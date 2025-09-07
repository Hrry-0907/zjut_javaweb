<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>评价任务 - 政府采购信息化项目绩效评价系统</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Microsoft YaHei', Arial, sans-serif;
            background-color: #f5f7fa;
        }
        
        .header {
            background: linear-gradient(135deg, #1e3a8a 0%, #1e40af 100%);
            color: white;
            padding: 15px 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }
        
        .header h1 {
            font-size: 20px;
        }
        
        .user-info {
            display: flex;
            align-items: center;
            gap: 15px;
        }
        
        .logout-btn {
            background: rgba(255,255,255,0.2);
            color: white;
            border: none;
            padding: 8px 15px;
            border-radius: 5px;
            cursor: pointer;
            text-decoration: none;
            transition: background 0.3s;
        }
        
        .logout-btn:hover {
            background: rgba(255,255,255,0.3);
        }
        
        .container {
            max-width: 1200px;
            margin: 20px auto;
            padding: 0 20px;
        }
        
        .breadcrumb {
            margin-bottom: 20px;
            color: #6b7280;
        }
        
        .breadcrumb a {
            color: #1e40af;
            text-decoration: none;
        }
        
        .breadcrumb a:hover {
            text-decoration: underline;
        }
        
        .page-header {
            background: white;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            margin-bottom: 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        
        .page-header h2 {
            color: #1e40af;
            margin: 0;
            font-size: 24px;
            font-weight: bold;
        }
        
        .filter-tabs {
            display: flex;
            gap: 10px;
        }
        
        .tab-btn {
            padding: 8px 16px;
            border: 1px solid #d1d5db;
            background: white;
            color: #6b7280;
            border-radius: 5px;
            text-decoration: none;
            transition: all 0.3s;
        }
        
        .tab-btn.active {
            background: #1e40af;
            color: white;
            border-color: #1e40af;
        }
        
        .tab-btn:hover {
            background: #f3f4f6;
        }
        
        .tab-btn.active:hover {
            background: #1e3a8a;
        }
        
        .content-card {
            background: white;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            overflow: hidden;
            margin-bottom: 20px;
        }
        
        .card-header {
            background: #f8f9fa;
            padding: 15px 20px;
            border-bottom: 1px solid #e9ecef;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        
        .card-header h3 {
            color: #1e40af;
            margin: 0;
            font-size: 18px;
        }
        
        .task-count {
            background: #1e40af;
            color: white;
            padding: 4px 8px;
            border-radius: 12px;
            font-size: 12px;
            font-weight: bold;
        }
        
        .table {
            width: 100%;
            border-collapse: collapse;
        }
        
        .table th,
        .table td {
            padding: 12px;
            text-align: left;
            border-bottom: 1px solid #eee;
        }
        
        .table th {
            background: #f8f9fa;
            font-weight: 600;
            color: #333;
        }
        
        .table tr:hover {
            background: #f8f9fa;
        }
        
        .status-badge {
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: bold;
        }
        
        .status-not-started {
            background: #fef3c7;
            color: #92400e;
        }
        
        .status-in-progress {
            background: #dbeafe;
            color: #1e40af;
        }
        
        .status-completed {
            background: #d1fae5;
            color: #065f46;
        }
        
        .btn {
            background: linear-gradient(135deg, #1e40af 0%, #1e3a8a 100%);
            color: white;
            padding: 8px 16px;
            border: none;
            border-radius: 5px;
            text-decoration: none;
            display: inline-block;
            transition: transform 0.2s;
            cursor: pointer;
            font-size: 14px;
            margin: 0 2px;
        }
        
        .btn:hover {
            transform: translateY(-2px);
        }
        
        .btn-success {
            background: linear-gradient(135deg, #10b981 0%, #059669 100%);
        }
        
        .btn-small {
            padding: 5px 10px;
            font-size: 12px;
        }
        
        .task-name-link {
            color: #1e40af;
            text-decoration: none;
            font-weight: 500;
        }
        
        .task-name-link:hover {
            text-decoration: underline;
        }
        
        .empty-state {
            text-align: center;
            padding: 60px 20px;
            color: #6b7280;
        }
        
        .empty-state i {
            font-size: 48px;
            margin-bottom: 20px;
            color: #d1d5db;
        }
        
        .empty-state h3 {
            margin-bottom: 10px;
            color: #374151;
        }
        
        .success-message {
            background: #d1fae5;
            color: #065f46;
            padding: 10px;
            border-radius: 5px;
            margin-bottom: 20px;
            border: 1px solid #a7f3d0;
        }
        
        .priority-high {
            color: #dc2626;
            font-weight: bold;
        }
        
        .priority-medium {
            color: #d97706;
            font-weight: bold;
        }
        
        .priority-low {
            color: #059669;
            font-weight: bold;
        }
        
        .time-remaining {
            font-size: 12px;
            color: #6b7280;
        }
        
        .time-urgent {
            color: #dc2626;
            font-weight: bold;
        }
    </style>
</head>
<body>
    <div class="header">
        <h1>政府采购信息化项目绩效评价系统</h1>
        <div class="user-info">
            <span>欢迎，${sessionScope.currentUser.realName}（评价方用户）</span>
            <a href="${pageContext.request.contextPath}/login?action=logout" class="logout-btn">退出登录</a>
        </div>
    </div>
    
    <div class="container">
        <div class="breadcrumb">
            <a href="${pageContext.request.contextPath}/dashboard">首页</a> > 评价任务
        </div>
        
        <div class="page-header">
            <h2>评价任务管理</h2>
            <div class="filter-tabs">
                <a href="${pageContext.request.contextPath}/evaluator/tasks" 
                   class="tab-btn ${empty selectedStatus ? 'active' : ''}">全部任务</a>
                <a href="${pageContext.request.contextPath}/evaluator/tasks?status=NOT_STARTED" 
                   class="tab-btn ${selectedStatus == 'NOT_STARTED' ? 'active' : ''}">待开始</a>
                <a href="${pageContext.request.contextPath}/evaluator/tasks?status=IN_PROGRESS" 
                   class="tab-btn ${selectedStatus == 'IN_PROGRESS' ? 'active' : ''}">进行中</a>
                <a href="${pageContext.request.contextPath}/evaluator/tasks?status=COMPLETED" 
                   class="tab-btn ${selectedStatus == 'COMPLETED' ? 'active' : ''}">已完成</a>
            </div>
        </div>
        
        <c:if test="${param.success == 'submit'}">
            <div class="success-message">评价提交成功！</div>
        </c:if>
        <c:if test="${param.success == 'update'}">
            <div class="success-message">任务状态更新成功！</div>
        </c:if>
        
        <!-- 错误提示 -->
        <c:if test="${not empty error}">
            <div class="alert alert-error" style="background: #fef2f2; border: 1px solid #fecaca; color: #dc2626; padding: 12px; border-radius: 6px; margin-bottom: 20px;">
                <strong>错误：</strong>${error}
            </div>
        </c:if>
        
        <!-- 待开始任务 -->
        <c:if test="${empty selectedStatus or selectedStatus == 'NOT_STARTED'}">
        <div class="content-card">
            <div class="card-header">
                <h3>待开始任务</h3>
                <span class="task-count">${pendingTasks.size()}</span>
            </div>
            <c:choose>
                <c:when test="${empty pendingTasks}">
                    <div class="empty-state">
                        <i>⏳</i>
                        <h3>暂无待开始任务</h3>
                        <p>当前没有需要开始的评价任务</p>
                    </div>
                </c:when>
                <c:otherwise>
                    <table class="table">
                        <thead>
                            <tr>
                                <th>任务名称</th>
                                <th>项目ID</th>
                                <th>评价时间</th>
                                <th>剩余时间</th>
                                <th>状态</th>
                                <th>操作</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="task" items="${pendingTasks}">
                                <tr>
                                    <td>
                                        <a href="${pageContext.request.contextPath}/evaluator/task-detail?id=${task.id}" class="task-name-link">${task.taskName}</a>
                                    </td>
                                    <td>${task.projectId}</td>
                                    <td>
                                        <fmt:formatDate value="${task.startTime}" pattern="MM-dd HH:mm"/>
                                        至
                                        <fmt:formatDate value="${task.endTime}" pattern="MM-dd HH:mm"/>
                                    </td>
                                    <td>
                                        <jsp:useBean id="now" class="java.util.Date"/>
                                        <c:set var="timeDiff" value="${(task.endTime.time - now.time) / (1000 * 60 * 60 * 24)}"/>
                                        <c:choose>
                                            <c:when test="${timeDiff < 1}">
                                                <span class="time-remaining time-urgent">即将截止</span>
                                            </c:when>
                                            <c:when test="${timeDiff < 3}">
                                                <span class="time-remaining time-urgent">${Math.round(timeDiff)}天</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="time-remaining">${Math.round(timeDiff)}天</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>
                                        <span class="status-badge status-not-started">未开始</span>
                                    </td>
                                    <td>
                                        <a href="${pageContext.request.contextPath}/evaluator/start-evaluation?id=${task.id}" class="btn btn-success btn-small">开始评价</a>
                                        <a href="${pageContext.request.contextPath}/evaluator/task-detail?id=${task.id}" class="btn btn-small">查看详情</a>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </c:otherwise>
            </c:choose>
        </div>
        </c:if>
        
        <!-- 进行中任务 -->
        <c:if test="${empty selectedStatus or selectedStatus == 'IN_PROGRESS'}">
        <div class="content-card">
            <div class="card-header">
                <h3>进行中任务</h3>
                <span class="task-count">${inProgressTasks.size()}</span>
            </div>
            <c:choose>
                <c:when test="${empty inProgressTasks}">
                    <div class="empty-state">
                        <i>🔄</i>
                        <h3>暂无进行中任务</h3>
                        <p>当前没有正在进行的评价任务</p>
                    </div>
                </c:when>
                <c:otherwise>
                    <table class="table">
                        <thead>
                            <tr>
                                <th>任务名称</th>
                                <th>项目ID</th>
                                <th>评价时间</th>
                                <th>剩余时间</th>
                                <th>状态</th>
                                <th>操作</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="task" items="${inProgressTasks}">
                                <tr>
                                    <td>
                                        <a href="${pageContext.request.contextPath}/evaluator/task-detail?id=${task.id}" class="task-name-link">${task.taskName}</a>
                                    </td>
                                    <td>${task.projectId}</td>
                                    <td>
                                        <fmt:formatDate value="${task.startTime}" pattern="MM-dd HH:mm"/>
                                        至
                                        <fmt:formatDate value="${task.endTime}" pattern="MM-dd HH:mm"/>
                                    </td>
                                    <td>
                                        <jsp:useBean id="now2" class="java.util.Date"/>
                                        <c:set var="timeDiff2" value="${(task.endTime.time - now2.time) / (1000 * 60 * 60 * 24)}"/>
                                        <c:choose>
                                            <c:when test="${timeDiff2 < 1}">
                                                <span class="time-remaining time-urgent">即将截止</span>
                                            </c:when>
                                            <c:when test="${timeDiff2 < 3}">
                                                <span class="time-remaining time-urgent">${Math.round(timeDiff2)}天</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="time-remaining">${Math.round(timeDiff2)}天</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>
                                        <span class="status-badge status-in-progress">进行中</span>
                                    </td>
                                    <td>
                                        <a href="${pageContext.request.contextPath}/evaluator/evaluation-form?id=${task.id}" class="btn btn-success btn-small">继续评价</a>
                                        <a href="${pageContext.request.contextPath}/evaluator/task-detail?id=${task.id}" class="btn btn-small">查看详情</a>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </c:otherwise>
            </c:choose>
        </div>
        </c:if>
        
        <!-- 已完成任务 -->
        <c:if test="${empty selectedStatus or selectedStatus == 'COMPLETED'}">
        <div class="content-card">
            <div class="card-header">
                <h3>已完成任务</h3>
                <span class="task-count">${completedTasks.size()}</span>
            </div>
            <c:choose>
                <c:when test="${empty completedTasks}">
                    <div class="empty-state">
                        <i>✅</i>
                        <h3>暂无已完成任务</h3>
                        <p>您还没有完成任何评价任务</p>
                    </div>
                </c:when>
                <c:otherwise>
                    <table class="table">
                        <thead>
                            <tr>
                                <th>任务名称</th>
                                <th>项目ID</th>
                                <th>评价时间</th>
                                <th>完成时间</th>
                                <th>状态</th>
                                <th>操作</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="task" items="${completedTasks}">
                                <tr>
                                    <td>
                                        <a href="${pageContext.request.contextPath}/evaluator/task-detail?id=${task.id}" class="task-name-link">${task.taskName}</a>
                                    </td>
                                    <td>${task.projectId}</td>
                                    <td>
                                        <fmt:formatDate value="${task.startTime}" pattern="MM-dd HH:mm"/>
                                        至
                                        <fmt:formatDate value="${task.endTime}" pattern="MM-dd HH:mm"/>
                                    </td>
                                    <td>
                                        <fmt:formatDate value="${task.updateTime}" pattern="MM-dd HH:mm"/>
                                    </td>
                                    <td>
                                        <span class="status-badge status-completed">已完成</span>
                                    </td>
                                    <td>
                                        <a href="${pageContext.request.contextPath}/evaluator/task-detail?id=${task.id}" class="btn btn-small">查看详情</a>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </c:otherwise>
            </c:choose>
        </div>
        </c:if>
    </div>
</body>
</html> 