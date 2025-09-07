<%--<%@ page contentType="text/html;charset=UTF-8" language="java" %>--%>
<%--<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>--%>
<%--<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>--%>
<%--<!DOCTYPE html>--%>
<%--<html lang="zh-CN">--%>
<%--<head>--%>
<%--    <meta charset="UTF-8">--%>
<%--    <meta name="viewport" content="width=device-width, initial-scale=1.0">--%>
<%--    <title>评价管理 - 政府采购信息化项目绩效评价系统</title>--%>
<%--    <style>--%>
<%--        * {--%>
<%--            margin: 0;--%>
<%--            padding: 0;--%>
<%--            box-sizing: border-box;--%>
<%--        }--%>
<%--        --%>
<%--        body {--%>
<%--            font-family: 'Microsoft YaHei', Arial, sans-serif;--%>
<%--            background-color: #f5f7fa;--%>
<%--        }--%>
<%--        --%>
<%--        .header {--%>
<%--            background: linear-gradient(135deg, #1e3a8a 0%, #1e40af 100%);--%>
<%--            color: white;--%>
<%--            padding: 15px 20px;--%>
<%--            display: flex;--%>
<%--            justify-content: space-between;--%>
<%--            align-items: center;--%>
<%--            box-shadow: 0 2px 4px rgba(0,0,0,0.1);--%>
<%--        }--%>
<%--        --%>
<%--        .header h1 {--%>
<%--            font-size: 20px;--%>
<%--        }--%>
<%--        --%>
<%--        .user-info {--%>
<%--            display: flex;--%>
<%--            align-items: center;--%>
<%--            gap: 15px;--%>
<%--        }--%>
<%--        --%>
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
<%--        --%>
<%--        .logout-btn:hover {--%>
<%--            background: rgba(255,255,255,0.3);--%>
<%--        }--%>
<%--        --%>
<%--        .container {--%>
<%--            max-width: 1200px;--%>
<%--            margin: 20px auto;--%>
<%--            padding: 0 20px;--%>
<%--        }--%>
<%--        --%>
<%--        .breadcrumb {--%>
<%--            margin-bottom: 20px;--%>
<%--            color: #6b7280;--%>
<%--        }--%>
<%--        --%>
<%--        .breadcrumb a {--%>
<%--            color: #1e40af;--%>
<%--            text-decoration: none;--%>
<%--        }--%>
<%--        --%>
<%--        .breadcrumb a:hover {--%>
<%--            text-decoration: underline;--%>
<%--        }--%>
<%--        --%>
<%--        .page-header {--%>
<%--            background: white;--%>
<%--            padding: 20px;--%>
<%--            border-radius: 10px;--%>
<%--            box-shadow: 0 2px 10px rgba(0,0,0,0.1);--%>
<%--            margin-bottom: 20px;--%>
<%--            display: flex;--%>
<%--            justify-content: space-between;--%>
<%--            align-items: center;--%>
<%--        }--%>
<%--        --%>
<%--        .page-title {--%>
<%--            color: #1e40af;--%>
<%--            font-size: 24px;--%>
<%--            font-weight: bold;--%>
<%--        }--%>
<%--        --%>
<%--        .add-btn {--%>
<%--            background: linear-gradient(135deg, #1e40af 0%, #1e3a8a 100%);--%>
<%--            color: white;--%>
<%--            padding: 10px 20px;--%>
<%--            border: none;--%>
<%--            border-radius: 5px;--%>
<%--            text-decoration: none;--%>
<%--            transition: transform 0.2s;--%>
<%--        }--%>
<%--        --%>
<%--        .add-btn:hover {--%>
<%--            transform: translateY(-2px);--%>
<%--        }--%>
<%--        --%>
<%--        .search-section {--%>
<%--            background: white;--%>
<%--            padding: 20px;--%>
<%--            border-radius: 10px;--%>
<%--            box-shadow: 0 2px 10px rgba(0,0,0,0.1);--%>
<%--            margin-bottom: 20px;--%>
<%--        }--%>
<%--        --%>
<%--        .search-form {--%>
<%--            display: flex;--%>
<%--            gap: 15px;--%>
<%--            align-items: center;--%>
<%--            flex-wrap: wrap;--%>
<%--        }--%>
<%--        --%>
<%--        .form-group {--%>
<%--            display: flex;--%>
<%--            flex-direction: column;--%>
<%--            gap: 5px;--%>
<%--        }--%>
<%--        --%>
<%--        .form-group label {--%>
<%--            font-weight: bold;--%>
<%--            color: #374151;--%>
<%--        }--%>
<%--        --%>
<%--        .form-group input,--%>
<%--        .form-group select {--%>
<%--            padding: 8px 12px;--%>
<%--            border: 1px solid #d1d5db;--%>
<%--            border-radius: 5px;--%>
<%--            font-size: 14px;--%>
<%--        }--%>
<%--        --%>
<%--        .search-btn {--%>
<%--            background: #1e40af;--%>
<%--            color: white;--%>
<%--            padding: 8px 16px;--%>
<%--            border: none;--%>
<%--            border-radius: 5px;--%>
<%--            cursor: pointer;--%>
<%--            margin-top: 20px;--%>
<%--        }--%>
<%--        --%>
<%--        .search-btn:hover {--%>
<%--            background: #1e3a8a;--%>
<%--        }--%>
<%--        --%>
<%--        .table-section {--%>
<%--            background: white;--%>
<%--            border-radius: 10px;--%>
<%--            box-shadow: 0 2px 10px rgba(0,0,0,0.1);--%>
<%--            overflow: hidden;--%>
<%--        }--%>
<%--        --%>
<%--        .table {--%>
<%--            width: 100%;--%>
<%--            border-collapse: collapse;--%>
<%--        }--%>
<%--        --%>
<%--        .table th {--%>
<%--            background: #f8fafc;--%>
<%--            padding: 15px;--%>
<%--            text-align: left;--%>
<%--            font-weight: bold;--%>
<%--            color: #374151;--%>
<%--            border-bottom: 1px solid #e5e7eb;--%>
<%--        }--%>
<%--        --%>
<%--        .table td {--%>
<%--            padding: 15px;--%>
<%--            border-bottom: 1px solid #f3f4f6;--%>
<%--            vertical-align: top;--%>
<%--        }--%>
<%--        --%>
<%--        .table tr:hover {--%>
<%--            background-color: #f9fafb;--%>
<%--        }--%>
<%--        --%>
<%--        .task-info {--%>
<%--            display: flex;--%>
<%--            flex-direction: column;--%>
<%--            gap: 5px;--%>
<%--        }--%>
<%--        --%>
<%--        .task-name {--%>
<%--            font-weight: bold;--%>
<%--            color: #1e40af;--%>
<%--            cursor: pointer;--%>
<%--        }--%>
<%--        --%>
<%--        .task-name:hover {--%>
<%--            text-decoration: underline;--%>
<%--        }--%>
<%--        --%>
<%--        .task-details {--%>
<%--            font-size: 12px;--%>
<%--            color: #6b7280;--%>
<%--        }--%>
<%--        --%>
<%--        .status-badge {--%>
<%--            padding: 4px 8px;--%>
<%--            border-radius: 12px;--%>
<%--            font-size: 12px;--%>
<%--            font-weight: bold;--%>
<%--            text-align: center;--%>
<%--            min-width: 60px;--%>
<%--            display: inline-block;--%>
<%--        }--%>
<%--        --%>
<%--        .status-not-started {--%>
<%--            background: #fef3c7;--%>
<%--            color: #92400e;--%>
<%--        }--%>
<%--        --%>
<%--        .status-in-progress {--%>
<%--            background: #dbeafe;--%>
<%--            color: #1e40af;--%>
<%--        }--%>
<%--        --%>
<%--        .status-completed {--%>
<%--            background: #d1fae5;--%>
<%--            color: #065f46;--%>
<%--        }--%>
<%--        --%>
<%--        .btn {--%>
<%--            padding: 6px 12px;--%>
<%--            border: none;--%>
<%--            border-radius: 4px;--%>
<%--            text-decoration: none;--%>
<%--            font-size: 12px;--%>
<%--            cursor: pointer;--%>
<%--            margin-right: 5px;--%>
<%--            display: inline-block;--%>
<%--        }--%>
<%--        --%>
<%--        .btn-primary {--%>
<%--            background: #1e40af;--%>
<%--            color: white;--%>
<%--        }--%>
<%--        --%>
<%--        .btn-primary:hover {--%>
<%--            background: #1e3a8a;--%>
<%--        }--%>
<%--        --%>
<%--        .btn-warning {--%>
<%--            background: #f59e0b;--%>
<%--            color: white;--%>
<%--        }--%>
<%--        --%>
<%--        .btn-warning:hover {--%>
<%--            background: #d97706;--%>
<%--        }--%>
<%--        --%>
<%--        .btn-danger {--%>
<%--            background: #dc2626;--%>
<%--            color: white;--%>
<%--        }--%>
<%--        --%>
<%--        .btn-danger:hover {--%>
<%--            background: #b91c1c;--%>
<%--        }--%>
<%--        --%>
<%--        .empty-state {--%>
<%--            text-align: center;--%>
<%--            padding: 60px 20px;--%>
<%--            color: #6b7280;--%>
<%--        }--%>
<%--        --%>
<%--        .empty-state h3 {--%>
<%--            margin-bottom: 10px;--%>
<%--            color: #374151;--%>
<%--        }--%>
<%--        --%>
<%--        .alert {--%>
<%--            padding: 12px 16px;--%>
<%--            border-radius: 6px;--%>
<%--            margin-bottom: 20px;--%>
<%--        }--%>
<%--        --%>
<%--        .alert-success {--%>
<%--            background: #d1fae5;--%>
<%--            color: #065f46;--%>
<%--            border: 1px solid #a7f3d0;--%>
<%--        }--%>
<%--        --%>
<%--        .alert-error {--%>
<%--            background: #fee2e2;--%>
<%--            color: #991b1b;--%>
<%--            border: 1px solid #fca5a5;--%>
<%--        }--%>
<%--    </style>--%>
<%--</head>--%>
<%--<body>--%>
<%--    <div class="header">--%>
<%--        <h1>政府采购信息化项目绩效评价系统</h1>--%>
<%--        <div class="user-info">--%>
<%--            <span>欢迎，${sessionScope.currentUser.realName}（${sessionScope.currentUser.role == 'ADMIN' ? '系统管理员' : '管理方用户'}）</span>--%>
<%--            <a href="${pageContext.request.contextPath}/login?action=logout" class="logout-btn">退出登录</a>--%>
<%--        </div>--%>
<%--    </div>--%>
<%--    --%>
<%--    <div class="container">--%>
<%--        <div class="breadcrumb">--%>
<%--            <a href="${pageContext.request.contextPath}/dashboard">首页</a> > 评价管理--%>
<%--        </div>--%>
<%--        --%>
<%--        <!-- 成功/错误消息 -->--%>
<%--        <c:if test="${param.success == 'add'}">--%>
<%--            <div class="alert alert-success">评价任务添加成功！</div>--%>
<%--        </c:if>--%>
<%--        <c:if test="${param.success == 'edit'}">--%>
<%--            <div class="alert alert-success">评价任务更新成功！</div>--%>
<%--        </c:if>--%>
<%--        <c:if test="${param.success == 'delete'}">--%>
<%--            <div class="alert alert-success">评价任务删除成功！</div>--%>
<%--        </c:if>--%>
<%--        <c:if test="${param.error == 'delete'}">--%>
<%--            <div class="alert alert-error">删除评价任务失败！</div>--%>
<%--        </c:if>--%>
<%--        --%>
<%--        <div class="page-header">--%>
<%--            <h2 class="page-title">评价任务管理</h2>--%>
<%--            <a href="${pageContext.request.contextPath}/evaluation/add" class="add-btn">+ 创建评价任务</a>--%>
<%--        </div>--%>
<%--        --%>
<%--        <!-- 搜索筛选 -->--%>
<%--        <div class="search-section">--%>
<%--            <form method="get" action="${pageContext.request.contextPath}/evaluation/list" class="search-form">--%>
<%--                <div class="form-group">--%>
<%--                    <label for="status">任务状态</label>--%>
<%--                    <select name="status" id="status">--%>
<%--                        <option value="">全部状态</option>--%>
<%--                        <option value="NOT_STARTED" ${param.status == 'NOT_STARTED' ? 'selected' : ''}>未开始</option>--%>
<%--                        <option value="IN_PROGRESS" ${param.status == 'IN_PROGRESS' ? 'selected' : ''}>进行中</option>--%>
<%--                        <option value="COMPLETED" ${param.status == 'COMPLETED' ? 'selected' : ''}>已完成</option>--%>
<%--                    </select>--%>
<%--                </div>--%>
<%--                <div class="form-group">--%>
<%--                    <label for="keyword">关键词搜索</label>--%>
<%--                    <input type="text" name="keyword" id="keyword" value="${param.keyword}" placeholder="任务名称或项目名称">--%>
<%--                </div>--%>
<%--                <button type="submit" class="search-btn">搜索</button>--%>
<%--            </form>--%>
<%--        </div>--%>
<%--        --%>
<%--        <!-- 评价任务列表 -->--%>
<%--        <div class="table-section">--%>
<%--            <c:choose>--%>
<%--                <c:when test="${empty tasks}">--%>
<%--                    <div class="empty-state">--%>
<%--                        <h3>暂无评价任务</h3>--%>
<%--                        <p>还没有创建任何评价任务，点击上方"创建评价任务"按钮开始创建。</p>--%>
<%--                    </div>--%>
<%--                </c:when>--%>
<%--                <c:otherwise>--%>
<%--                    <table class="table">--%>
<%--                        <thead>--%>
<%--                            <tr>--%>
<%--                                <th>任务信息</th>--%>
<%--                                <th>关联项目</th>--%>
<%--                                <th>评价时间</th>--%>
<%--                                <th>任务状态</th>--%>
<%--                                <th>创建人</th>--%>
<%--                                <th>操作</th>--%>
<%--                            </tr>--%>
<%--                        </thead>--%>
<%--                        <tbody>--%>
<%--                            <c:forEach var="task" items="${tasks}">--%>
<%--                                <tr>--%>
<%--                                    <td>--%>
<%--                                        <div class="task-info">--%>
<%--                                            <div class="task-name" onclick="location.href='${pageContext.request.contextPath}/evaluation/view?id=${task.id}'">${task.taskName}</div>--%>
<%--                                            <div class="task-details">--%>
<%--                                                任务ID：${task.id} | 创建时间：<fmt:formatDate value="${task.createTime}" pattern="yyyy-MM-dd HH:mm"/>--%>
<%--                                            </div>--%>
<%--                                            <c:if test="${not empty task.description}">--%>
<%--                                                <div class="task-details">${task.description}</div>--%>
<%--                                            </c:if>--%>
<%--                                        </div>--%>
<%--                                    </td>--%>
<%--                                    <td>--%>
<%--                                        <div class="task-info">--%>
<%--                                            <div class="task-name">${task.projectName}</div>--%>
<%--                                            <div class="task-details">项目ID：${task.projectId}</div>--%>
<%--                                        </div>--%>
<%--                                    </td>--%>
<%--                                    <td>--%>
<%--                                        <div class="task-details">--%>
<%--                                            开始：<fmt:formatDate value="${task.startTime}" pattern="yyyy-MM-dd HH:mm"/><br>--%>
<%--                                            结束：<fmt:formatDate value="${task.endTime}" pattern="yyyy-MM-dd HH:mm"/>--%>
<%--                                        </div>--%>
<%--                                    </td>--%>
<%--                                    <td>--%>
<%--                                        <c:choose>--%>
<%--                                            <c:when test="${task.status == 'NOT_STARTED'}">--%>
<%--                                                <span class="status-badge status-not-started">未开始</span>--%>
<%--                                            </c:when>--%>
<%--                                            <c:when test="${task.status == 'IN_PROGRESS'}">--%>
<%--                                                <span class="status-badge status-in-progress">进行中</span>--%>
<%--                                            </c:when>--%>
<%--                                            <c:when test="${task.status == 'COMPLETED'}">--%>
<%--                                                <span class="status-badge status-completed">已完成</span>--%>
<%--                                            </c:when>--%>
<%--                                            <c:otherwise>--%>
<%--                                                <span class="status-badge">${task.status}</span>--%>
<%--                                            </c:otherwise>--%>
<%--                                        </c:choose>--%>
<%--                                    </td>--%>
<%--                                    <td>--%>
<%--                                        <div class="task-details">--%>
<%--                                            ${task.creatorName}<br>--%>
<%--                                            <fmt:formatDate value="${task.createTime}" pattern="yyyy-MM-dd"/>--%>
<%--                                        </div>--%>
<%--                                    </td>--%>
<%--                                    <td>--%>
<%--                                        <a href="${pageContext.request.contextPath}/evaluation/view?id=${task.id}" class="btn btn-primary">查看</a>--%>
<%--                                        <a href="${pageContext.request.contextPath}/evaluation/edit?id=${task.id}" class="btn btn-warning">编辑</a>--%>
<%--                                        <a href="${pageContext.request.contextPath}/evaluation/delete?id=${task.id}" --%>
<%--                                           class="btn btn-danger" --%>
<%--                                           onclick="return confirm('确定要删除这个评价任务吗？')">删除</a>--%>
<%--                                    </td>--%>
<%--                                </tr>--%>
<%--                            </c:forEach>--%>
<%--                        </tbody>--%>
<%--                    </table>--%>
<%--                </c:otherwise>--%>
<%--            </c:choose>--%>
<%--        </div>--%>
<%--    </div>--%>
<%--</body>--%>
<%--</html>--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>评价管理 - 政府采购信息化项目绩效评价系统</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Microsoft YaHei', Arial, sans-serif;
            background-color: #fff9f5;
        }

        .header {
            background: linear-gradient(135deg, #e67e22 0%, #d35400 100%);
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
            color: #7f8c8d;
        }

        .breadcrumb a {
            color: #e67e22;
            text-decoration: none;
        }

        .breadcrumb a:hover {
            text-decoration: underline;
            color: #d35400;
        }

        .page-header {
            background: white;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(230, 126, 34, 0.1);
            margin-bottom: 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .page-title {
            color: #d35400;
            font-size: 24px;
            font-weight: bold;
        }

        .add-btn {
            background: linear-gradient(135deg, #e67e22 0%, #d35400 100%);
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 5px;
            text-decoration: none;
            transition: transform 0.2s, box-shadow 0.2s;
            box-shadow: 0 2px 5px rgba(230, 126, 34, 0.3);
        }

        .add-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(230, 126, 34, 0.4);
        }

        .search-section {
            background: white;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(230, 126, 34, 0.1);
            margin-bottom: 20px;
        }

        .search-form {
            display: flex;
            gap: 15px;
            align-items: center;
            flex-wrap: wrap;
        }

        .form-group {
            display: flex;
            flex-direction: column;
            gap: 5px;
        }

        .form-group label {
            font-weight: bold;
            color: #2c3e50;
        }

        .form-group input,
        .form-group select {
            padding: 8px 12px;
            border: 1px solid #e0e0e0;
            border-radius: 5px;
            font-size: 14px;
            transition: border-color 0.3s;
        }

        .form-group input:focus,
        .form-group select:focus {
            outline: none;
            border-color: #e67e22;
            box-shadow: 0 0 0 3px rgba(230, 126, 34, 0.1);
        }

        .search-btn {
            background: #e67e22;
            color: white;
            padding: 8px 16px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            margin-top: 20px;
            transition: background 0.3s;
        }

        .search-btn:hover {
            background: #d35400;
        }

        .table-section {
            background: white;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(230, 126, 34, 0.1);
            overflow: hidden;
        }

        .table {
            width: 100%;
            border-collapse: collapse;
        }

        .table th {
            background: #fef0e6;
            padding: 15px;
            text-align: left;
            font-weight: bold;
            color: #d35400;
            border-bottom: 2px solid #f0e6de;
        }

        .table td {
            padding: 15px;
            border-bottom: 1px solid #f9f0e9;
            vertical-align: top;
        }

        .table tr:hover {
            background-color: #fffaf0;
        }

        .task-info {
            display: flex;
            flex-direction: column;
            gap: 5px;
        }

        .task-name {
            font-weight: bold;
            color: #d35400;
            cursor: pointer;
        }

        .task-name:hover {
            text-decoration: underline;
        }

        .task-details {
            font-size: 12px;
            color: #7f8c8d;
        }

        .status-badge {
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: bold;
            text-align: center;
            min-width: 70px;
            display: inline-block;
        }

        .status-not-started {
            background: #fff3e0;
            color: #e65100;
            border: 1px solid #ffcc80;
        }

        .status-in-progress {
            background: #ffe0b2;
            color: #ff6f00;
            border: 1px solid #ffb74d;
        }

        .status-completed {
            background: #e8f5e9;
            color: #388e3c;
            border: 1px solid #a5d6a7;
        }

        .btn {
            padding: 6px 12px;
            border: none;
            border-radius: 4px;
            text-decoration: none;
            font-size: 12px;
            cursor: pointer;
            margin-right: 5px;
            display: inline-block;
            transition: all 0.3s;
        }

        .btn-primary {
            background: #e67e22;
            color: white;
        }

        .btn-primary:hover {
            background: #d35400;
            transform: translateY(-2px);
            box-shadow: 0 2px 5px rgba(230, 126, 34, 0.3);
        }

        .btn-warning {
            background: #f39c12;
            color: white;
        }

        .btn-warning:hover {
            background: #d35400;
            transform: translateY(-2px);
            box-shadow: 0 2px 5px rgba(230, 126, 34, 0.3);
        }

        .btn-danger {
            background: #e74c3c;
            color: white;
        }

        .btn-danger:hover {
            background: #c0392b;
            transform: translateY(-2px);
            box-shadow: 0 2px 5px rgba(231, 76, 60, 0.3);
        }

        .empty-state {
            text-align: center;
            padding: 60px 20px;
            color: #7f8c8d;
        }

        .empty-state h3 {
            margin-bottom: 10px;
            color: #2c3e50;
        }

        .alert {
            padding: 12px 16px;
            border-radius: 6px;
            margin-bottom: 20px;
        }

        .alert-success {
            background: #e8f5e9;
            color: #388e3c;
            border: 1px solid #c8e6c9;
        }

        .alert-error {
            background: #ffebee;
            color: #c62828;
            border: 1px solid #ffcdd2;
        }

        .action-buttons {
            display: flex;
            gap: 5px;
        }
    </style>
</head>
<body>
<div class="header">
    <h1>政府采购信息化项目绩效评价系统</h1>
    <div class="user-info">
        <span>欢迎，${sessionScope.currentUser.realName}（${sessionScope.currentUser.role == 'ADMIN' ? '系统管理员' : '管理方用户'}）</span>
        <a href="${pageContext.request.contextPath}/login?action=logout" class="logout-btn">退出登录</a>
    </div>
</div>

<div class="container">
    <div class="breadcrumb">
        <a href="${pageContext.request.contextPath}/dashboard">首页</a> > 评价管理
    </div>

    <!-- 成功/错误消息 -->
    <c:if test="${param.success == 'add'}">
        <div class="alert alert-success">评价任务添加成功！</div>
    </c:if>
    <c:if test="${param.success == 'edit'}">
        <div class="alert alert-success">评价任务更新成功！</div>
    </c:if>
    <c:if test="${param.success == 'delete'}">
        <div class="alert alert-success">评价任务删除成功！</div>
    </c:if>
    <c:if test="${param.error == 'delete'}">
        <div class="alert alert-error">删除评价任务失败！</div>
    </c:if>

    <div class="page-header">
        <h2 class="page-title">评价任务管理</h2>
        <a href="${pageContext.request.contextPath}/evaluation/add" class="add-btn">+ 创建评价任务</a>
    </div>

    <!-- 搜索筛选 -->
    <div class="search-section">
        <form method="get" action="${pageContext.request.contextPath}/evaluation/list" class="search-form">
            <div class="form-group">
                <label for="status">任务状态</label>
                <select name="status" id="status">
                    <option value="">全部状态</option>
                    <option value="NOT_STARTED" ${param.status == 'NOT_STARTED' ? 'selected' : ''}>未开始</option>
                    <option value="IN_PROGRESS" ${param.status == 'IN_PROGRESS' ? 'selected' : ''}>进行中</option>
                    <option value="COMPLETED" ${param.status == 'COMPLETED' ? 'selected' : ''}>已完成</option>
                </select>
            </div>
            <div class="form-group">
                <label for="keyword">关键词搜索</label>
                <input type="text" name="keyword" id="keyword" value="${param.keyword}" placeholder="任务名称或项目名称">
            </div>
            <button type="submit" class="search-btn">搜索</button>
        </form>
    </div>

    <!-- 评价任务列表 -->
    <div class="table-section">
        <c:choose>
            <c:when test="${empty tasks}">
                <div class="empty-state">
                    <h3>暂无评价任务</h3>
                    <p>还没有创建任何评价任务，点击上方"创建评价任务"按钮开始创建。</p>
                </div>
            </c:when>
            <c:otherwise>
                <table class="table">
                    <thead>
                    <tr>
                        <th>任务信息</th>
                        <th>关联项目</th>
                        <th>评价时间</th>
                        <th>任务状态</th>
                        <th>创建人</th>
                        <th>操作</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="task" items="${tasks}">
                        <tr>
                            <td>
                                <div class="task-info">
                                    <div class="task-name" onclick="location.href='${pageContext.request.contextPath}/evaluation/view?id=${task.id}'">${task.taskName}</div>
                                    <div class="task-details">
                                        任务ID：${task.id} | 创建时间：<fmt:formatDate value="${task.createTime}" pattern="yyyy-MM-dd HH:mm"/>
                                    </div>
                                    <c:if test="${not empty task.description}">
                                        <div class="task-details">${task.description}</div>
                                    </c:if>
                                </div>
                            </td>
                            <td>
                                <div class="task-info">
                                    <div class="task-name">${task.projectName}</div>
                                    <div class="task-details">项目ID：${task.projectId}</div>
                                </div>
                            </td>
                            <td>
                                <div class="task-details">
                                    开始：<fmt:formatDate value="${task.startTime}" pattern="yyyy-MM-dd HH:mm"/><br>
                                    结束：<fmt:formatDate value="${task.endTime}" pattern="yyyy-MM-dd HH:mm"/>
                                </div>
                            </td>
                            <td>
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
                            </td>
                            <td>
                                <div class="task-details">
                                        ${task.creatorName}<br>
                                    <fmt:formatDate value="${task.createTime}" pattern="yyyy-MM-dd"/>
                                </div>
                            </td>
                            <td>
                                <div class="action-buttons">
                                    <a href="${pageContext.request.contextPath}/evaluation/view?id=${task.id}" class="btn btn-primary">查看</a>
                                    <a href="${pageContext.request.contextPath}/evaluation/edit?id=${task.id}" class="btn btn-warning">编辑</a>
                                    <a href="${pageContext.request.contextPath}/evaluation/delete?id=${task.id}"
                                       class="btn btn-danger"
                                       onclick="return confirm('确定要删除这个评价任务吗？')">删除</a>
                                </div>
                            </td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
            </c:otherwise>
        </c:choose>
    </div>
</div>
</body>
</html>