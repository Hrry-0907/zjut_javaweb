<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>查看评价任务 - 政府采购信息化项目绩效评价系统</title>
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

        .btn-warning {
            background: linear-gradient(135deg, #f59e0b 0%, #d97706 100%);
        }

        .btn-danger {
            background: linear-gradient(135deg, #ef4444 0%, #dc2626 100%);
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
            <span>欢迎，${sessionScope.currentUser.realName}（系统管理员）</span>
            <a href="${pageContext.request.contextPath}/login?action=logout" class="logout-btn">退出登录</a>
        </div>
    </div>

    <div class="container">
        <div class="breadcrumb">
            <a href="${pageContext.request.contextPath}/admin/dashboard.jsp">首页</a> >
            <a href="${pageContext.request.contextPath}/evaluation/list">评价管理</a> >
            任务详情
        </div>

        <div class="page-header">
            <h2>评价任务详情</h2>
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
                <div class="detail-row">
                    <div class="detail-label">更新时间：</div>
                    <div class="detail-value">
                        <fmt:formatDate value="${task.updateTime}" pattern="yyyy-MM-dd HH:mm"/>
                    </div>
                </div>
                <div class="detail-row">
                    <div class="detail-label">创建人ID：</div>
                    <div class="detail-value">${task.creatorId}</div>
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
                <a href="${pageContext.request.contextPath}/evaluation/edit?id=${task.id}"
                   class="btn btn-warning">编辑任务</a>
                <a href="javascript:void(0)" onclick="deleteTask(${task.id})"
                   class="btn btn-danger">删除任务</a>
                <a href="${pageContext.request.contextPath}/evaluation/list"
                   class="btn btn-secondary">返回列表</a>
            </div>
        </div>
    </div>

    <script>
        function deleteTask(taskId) {
            if (confirm('确认删除这个评价任务吗？删除后无法恢复。')) {
                window.location.href = '${pageContext.request.contextPath}/evaluation/delete?id=' + taskId;
            }
        }
    </script>
</body>
</html>

<%--<%@ page contentType="text/html;charset=UTF-8" language="java" %>--%>
<%--<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>--%>
<%--<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>--%>
<%--<!DOCTYPE html>--%>
<%--<html lang="zh-CN">--%>
<%--<head>--%>
<%--    <meta charset="UTF-8">--%>
<%--    <meta name="viewport" content="width=device-width, initial-scale=1.0">--%>
<%--    <title>查看评价任务 - 政府采购信息化项目绩效评价系统</title>--%>
<%--    <style>--%>
<%--        * {--%>
<%--            margin: 0;--%>
<%--            padding: 0;--%>
<%--            box-sizing: border-box;--%>
<%--        }--%>

<%--        body {--%>
<%--            font-family: 'Microsoft YaHei', Arial, sans-serif;--%>
<%--            background-color: #fff9f5;--%>
<%--        }--%>

<%--        .header {--%>
<%--            background: linear-gradient(135deg, #e67e22 0%, #d35400 100%);--%>
<%--            color: white;--%>
<%--            padding: 15px 20px;--%>
<%--            display: flex;--%>
<%--            justify-content: space-between;--%>
<%--            align-items: center;--%>
<%--            box-shadow: 0 2px 4px rgba(0,0,0,0.1);--%>
<%--        }--%>

<%--        .header h1 {--%>
<%--            font-size: 20px;--%>
<%--        }--%>

<%--        .user-info {--%>
<%--            display: flex;--%>
<%--            align-items: center;--%>
<%--            gap: 15px;--%>
<%--        }--%>

<%--        .logout-btn {--%>
<%--            background: rgba(255,255,255,0.2);--%>
<%--            color: white;--%>
<%--            border: none;--%>
<%--            padding: 8px 15px;--%>
<%--            border-radius: 5px;--%>
<%--            cursor: pointer;--%>
<%--            text-decoration: none;--%>
<%--            transition: background 0.3s;--%>
<%--        }--%>

<%--        .logout-btn:hover {--%>
<%--            background: rgba(255,255,255,0.3);--%>
<%--        }--%>

<%--        .container {--%>
<%--            max-width: 1000px;--%>
<%--            margin: 20px auto;--%>
<%--            padding: 0 20px;--%>
<%--        }--%>

<%--        .breadcrumb {--%>
<%--            margin-bottom: 20px;--%>
<%--            color: #7f8c8d;--%>
<%--        }--%>

<%--        .breadcrumb a {--%>
<%--            color: #e67e22;--%>
<%--            text-decoration: none;--%>
<%--        }--%>

<%--        .breadcrumb a:hover {--%>
<%--            text-decoration: underline;--%>
<%--            color: #d35400;--%>
<%--        }--%>

<%--        .page-header {--%>
<%--            background: white;--%>
<%--            padding: 20px;--%>
<%--            border-radius: 10px;--%>
<%--            box-shadow: 0 2px 10px rgba(230, 126, 34, 0.1);--%>
<%--            margin-bottom: 20px;--%>
<%--            display: flex;--%>
<%--            justify-content: space-between;--%>
<%--            align-items: center;--%>
<%--        }--%>

<%--        .page-header h2 {--%>
<%--            color: #d35400;--%>
<%--            margin: 0;--%>
<%--            font-size: 24px;--%>
<%--            font-weight: bold;--%>
<%--        }--%>

<%--        .content-card {--%>
<%--            background: white;--%>
<%--            border-radius: 10px;--%>
<%--            box-shadow: 0 2px 10px rgba(230, 126, 34, 0.1);--%>
<%--            overflow: hidden;--%>
<%--            margin-bottom: 20px;--%>
<%--        }--%>

<%--        .card-header {--%>
<%--            background: #fef0e6;--%>
<%--            padding: 15px 20px;--%>
<%--            border-bottom: 1px solid #f0e6de;--%>
<%--        }--%>

<%--        .card-header h3 {--%>
<%--            color: #d35400;--%>
<%--            margin: 0;--%>
<%--            font-size: 18px;--%>
<%--            display: flex;--%>
<%--            align-items: center;--%>
<%--            gap: 10px;--%>
<%--        }--%>

<%--        .card-header h3 i {--%>
<%--            font-size: 18px;--%>
<%--        }--%>

<%--        .card-body {--%>
<%--            padding: 20px;--%>
<%--        }--%>

<%--        .detail-row {--%>
<%--            display: flex;--%>
<%--            margin-bottom: 15px;--%>
<%--            align-items: flex-start;--%>
<%--        }--%>

<%--        .detail-label {--%>
<%--            width: 120px;--%>
<%--            font-weight: bold;--%>
<%--            color: #2c3e50;--%>
<%--            flex-shrink: 0;--%>
<%--            display: flex;--%>
<%--            align-items: center;--%>
<%--            gap: 8px;--%>
<%--        }--%>

<%--        .detail-value {--%>
<%--            flex: 1;--%>
<%--            color: #5c3d10;--%>
<%--        }--%>

<%--        .status-badge {--%>
<%--            padding: 6px 12px;--%>
<%--            border-radius: 20px;--%>
<%--            font-size: 14px;--%>
<%--            font-weight: bold;--%>
<%--            min-width: 80px;--%>
<%--            display: inline-block;--%>
<%--            text-align: center;--%>
<%--        }--%>

<%--        .status-not-started {--%>
<%--            background: #fff3e0;--%>
<%--            color: #e65100;--%>
<%--            border: 1px solid #ffcc80;--%>
<%--        }--%>

<%--        .status-in-progress {--%>
<%--            background: #ffe0b2;--%>
<%--            color: #ff6f00;--%>
<%--            border: 1px solid #ffb74d;--%>
<%--        }--%>

<%--        .status-completed {--%>
<%--            background: #e8f5e9;--%>
<%--            color: #388e3c;--%>
<%--            border: 1px solid #a5d6a7;--%>
<%--        }--%>

<%--        .btn {--%>
<%--            background: linear-gradient(135deg, #e67e22 0%, #d35400 100%);--%>
<%--            color: white;--%>
<%--            padding: 10px 20px;--%>
<%--            border: none;--%>
<%--            border-radius: 5px;--%>
<%--            text-decoration: none;--%>
<%--            display: inline-block;--%>
<%--            transition: transform 0.2s, box-shadow 0.2s;--%>
<%--            cursor: pointer;--%>
<%--            margin-right: 10px;--%>
<%--            box-shadow: 0 2px 5px rgba(230, 126, 34, 0.3);--%>
<%--        }--%>

<%--        .btn:hover {--%>
<%--            transform: translateY(-2px);--%>
<%--            box-shadow: 0 4px 8px rgba(230, 126, 34, 0.4);--%>
<%--        }--%>

<%--        .btn-warning {--%>
<%--            background: linear-gradient(135deg, #f39c12 0%, #d35400 100%);--%>
<%--        }--%>

<%--        .btn-danger {--%>
<%--            background: linear-gradient(135deg, #e74c3c 0%, #c0392b 100%);--%>
<%--        }--%>

<%--        .btn-secondary {--%>
<%--            background: linear-gradient(135deg, #95a5a6 0%, #7f8c8d 100%);--%>
<%--        }--%>

<%--        .action-buttons {--%>
<%--            text-align: center;--%>
<%--            padding: 20px;--%>
<%--            border-top: 1px solid #f0e6de;--%>
<%--        }--%>

<%--        .description-text {--%>
<%--            line-height: 1.6;--%>
<%--            white-space: pre-wrap;--%>
<%--            padding: 15px;--%>
<%--            background: #fffaf0;--%>
<%--            border-radius: 8px;--%>
<%--            border-left: 4px solid #e67e22;--%>
<%--        }--%>

<%--        .icon {--%>
<%--            color: #e67e22;--%>
<%--            font-size: 16px;--%>
<%--        }--%>
<%--    </style>--%>
<%--</head>--%>
<%--<body>--%>
<%--<div class="header">--%>
<%--    <h1>政府采购信息化项目绩效评价系统</h1>--%>
<%--    <div class="user-info">--%>
<%--        <span>欢迎，${sessionScope.currentUser.realName}（系统管理员）</span>--%>
<%--        <a href="${pageContext.request.contextPath}/login?action=logout" class="logout-btn">退出登录</a>--%>
<%--    </div>--%>
<%--</div>--%>

<%--<div class="container">--%>
<%--    <div class="breadcrumb">--%>
<%--        <a href="${pageContext.request.contextPath}/admin/dashboard.jsp">首页</a> >--%>
<%--        <a href="${pageContext.request.contextPath}/evaluation/list">评价管理</a> >--%>
<%--        任务详情--%>
<%--    </div>--%>

<%--    <div class="page-header">--%>
<%--        <h2>评价任务详情</h2>--%>
<%--    </div>--%>

<%--    <!-- 基本信息卡片 -->--%>
<%--    <div class="content-card">--%>
<%--        <div class="card-header">--%>
<%--            <h3><i class="fas fa-info-circle icon"></i> 基本信息</h3>--%>
<%--        </div>--%>
<%--        <div class="card-body">--%>
<%--            <div class="detail-row">--%>
<%--                <div class="detail-label">--%>
<%--                    <i class="fas fa-tag icon"></i> 任务名称：--%>
<%--                </div>--%>
<%--                <div class="detail-value">${task.taskName}</div>--%>
<%--            </div>--%>
<%--            <div class="detail-row">--%>
<%--                <div class="detail-label">--%>
<%--                    <i class="fas fa-project-diagram icon"></i> 项目ID：--%>
<%--                </div>--%>
<%--                <div class="detail-value">${task.projectId}</div>--%>
<%--            </div>--%>
<%--            <div class="detail-row">--%>
<%--                <div class="detail-label">--%>
<%--                    <i class="fas fa-chart-line icon"></i> 任务状态：--%>
<%--                </div>--%>
<%--                <div class="detail-value">--%>
<%--                    <c:choose>--%>
<%--                        <c:when test="${task.status == 'NOT_STARTED'}">--%>
<%--                            <span class="status-badge status-not-started">未开始</span>--%>
<%--                        </c:when>--%>
<%--                        <c:when test="${task.status == 'IN_PROGRESS'}">--%>
<%--                            <span class="status-badge status-in-progress">进行中</span>--%>
<%--                        </c:when>--%>
<%--                        <c:when test="${task.status == 'COMPLETED'}">--%>
<%--                            <span class="status-badge status-completed">已完成</span>--%>
<%--                        </c:when>--%>
<%--                        <c:otherwise>--%>
<%--                            <span class="status-badge">${task.status}</span>--%>
<%--                        </c:otherwise>--%>
<%--                    </c:choose>--%>
<%--                </div>--%>
<%--            </div>--%>
<%--            <div class="detail-row">--%>
<%--                <div class="detail-label">--%>
<%--                    <i class="fas fa-play-circle icon"></i> 开始时间：--%>
<%--                </div>--%>
<%--                <div class="detail-value">--%>
<%--                    <fmt:formatDate value="${task.startTime}" pattern="yyyy-MM-dd HH:mm"/>--%>
<%--                </div>--%>
<%--            </div>--%>
<%--            <div class="detail-row">--%>
<%--                <div class="detail-label">--%>
<%--                    <i class="fas fa-stop-circle icon"></i> 结束时间：--%>
<%--                </div>--%>
<%--                <div class="detail-value">--%>
<%--                    <fmt:formatDate value="${task.endTime}" pattern="yyyy-MM-dd HH:mm"/>--%>
<%--                </div>--%>
<%--            </div>--%>
<%--            <div class="detail-row">--%>
<%--                <div class="detail-label">--%>
<%--                    <i class="fas fa-calendar-plus icon"></i> 创建时间：--%>
<%--                </div>--%>
<%--                <div class="detail-value">--%>
<%--                    <fmt:formatDate value="${task.createTime}" pattern="yyyy-MM-dd HH:mm"/>--%>
<%--                </div>--%>
<%--            </div>--%>
<%--            <div class="detail-row">--%>
<%--                <div class="detail-label">--%>
<%--                    <i class="fas fa-calendar-check icon"></i> 更新时间：--%>
<%--                </div>--%>
<%--                <div class="detail-value">--%>
<%--                    <fmt:formatDate value="${task.updateTime}" pattern="yyyy-MM-dd HH:mm"/>--%>
<%--                </div>--%>
<%--            </div>--%>
<%--            <div class="detail-row">--%>
<%--                <div class="detail-label">--%>
<%--                    <i class="fas fa-user icon"></i> 创建人ID：--%>
<%--                </div>--%>
<%--                <div class="detail-value">${task.creatorId}</div>--%>
<%--            </div>--%>
<%--        </div>--%>
<%--    </div>--%>

<%--    <!-- 任务描述卡片 -->--%>
<%--    <c:if test="${not empty task.description}">--%>
<%--        <div class="content-card">--%>
<%--            <div class="card-header">--%>
<%--                <h3><i class="fas fa-file-alt icon"></i> 任务描述</h3>--%>
<%--            </div>--%>
<%--            <div class="card-body">--%>
<%--                <div class="description-text">${task.description}</div>--%>
<%--            </div>--%>
<%--        </div>--%>
<%--    </c:if>--%>

<%--    <!-- 操作按钮 -->--%>
<%--    <div class="content-card">--%>
<%--        <div class="action-buttons">--%>
<%--            <a href="${pageContext.request.contextPath}/evaluation/edit?id=${task.id}"--%>
<%--               class="btn btn-warning">--%>
<%--                <i class="fas fa-edit"></i> 编辑任务--%>
<%--            </a>--%>
<%--            <a href="javascript:void(0)" onclick="deleteTask(${task.id})"--%>
<%--               class="btn btn-danger">--%>
<%--                <i class="fas fa-trash-alt"></i> 删除任务--%>
<%--            </a>--%>
<%--            <a href="${pageContext.request.contextPath}/evaluation/list"--%>
<%--               class="btn btn-secondary">--%>
<%--                <i class="fas fa-arrow-left"></i> 返回列表--%>
<%--            </a>--%>
<%--        </div>--%>
<%--    </div>--%>
<%--</div>--%>

<%--<script>--%>
<%--    function deleteTask(taskId) {--%>
<%--        if (confirm('确认删除这个评价任务吗？删除后无法恢复。')) {--%>
<%--            window.location.href = '${pageContext.request.contextPath}/evaluation/delete?id=' + taskId;--%>
<%--        }--%>
<%--    }--%>
<%--</script>--%>

<%--<!-- Font Awesome 图标库 -->--%>
<%--<script src="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/js/all.min.js"></script>--%>
<%--</body>--%>
<%--</html>--%>