<%--<%@ page contentType="text/html;charset=UTF-8" language="java" %>--%>
<%--<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>--%>
<%--<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>--%>
<%--<!DOCTYPE html>--%>
<%--<html lang="zh-CN">--%>
<%--<head>--%>
<%--    <meta charset="UTF-8">--%>
<%--    <meta name="viewport" content="width=device-width, initial-scale=1.0">--%>
<%--    <title>编辑评价任务 - 政府采购信息化项目绩效评价系统</title>--%>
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
<%--            max-width: 800px;--%>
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
<%--        }--%>
<%--        --%>
<%--        .page-header h2 {--%>
<%--            color: #1e40af;--%>
<%--            margin: 0;--%>
<%--            font-size: 24px;--%>
<%--            font-weight: bold;--%>
<%--        }--%>
<%--        --%>
<%--        .content-card {--%>
<%--            background: white;--%>
<%--            border-radius: 10px;--%>
<%--            box-shadow: 0 2px 10px rgba(0,0,0,0.1);--%>
<%--            overflow: hidden;--%>
<%--        }--%>
<%--        --%>
<%--        .card-body {--%>
<%--            padding: 30px;--%>
<%--        }--%>
<%--        --%>
<%--        .form-group {--%>
<%--            margin-bottom: 20px;--%>
<%--        }--%>
<%--        --%>
<%--        .form-label {--%>
<%--            display: block;--%>
<%--            margin-bottom: 8px;--%>
<%--            font-weight: bold;--%>
<%--            color: #374151;--%>
<%--        }--%>
<%--        --%>
<%--        .form-control {--%>
<%--            width: 100%;--%>
<%--            padding: 10px 12px;--%>
<%--            border: 1px solid #d1d5db;--%>
<%--            border-radius: 5px;--%>
<%--            font-size: 14px;--%>
<%--            transition: border-color 0.3s;--%>
<%--        }--%>
<%--        --%>
<%--        .form-control:focus {--%>
<%--            outline: none;--%>
<%--            border-color: #1e40af;--%>
<%--            box-shadow: 0 0 0 3px rgba(30, 64, 175, 0.1);--%>
<%--        }--%>
<%--        --%>
<%--        .btn {--%>
<%--            background: linear-gradient(135deg, #1e40af 0%, #1e3a8a 100%);--%>
<%--            color: white;--%>
<%--            padding: 12px 24px;--%>
<%--            border: none;--%>
<%--            border-radius: 5px;--%>
<%--            text-decoration: none;--%>
<%--            display: inline-block;--%>
<%--            transition: transform 0.2s;--%>
<%--            cursor: pointer;--%>
<%--            font-size: 16px;--%>
<%--            margin-right: 10px;--%>
<%--        }--%>
<%--        --%>
<%--        .btn:hover {--%>
<%--            transform: translateY(-2px);--%>
<%--        }--%>
<%--        --%>
<%--        .btn-secondary {--%>
<%--            background: linear-gradient(135deg, #6b7280 0%, #4b5563 100%);--%>
<%--        }--%>
<%--        --%>
<%--        .error-message {--%>
<%--            background: #fee;--%>
<%--            color: #c33;--%>
<%--            padding: 10px;--%>
<%--            border-radius: 5px;--%>
<%--            margin-bottom: 20px;--%>
<%--            border: 1px solid #fcc;--%>
<%--        }--%>
<%--        --%>
<%--        .form-actions {--%>
<%--            text-align: center;--%>
<%--            padding-top: 20px;--%>
<%--            border-top: 1px solid #e5e7eb;--%>
<%--        }--%>
<%--    </style>--%>
<%--</head>--%>
<%--<body>--%>
<%--    <div class="header">--%>
<%--        <h1>政府采购信息化项目绩效评价系统</h1>--%>
<%--        <div class="user-info">--%>
<%--            <span>欢迎，${sessionScope.currentUser.realName}（系统管理员）</span>--%>
<%--            <a href="${pageContext.request.contextPath}/login?action=logout" class="logout-btn">退出登录</a>--%>
<%--        </div>--%>
<%--    </div>--%>
<%--    --%>
<%--    <div class="container">--%>
<%--        <div class="breadcrumb">--%>
<%--            <a href="${pageContext.request.contextPath}/admin/dashboard.jsp">首页</a> > --%>
<%--            <a href="${pageContext.request.contextPath}/evaluation/list">评价管理</a> > --%>
<%--            编辑任务--%>
<%--        </div>--%>
<%--        --%>
<%--        <div class="page-header">--%>
<%--            <h2>编辑评价任务</h2>--%>
<%--        </div>--%>
<%--        --%>
<%--        <div class="content-card">--%>
<%--            <div class="card-body">--%>
<%--                <c:if test="${not empty error}">--%>
<%--                    <div class="error-message">${error}</div>--%>
<%--                </c:if>--%>
<%--                --%>
<%--                <form action="${pageContext.request.contextPath}/evaluation/edit" method="post">--%>
<%--                    <input type="hidden" name="id" value="${task.id}">--%>
<%--                    --%>
<%--                    <div class="form-group">--%>
<%--                        <label class="form-label" for="taskName">任务名称 *</label>--%>
<%--                        <input type="text" id="taskName" name="taskName" class="form-control" --%>
<%--                               value="${task.taskName}" required>--%>
<%--                    </div>--%>
<%--                    --%>
<%--                    <div class="form-group">--%>
<%--                        <label class="form-label" for="projectId">关联项目 *</label>--%>
<%--                        <select id="projectId" name="projectId" class="form-control" required>--%>
<%--                            <option value="">请选择项目</option>--%>
<%--                            <c:forEach var="project" items="${projects}">--%>
<%--                                <option value="${project.id}" ${project.id == task.projectId ? 'selected' : ''}>--%>
<%--                                    ${project.projectName} (${project.projectCode})--%>
<%--                                </option>--%>
<%--                            </c:forEach>--%>
<%--                        </select>--%>
<%--                    </div>--%>
<%--                    --%>
<%--                    <div class="form-group">--%>
<%--                        <label class="form-label" for="startTime">开始时间 *</label>--%>
<%--                        <input type="datetime-local" id="startTime" name="startTime" class="form-control" --%>
<%--                               value="<fmt:formatDate value='${task.startTime}' pattern='yyyy-MM-dd'/>T<fmt:formatDate value='${task.startTime}' pattern='HH:mm'/>" required>--%>
<%--                    </div>--%>
<%--                    --%>
<%--                    <div class="form-group">--%>
<%--                        <label class="form-label" for="endTime">结束时间 *</label>--%>
<%--                        <input type="datetime-local" id="endTime" name="endTime" class="form-control" --%>
<%--                               value="<fmt:formatDate value='${task.endTime}' pattern='yyyy-MM-dd'/>T<fmt:formatDate value='${task.endTime}' pattern='HH:mm'/>" required>--%>
<%--                    </div>--%>
<%--                    --%>
<%--                    <div class="form-group">--%>
<%--                        <label class="form-label" for="status">任务状态</label>--%>
<%--                        <select id="status" name="status" class="form-control">--%>
<%--                            <option value="NOT_STARTED" ${task.status == 'NOT_STARTED' ? 'selected' : ''}>未开始</option>--%>
<%--                            <option value="IN_PROGRESS" ${task.status == 'IN_PROGRESS' ? 'selected' : ''}>进行中</option>--%>
<%--                            <option value="COMPLETED" ${task.status == 'COMPLETED' ? 'selected' : ''}>已完成</option>--%>
<%--                        </select>--%>
<%--                    </div>--%>
<%--                    --%>
<%--                    <div class="form-group">--%>
<%--                        <label class="form-label" for="description">任务描述</label>--%>
<%--                        <textarea id="description" name="description" class="form-control" rows="4" --%>
<%--                                  placeholder="请输入任务描述...">${task.description}</textarea>--%>
<%--                    </div>--%>
<%--                    --%>
<%--                    <div class="form-actions">--%>
<%--                        <button type="submit" class="btn">保存修改</button>--%>
<%--                        <a href="${pageContext.request.contextPath}/evaluation/list" class="btn btn-secondary">取消</a>--%>
<%--                    </div>--%>
<%--                </form>--%>
<%--            </div>--%>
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
    <title>编辑评价任务 - 政府采购信息化项目绩效评价系统</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Microsoft YaHei', Arial, sans-serif;
            background-color: #fef6f0;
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
            max-width: 800px;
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
        }

        .page-header h2 {
            color: #d35400;
            margin: 0;
            font-size: 24px;
            font-weight: bold;
        }

        .content-card {
            background: white;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(230, 126, 34, 0.1);
            overflow: hidden;
        }

        .card-body {
            padding: 30px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-label {
            display: block;
            margin-bottom: 8px;
            font-weight: bold;
            color: #2c3e50;
        }

        .form-control {
            width: 100%;
            padding: 10px 12px;
            border: 1px solid #e0e0e0;
            border-radius: 5px;
            font-size: 14px;
            transition: border-color 0.3s, box-shadow 0.3s;
        }

        .form-control:focus {
            outline: none;
            border-color: #e67e22;
            box-shadow: 0 0 0 3px rgba(230, 126, 34, 0.1);
        }

        .btn {
            background: linear-gradient(135deg, #e67e22 0%, #d35400 100%);
            color: white;
            padding: 12px 24px;
            border: none;
            border-radius: 5px;
            text-decoration: none;
            display: inline-block;
            transition: transform 0.2s, box-shadow 0.2s;
            cursor: pointer;
            font-size: 16px;
            margin-right: 10px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }

        .btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(0,0,0,0.15);
        }

        .btn-secondary {
            background: linear-gradient(135deg, #95a5a6 0%, #7f8c8d 100%);
        }

        .error-message {
            background: #fff0e6;
            color: #e74c3c;
            padding: 15px;
            border-radius: 5px;
            margin-bottom: 25px;
            border-left: 4px solid #e74c3c;
            font-weight: 500;
        }

        .form-actions {
            text-align: center;
            padding-top: 20px;
            border-top: 1px solid #f0e6de;
            margin-top: 15px;
        }

        .card-header {
            background: #fef0e6;
            padding: 15px 20px;
            border-bottom: 1px solid #f0e6de;
            font-weight: bold;
            color: #d35400;
        }

        .required-indicator {
            color: #e74c3c;
            margin-left: 3px;
        }

        select.form-control:focus,
        textarea.form-control:focus {
            border-color: #e67e22;
            box-shadow: 0 0 0 3px rgba(230, 126, 34, 0.1);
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
        编辑任务
    </div>

    <div class="page-header">
        <h2>编辑评价任务</h2>
    </div>

    <div class="content-card">
        <div class="card-header">任务信息</div>
        <div class="card-body">
            <c:if test="${not empty error}">
                <div class="error-message">${error}</div>
            </c:if>

            <form action="${pageContext.request.contextPath}/evaluation/edit" method="post">
                <input type="hidden" name="id" value="${task.id}">

                <div class="form-group">
                    <label class="form-label" for="taskName">
                        任务名称 <span class="required-indicator">*</span>
                    </label>
                    <input type="text" id="taskName" name="taskName" class="form-control"
                           value="${task.taskName}" required>
                </div>

                <div class="form-group">
                    <label class="form-label" for="projectId">
                        关联项目 <span class="required-indicator">*</span>
                    </label>
                    <select id="projectId" name="projectId" class="form-control" required>
                        <option value="">请选择项目</option>
                        <c:forEach var="project" items="${projects}">
                            <option value="${project.id}" ${project.id == task.projectId ? 'selected' : ''}>
                                    ${project.projectName} (${project.projectCode})
                            </option>
                        </c:forEach>
                    </select>
                </div>

                <div class="form-group">
                    <label class="form-label" for="startTime">
                        开始时间 <span class="required-indicator">*</span>
                    </label>
                    <input type="datetime-local" id="startTime" name="startTime" class="form-control"
                           value="<fmt:formatDate value='${task.startTime}' pattern='yyyy-MM-dd'/>T<fmt:formatDate value='${task.startTime}' pattern='HH:mm'/>" required>
                </div>

                <div class="form-group">
                    <label class="form-label" for="endTime">
                        结束时间 <span class="required-indicator">*</span>
                    </label>
                    <input type="datetime-local" id="endTime" name="endTime" class="form-control"
                           value="<fmt:formatDate value='${task.endTime}' pattern='yyyy-MM-dd'/>T<fmt:formatDate value='${task.endTime}' pattern='HH:mm'/>" required>
                </div>

                <div class="form-group">
                    <label class="form-label" for="status">任务状态</label>
                    <select id="status" name="status" class="form-control">
                        <option value="NOT_STARTED" ${task.status == 'NOT_STARTED' ? 'selected' : ''}>未开始</option>
                        <option value="IN_PROGRESS" ${task.status == 'IN_PROGRESS' ? 'selected' : ''}>进行中</option>
                        <option value="COMPLETED" ${task.status == 'COMPLETED' ? 'selected' : ''}>已完成</option>
                    </select>
                </div>

                <div class="form-group">
                    <label class="form-label" for="description">任务描述</label>
                    <textarea id="description" name="description" class="form-control" rows="4"
                              placeholder="请输入任务描述...">${task.description}</textarea>
                </div>

                <div class="form-actions">
                    <button type="submit" class="btn">保存修改</button>
                    <a href="${pageContext.request.contextPath}/evaluation/list" class="btn btn-secondary">取消</a>
                </div>
            </form>
        </div>
    </div>
</div>
</body>
</html>