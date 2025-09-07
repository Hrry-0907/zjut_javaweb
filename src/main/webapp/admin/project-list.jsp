<%--<%@ page contentType="text/html;charset=UTF-8" language="java" %>--%>
<%--<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>--%>
<%--<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>--%>
<%--<!DOCTYPE html>--%>
<%--<html lang="zh-CN">--%>
<%--<head>--%>
<%--    <meta charset="UTF-8">--%>
<%--    <meta name="viewport" content="width=device-width, initial-scale=1.0">--%>
<%--    <title>项目管理 - 政府采购信息化项目绩效评价系统</title>--%>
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
<%--            max-width: 1400px;--%>
<%--            margin: 20px auto;--%>
<%--            padding: 0 20px;--%>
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
<%--            flex-wrap: wrap;--%>
<%--            gap: 15px;--%>
<%--        }--%>
<%--        --%>
<%--        .page-header h2 {--%>
<%--            color: #333;--%>
<%--            margin: 0;--%>
<%--        }--%>
<%--        --%>
<%--        .search-filters {--%>
<%--            display: flex;--%>
<%--            gap: 10px;--%>
<%--            align-items: center;--%>
<%--            flex-wrap: wrap;--%>
<%--        }--%>
<%--        --%>
<%--        .search-form {--%>
<%--            display: flex;--%>
<%--            gap: 10px;--%>
<%--            align-items: center;--%>
<%--        }--%>
<%--        --%>
<%--        .search-form input,--%>
<%--        .search-form select {--%>
<%--            padding: 8px 12px;--%>
<%--            border: 1px solid #ddd;--%>
<%--            border-radius: 5px;--%>
<%--            font-size: 14px;--%>
<%--        }--%>
<%--        --%>
<%--        .btn {--%>
<%--            background: linear-gradient(135deg, #1e40af 0%, #1e3a8a 100%);--%>
<%--            color: white;--%>
<%--            padding: 10px 20px;--%>
<%--            border: none;--%>
<%--            border-radius: 5px;--%>
<%--            text-decoration: none;--%>
<%--            display: inline-block;--%>
<%--            transition: transform 0.2s;--%>
<%--            cursor: pointer;--%>
<%--            font-size: 14px;--%>
<%--        }--%>
<%--        --%>
<%--        .btn:hover {--%>
<%--            transform: translateY(-2px);--%>
<%--        }--%>
<%--        --%>
<%--        .btn-danger {--%>
<%--            background: linear-gradient(135deg, #ff6b6b 0%, #ee5a52 100%);--%>
<%--        }--%>
<%--        --%>
<%--        .btn-small {--%>
<%--            padding: 5px 10px;--%>
<%--            font-size: 12px;--%>
<%--            margin: 0 2px;--%>
<%--        }--%>
<%--        --%>
<%--        .content-card {--%>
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
<%--        .table th,--%>
<%--        .table td {--%>
<%--            padding: 12px;--%>
<%--            text-align: left;--%>
<%--            border-bottom: 1px solid #eee;--%>
<%--        }--%>
<%--        --%>
<%--        .table th {--%>
<%--            background: #f8f9fa;--%>
<%--            font-weight: 600;--%>
<%--            color: #333;--%>
<%--        }--%>
<%--        --%>
<%--        .table tr:hover {--%>
<%--            background: #f8f9fa;--%>
<%--        }--%>
<%--        --%>
<%--        .status-active {--%>
<%--            color: #28a745;--%>
<%--            font-weight: bold;--%>
<%--        }--%>
<%--        --%>
<%--        .status-inactive {--%>
<%--            color: #dc3545;--%>
<%--            font-weight: bold;--%>
<%--        }--%>
<%--        --%>
<%--        .breadcrumb {--%>
<%--            margin-bottom: 20px;--%>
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
<%--        .project-name-link {--%>
<%--            color: #1e40af;--%>
<%--            text-decoration: none;--%>
<%--            font-weight: 500;--%>
<%--        }--%>
<%--        --%>
<%--        .project-name-link:hover {--%>
<%--            text-decoration: underline;--%>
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
<%--        .project-type-badge {--%>
<%--            padding: 4px 8px;--%>
<%--            border-radius: 4px;--%>
<%--            font-size: 12px;--%>
<%--            font-weight: 500;--%>
<%--        }--%>
<%--        --%>
<%--        .type-system {--%>
<%--            background: #e3f2fd;--%>
<%--            color: #1976d2;--%>
<%--        }--%>
<%--        --%>
<%--        .type-application {--%>
<%--            background: #f3e5f5;--%>
<%--            color: #7b1fa2;--%>
<%--        }--%>
<%--        --%>
<%--        .type-infrastructure {--%>
<%--            background: #e8f5e8;--%>
<%--            color: #388e3c;--%>
<%--        }--%>
<%--        --%>
<%--        .type-other {--%>
<%--            background: #fff3e0;--%>
<%--            color: #f57c00;--%>
<%--        }--%>
<%--        --%>
<%--        .budget-amount {--%>
<%--            font-weight: 500;--%>
<%--            color: #2e7d32;--%>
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
<%--            <a href="${pageContext.request.contextPath}/admin/dashboard.jsp">首页</a> > 项目管理--%>
<%--        </div>--%>
<%--        --%>
<%--        <div class="page-header">--%>
<%--            <h2>项目管理</h2>--%>
<%--            <div class="search-filters">--%>
<%--                <form class="search-form" method="get" action="${pageContext.request.contextPath}/project/list">--%>
<%--                    <input type="text" name="keyword" value="${keyword}" placeholder="搜索项目名称、编号或描述">--%>
<%--                    <button type="submit" class="btn">搜索</button>--%>
<%--                </form>--%>
<%--                --%>
<%--                <form class="search-form" method="get" action="${pageContext.request.contextPath}/project/list">--%>
<%--                    <select name="departmentId" onchange="this.form.submit()">--%>
<%--                        <option value="">所有部门</option>--%>
<%--                        <c:forEach var="dept" items="${departments}">--%>
<%--                            <option value="${dept.id}" ${selectedDepartmentId == dept.id ? 'selected' : ''}>--%>
<%--                                ${dept.deptName}--%>
<%--                            </option>--%>
<%--                        </c:forEach>--%>
<%--                    </select>--%>
<%--                </form>--%>
<%--                --%>
<%--                <a href="${pageContext.request.contextPath}/project/add" class="btn">添加项目</a>--%>
<%--            </div>--%>
<%--        </div>--%>
<%--        --%>
<%--        <c:if test="${not empty error}">--%>
<%--            <div class="error-message">--%>
<%--                ${error}--%>
<%--            </div>--%>
<%--        </c:if>--%>
<%--        --%>
<%--        <div class="content-card">--%>
<%--            <table class="table">--%>
<%--                <thead>--%>
<%--                    <tr>--%>
<%--                        <th>ID</th>--%>
<%--                        <th>项目编号</th>--%>
<%--                        <th>项目名称</th>--%>
<%--                        <th>项目类型</th>--%>
<%--                        <th>所属部门</th>--%>
<%--                        <th>项目经理</th>--%>
<%--                        <th>预算金额</th>--%>
<%--                        <th>开始日期</th>--%>
<%--                        <th>结束日期</th>--%>
<%--                        <th>状态</th>--%>
<%--                        <th>操作</th>--%>
<%--                    </tr>--%>
<%--                </thead>--%>
<%--                <tbody>--%>
<%--                    <c:forEach var="project" items="${projects}">--%>
<%--                        <tr>--%>
<%--                            <td>${project.id}</td>--%>
<%--                            <td>${project.projectCode}</td>--%>
<%--                            <td>--%>
<%--                                <a href="${pageContext.request.contextPath}/project/view?id=${project.id}" --%>
<%--                                   class="project-name-link" title="查看项目详情">--%>
<%--                                    ${project.projectName}--%>
<%--                                </a>--%>
<%--                            </td>--%>
<%--                            <td>--%>
<%--                                <c:choose>--%>
<%--                                    <c:when test="${project.projectType == '系统开发'}">--%>
<%--                                        <span class="project-type-badge type-system">系统开发</span>--%>
<%--                                    </c:when>--%>
<%--                                    <c:when test="${project.projectType == '应用软件'}">--%>
<%--                                        <span class="project-type-badge type-application">应用软件</span>--%>
<%--                                    </c:when>--%>
<%--                                    <c:when test="${project.projectType == '基础设施'}">--%>
<%--                                        <span class="project-type-badge type-infrastructure">基础设施</span>--%>
<%--                                    </c:when>--%>
<%--                                    <c:otherwise>--%>
<%--                                        <span class="project-type-badge type-other">${project.projectType}</span>--%>
<%--                                    </c:otherwise>--%>
<%--                                </c:choose>--%>
<%--                            </td>--%>
<%--                            <td>${project.departmentName != null ? project.departmentName : '-'}</td>--%>
<%--                            <td>${project.projectManager != null ? project.projectManager : '-'}</td>--%>
<%--                            <td>--%>
<%--                                <c:if test="${project.budget != null}">--%>
<%--                                    <span class="budget-amount">--%>
<%--                                        <fmt:formatNumber value="${project.budget}" pattern="#,##0.00"/>万元--%>
<%--                                    </span>--%>
<%--                                </c:if>--%>
<%--                                <c:if test="${project.budget == null}">-</c:if>--%>
<%--                            </td>--%>
<%--                            <td>${project.startDate != null ? project.startDate : '-'}</td>--%>
<%--                            <td>${project.endDate != null ? project.endDate : '-'}</td>--%>
<%--                            <td>--%>
<%--                                <c:choose>--%>
<%--                                    <c:when test="${project.status == 1}">--%>
<%--                                        <span class="status-active">进行中</span>--%>
<%--                                    </c:when>--%>
<%--                                    <c:when test="${project.status == 2}">--%>
<%--                                        <span class="status-active">已完成</span>--%>
<%--                                    </c:when>--%>
<%--                                    <c:when test="${project.status == 3}">--%>
<%--                                        <span class="status-inactive">已暂停</span>--%>
<%--                                    </c:when>--%>
<%--                                    <c:otherwise>--%>
<%--                                        <span class="status-inactive">未知</span>--%>
<%--                                    </c:otherwise>--%>
<%--                                </c:choose>--%>
<%--                            </td>--%>
<%--                            <td>--%>
<%--                                <a href="${pageContext.request.contextPath}/project/view?id=${project.id}" --%>
<%--                                   class="btn btn-small">查看</a>--%>
<%--                                <a href="${pageContext.request.contextPath}/project/edit?id=${project.id}" --%>
<%--                                   class="btn btn-small">编辑</a>--%>
<%--                                <a href="${pageContext.request.contextPath}/project/delete?id=${project.id}" --%>
<%--                                   class="btn btn-danger btn-small"--%>
<%--                                   onclick="return confirm('确定要删除这个项目吗？')">删除</a>--%>
<%--                            </td>--%>
<%--                        </tr>--%>
<%--                    </c:forEach>--%>
<%--                    <c:if test="${empty projects}">--%>
<%--                        <tr>--%>
<%--                            <td colspan="11" style="text-align: center; color: #666; padding: 40px;">--%>
<%--                                <c:choose>--%>
<%--                                    <c:when test="${not empty keyword}">--%>
<%--                                        没有找到匹配的项目--%>
<%--                                    </c:when>--%>
<%--                                    <c:when test="${not empty selectedDepartmentId}">--%>
<%--                                        该部门暂无项目--%>
<%--                                    </c:when>--%>
<%--                                    <c:otherwise>--%>
<%--                                        暂无项目数据--%>
<%--                                    </c:otherwise>--%>
<%--                                </c:choose>--%>
<%--                            </td>--%>
<%--                        </tr>--%>
<%--                    </c:if>--%>
<%--                </tbody>--%>
<%--            </table>--%>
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
    <title>项目管理 - 政府采购信息化项目绩效评价系统</title>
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
            max-width: 1400px;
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
            box-shadow: 0 5px 20px rgba(230, 126, 34, 0.15);
            margin-bottom: 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
        }

        .page-header h2 {
            color: #d35400;
            margin: 0;
            font-size: 24px;
            font-weight: bold;
        }

        .search-filters {
            display: flex;
            gap: 15px;
            align-items: center;
            flex-wrap: wrap;
        }

        .search-form {
            display: flex;
            gap: 10px;
            align-items: center;
        }

        .search-form input,
        .search-form select {
            padding: 10px 15px;
            border: 1px solid #ffd8c2;
            border-radius: 50px;
            font-size: 14px;
            background: #fff6f2;
            color: #5c3d10;
        }

        .search-form input:focus,
        .search-form select:focus {
            outline: none;
            border-color: #ff9c33;
            box-shadow: 0 0 0 3px rgba(255, 159, 0, 0.25);
        }

        .btn {
            background: linear-gradient(135deg, #e67e22 0%, #d35400 100%);
            color: white;
            padding: 12px 25px;
            border: none;
            border-radius: 50px;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            transition: transform 0.2s, box-shadow 0.2s;
            cursor: pointer;
            font-size: 14px;
            font-weight: 600;
            box-shadow: 0 5px 15px rgba(222, 90, 0, 0.3);
        }

        .btn:hover {
            transform: translateY(-4px);
            box-shadow: 0 9px 20px rgba(222, 90, 0, 0.4);
        }

        .btn-danger {
            background: linear-gradient(135deg, #e74c3c 0%, #c0392b 100%);
        }

        .btn-small {
            padding: 8px 15px;
            font-size: 13px;
            margin: 0 2px;
        }

        .content-card {
            background: white;
            border-radius: 10px;
            box-shadow: 0 5px 20px rgba(230, 126, 34, 0.15);
            overflow: hidden;
        }

        .table {
            width: 100%;
            border-collapse: collapse;
        }

        .table th,
        .table td {
            padding: 15px;
            text-align: left;
            border-bottom: 1px solid #ffe5d8;
        }

        .table th {
            background: linear-gradient(to bottom, #fff5e6, #ffe5cc);
            color: var(--dark-orange);
            font-weight: 600;
            font-size: 15px;
        }

        .table tr {
            transition: background 0.3s ease;
        }

        .table tr:hover {
            background: #fffaf0;
        }

        .status-active {
            color: #28a745;
            font-weight: bold;
        }

        .status-inactive {
            color: #dc3545;
            font-weight: bold;
        }

        .project-name-link {
            color: #d35400;
            text-decoration: none;
            font-weight: 600;
        }

        .project-name-link:hover {
            text-decoration: underline;
            color: #e67e22;
        }

        .error-message {
            background: #fff0e6;
            color: #e74c3c;
            padding: 15px;
            border-radius: 8px;
            margin-bottom: 25px;
            border-left: 4px solid #e74c3c;
            font-weight: 500;
        }

        .project-type-badge {
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 13px;
            font-weight: 500;
            display: inline-block;
        }

        .type-system {
            background: rgba(255, 159, 0, 0.15);
            color: #d35400;
        }

        .type-application {
            background: rgba(255, 193, 7, 0.15);
            color: #e67e22;
        }

        .type-infrastructure {
            background: rgba(40, 167, 69, 0.15);
            color: #28a745;
        }

        .type-other {
            background: rgba(108, 117, 125, 0.15);
            color: #6c757d;
        }

        .budget-amount {
            font-weight: 600;
            color: #d35400;
        }

        .action-buttons {
            display: flex;
            gap: 8px;
        }

        .empty-state {
            text-align: center;
            padding: 60px 20px;
            color: #8a4e0f;
        }

        .empty-state h3 {
            margin-bottom: 15px;
            color: #d35400;
        }

        .empty-state p {
            margin-bottom: 20px;
        }

        .btn-icon {
            display: inline-flex;
            align-items: center;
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
        <a href="${pageContext.request.contextPath}/admin/dashboard.jsp">首页</a> > 项目管理
    </div>

    <div class="page-header">
        <h2>项目管理</h2>
        <div class="search-filters">
            <form class="search-form" method="get" action="${pageContext.request.contextPath}/project/list">
                <input type="text" name="keyword" value="${keyword}" placeholder="搜索项目名称、编号或描述">
                <button type="submit" class="btn">搜索</button>
            </form>

            <form class="search-form" method="get" action="${pageContext.request.contextPath}/project/list">
                <select name="departmentId" onchange="this.form.submit()">
                    <option value="">所有部门</option>
                    <c:forEach var="dept" items="${departments}">
                        <option value="${dept.id}" ${selectedDepartmentId == dept.id ? 'selected' : ''}>
                                ${dept.deptName}
                        </option>
                    </c:forEach>
                </select>
            </form>

            <a href="${pageContext.request.contextPath}/project/add" class="btn">
                <i class="fas fa-plus"></i> 添加项目
            </a>
        </div>
    </div>

    <c:if test="${not empty error}">
        <div class="error-message">
            <i class="fas fa-exclamation-triangle"></i> ${error}
        </div>
    </c:if>

    <div class="content-card">
        <c:choose>
            <c:when test="${not empty projects}">
                <table class="table">
                    <thead>
                    <tr>
                        <th>ID</th>
                        <th>项目编号</th>
                        <th>项目名称</th>
                        <th>项目类型</th>
                        <th>所属部门</th>
                        <th>项目经理</th>
                        <th>预算金额</th>
                        <th>开始日期</th>
                        <th>结束日期</th>
                        <th>状态</th>
                        <th>操作</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="project" items="${projects}">
                        <tr>
                            <td>${project.id}</td>
                            <td>${project.projectCode}</td>
                            <td>
                                <a href="${pageContext.request.contextPath}/project/view?id=${project.id}"
                                   class="project-name-link" title="查看项目详情">
                                        ${project.projectName}
                                </a>
                            </td>
                            <td>
                                <c:choose>
                                    <c:when test="${project.projectType == '系统开发'}">
                                        <span class="project-type-badge type-system">系统开发</span>
                                    </c:when>
                                    <c:when test="${project.projectType == '应用软件'}">
                                        <span class="project-type-badge type-application">应用软件</span>
                                    </c:when>
                                    <c:when test="${project.projectType == '基础设施'}">
                                        <span class="project-type-badge type-infrastructure">基础设施</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="project-type-badge type-other">${project.projectType}</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td>${project.departmentName != null ? project.departmentName : '-'}</td>
                            <td>${project.projectManager != null ? project.projectManager : '-'}</td>
                            <td>
                                <c:if test="${project.budget != null}">
                                            <span class="budget-amount">
                                                <fmt:formatNumber value="${project.budget}" pattern="#,##0.00"/>万元
                                            </span>
                                </c:if>
                                <c:if test="${project.budget == null}">-</c:if>
                            </td>
                            <td>${project.startDate != null ? project.startDate : '-'}</td>
                            <td>${project.endDate != null ? project.endDate : '-'}</td>
                            <td>
                                <c:choose>
                                    <c:when test="${project.status == 1}">
                                        <span class="status-active">进行中</span>
                                    </c:when>
                                    <c:when test="${project.status == 2}">
                                        <span class="status-active">已完成</span>
                                    </c:when>
                                    <c:when test="${project.status == 3}">
                                        <span class="status-inactive">已暂停</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="status-inactive">未知</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td>
                                <div class="action-buttons">
                                    <a href="${pageContext.request.contextPath}/project/view?id=${project.id}"
                                       class="btn btn-small btn-icon">
                                        <i class="fas fa-eye"></i> 查看
                                    </a>
                                    <a href="${pageContext.request.contextPath}/project/edit?id=${project.id}"
                                       class="btn btn-small btn-icon">
                                        <i class="fas fa-edit"></i> 编辑
                                    </a>
                                    <a href="${pageContext.request.contextPath}/project/delete?id=${project.id}"
                                       class="btn btn-danger btn-small btn-icon"
                                       onclick="return confirm('确定要删除这个项目吗？')">
                                        <i class="fas fa-trash-alt"></i> 删除
                                    </a>
                                </div>
                            </td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
            </c:when>
            <c:otherwise>
                <div class="empty-state">
                    <h3>暂无项目数据</h3>
                    <p>
                        <c:choose>
                            <c:when test="${not empty keyword}">
                                没有找到匹配的项目
                            </c:when>
                            <c:when test="${not empty selectedDepartmentId}">
                                该部门暂无项目
                            </c:when>
                            <c:otherwise>
                                还没有添加任何项目
                            </c:otherwise>
                        </c:choose>
                    </p>
                    <a href="${pageContext.request.contextPath}/project/add" class="btn">
                        <i class="fas fa-plus"></i> 添加新项目
                    </a>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</div>

<!-- Font Awesome 图标库 -->
<script src="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/js/all.min.js"></script>
</body>
</html>