<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>任务详情 - 政府采购信息化项目绩效评价系统</title>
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
            max-width: 1000px;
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
        }
        
        .card-header h3 {
            color: #1e40af;
            margin: 0;
            font-size: 18px;
        }
        
        .card-body {
            padding: 20px;
        }
        
        .detail-row {
            display: flex;
            margin-bottom: 15px;
            align-items: flex-start;
        }
        
        .detail-label {
            width: 120px;
            font-weight: bold;
            color: #374151;
            flex-shrink: 0;
        }
        
        .detail-value {
            flex: 1;
            color: #6b7280;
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
            padding: 10px 20px;
            border: none;
            border-radius: 5px;
            text-decoration: none;
            display: inline-block;
            transition: transform 0.2s;
            cursor: pointer;
            margin-right: 10px;
        }
        
        .btn:hover {
            transform: translateY(-2px);
        }
        
        .btn-success {
            background: linear-gradient(135deg, #10b981 0%, #059669 100%);
        }
        
        .btn-secondary {
            background: linear-gradient(135deg, #6b7280 0%, #4b5563 100%);
        }
        
        .action-buttons {
            text-align: center;
            padding: 20px;
            border-top: 1px solid #e9ecef;
        }
        
        .description-text {
            line-height: 1.6;
            white-space: pre-wrap;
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
            <a href="${pageContext.request.contextPath}/dashboard">首页</a> > 
            <a href="${pageContext.request.contextPath}/evaluator/tasks">评价任务</a> > 
            任务详情
        </div>
        
        <div class="page-header">
            <h2>任务详情</h2>
        </div>
        
        <div class="content-card">
            <div class="card-header">
                <h3>基本信息</h3>
            </div>
            <div class="card-body">
                <div class="detail-row">
                    <div class="detail-label">任务名称：</div>
                    <div class="detail-value">${task.taskName}</div>
                </div>
                <div class="detail-row">
                    <div class="detail-label">项目ID：</div>
                    <div class="detail-value">${task.projectId}</div>
                </div>
                <div class="detail-row">
                    <div class="detail-label">任务状态：</div>
                    <div class="detail-value">
                        <c:choose>
                            <c:when test="${task.status == 'NOT_STARTED'}">
                                <span class="status-badge status-not-started">未开始</span>
                            </c:when>
                            <c:when test="${task.status == 'IN_PROGRESS'}">
                                <span class="status-badge status-in-progress">进行中</span>
                            </c:when>
                            <c:when test="${task.status == 'COMPLETED'}">
                                <span class="status-badge status-completed">已完成</span>
                            </c:when>
                            <c:otherwise>
                                <span class="status-badge">${task.status}</span>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>
                <div class="detail-row">
                    <div class="detail-label">开始时间：</div>
                    <div class="detail-value">
                        <fmt:formatDate value="${task.startTime}" pattern="yyyy-MM-dd HH:mm"/>
                    </div>
                </div>
                <div class="detail-row">
                    <div class="detail-label">结束时间：</div>
                    <div class="detail-value">
                        <fmt:formatDate value="${task.endTime}" pattern="yyyy-MM-dd HH:mm"/>
                    </div>
                </div>
                <div class="detail-row">
                    <div class="detail-label">创建时间：</div>
                    <div class="detail-value">
                        <fmt:formatDate value="${task.createTime}" pattern="yyyy-MM-dd HH:mm"/>
                    </div>
                </div>
            </div>
        </div>
        
        <c:if test="${not empty task.description}">
        <div class="content-card">
            <div class="card-header">
                <h3>任务描述</h3>
            </div>
            <div class="card-body">
                <div class="description-text">${task.description}</div>
            </div>
        </div>
        </c:if>
        
        <div class="content-card">
            <div class="action-buttons">
                <c:choose>
                    <c:when test="${task.status == 'NOT_STARTED'}">
                        <a href="${pageContext.request.contextPath}/evaluator/start-evaluation?id=${task.id}" 
                           class="btn btn-success">开始评价</a>
                    </c:when>
                    <c:when test="${task.status == 'IN_PROGRESS'}">
                        <a href="${pageContext.request.contextPath}/evaluator/evaluation-form?id=${task.id}" 
                           class="btn btn-success">继续评价</a>
                    </c:when>
                    <c:when test="${task.status == 'COMPLETED'}">
                        <span class="btn btn-secondary" style="cursor: not-allowed;">评价已完成</span>
                    </c:when>
                </c:choose>
                <a href="${pageContext.request.contextPath}/evaluator/tasks" class="btn btn-secondary">返回列表</a>
            </div>
        </div>
    </div>
</body>
</html> 