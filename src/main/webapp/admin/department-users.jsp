<%--<%@ page contentType="text/html;charset=UTF-8" language="java" %>--%>
<%--<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>--%>
<%--<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>--%>
<%--<!DOCTYPE html>--%>
<%--<html lang="zh-CN">--%>
<%--<head>--%>
<%--    <meta charset="UTF-8">--%>
<%--    <meta name="viewport" content="width=device-width, initial-scale=1.0">--%>
<%--    <title>部门成员 - 政府采购信息化项目绩效评价系统</title>--%>
<%--    <style>--%>
<%--        * {--%>
<%--            margin: 0;--%>
<%--            padding: 0;--%>
<%--            box-sizing: border-box;--%>
<%--        }--%>
<%--        --%>
<%--        body {--%>
<%--            font-family: 'Microsoft YaHei', Arial, sans-serif;--%>
<%--            background-color: #f0f8ff;--%>
<%--        }--%>
<%--        --%>
<%--        .header {--%>
<%--            background: linear-gradient(135deg, #87ceeb 0%, #4682b4 100%);--%>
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
<%--        }--%>
<%--        --%>
<%--        .breadcrumb a {--%>
<%--            color: #4682b4;--%>
<%--            text-decoration: none;--%>
<%--        }--%>
<%--        --%>
<%--        .breadcrumb a:hover {--%>
<%--            text-decoration: underline;--%>
<%--        }--%>
<%--        --%>
<%--        .dept-info-card {--%>
<%--            background: white;--%>
<%--            padding: 20px;--%>
<%--            border-radius: 10px;--%>
<%--            box-shadow: 0 2px 10px rgba(0,0,0,0.1);--%>
<%--            margin-bottom: 20px;--%>
<%--        }--%>
<%--        --%>
<%--        .dept-info-card h2 {--%>
<%--            color: #333;--%>
<%--            margin-bottom: 15px;--%>
<%--        }--%>
<%--        --%>
<%--        .dept-details {--%>
<%--            display: grid;--%>
<%--            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));--%>
<%--            gap: 15px;--%>
<%--        }--%>
<%--        --%>
<%--        .dept-detail-item {--%>
<%--            display: flex;--%>
<%--            align-items: center;--%>
<%--        }--%>
<%--        --%>
<%--        .dept-detail-label {--%>
<%--            font-weight: 500;--%>
<%--            color: #666;--%>
<%--            margin-right: 10px;--%>
<%--            min-width: 80px;--%>
<%--        }--%>
<%--        --%>
<%--        .dept-detail-value {--%>
<%--            color: #333;--%>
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
<%--        .page-header h2 {--%>
<%--            color: #333;--%>
<%--            margin: 0;--%>
<%--        }--%>
<%--        --%>
<%--        .btn {--%>
<%--            background: linear-gradient(135deg, #87ceeb 0%, #4682b4 100%);--%>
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
<%--        .role-badge {--%>
<%--            padding: 4px 8px;--%>
<%--            border-radius: 4px;--%>
<%--            font-size: 12px;--%>
<%--            font-weight: 500;--%>
<%--        }--%>
<%--        --%>
<%--        .role-admin {--%>
<%--            background: #e3f2fd;--%>
<%--            color: #1976d2;--%>
<%--        }--%>
<%--        --%>
<%--        .role-manager {--%>
<%--            background: #f3e5f5;--%>
<%--            color: #7b1fa2;--%>
<%--        }--%>
<%--        --%>
<%--        .role-evaluator {--%>
<%--            background: #e8f5e8;--%>
<%--            color: #388e3c;--%>
<%--        }--%>
<%--        --%>
<%--        .empty-state {--%>
<%--            text-align: center;--%>
<%--            color: #666;--%>
<%--            padding: 40px;--%>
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
<%--            <a href="${pageContext.request.contextPath}/admin/dashboard.jsp">首页</a> > --%>
<%--            <a href="${pageContext.request.contextPath}/department/list">部门管理</a> > --%>
<%--            ${department.deptName} > 部门成员--%>
<%--        </div>--%>
<%--        --%>
<%--        <div class="dept-info-card">--%>
<%--            <h2>${department.deptName} - 部门信息</h2>--%>
<%--            <div class="dept-details">--%>
<%--                <div class="dept-detail-item">--%>
<%--                    <span class="dept-detail-label">部门编号：</span>--%>
<%--                    <span class="dept-detail-value">${department.deptCode}</span>--%>
<%--                </div>--%>
<%--                <div class="dept-detail-item">--%>
<%--                    <span class="dept-detail-label">负责人：</span>--%>
<%--                    <span class="dept-detail-value">${department.leaderName != null ? department.leaderName : '未设置'}</span>--%>
<%--                </div>--%>
<%--                <div class="dept-detail-item">--%>
<%--                    <span class="dept-detail-label">联系电话：</span>--%>
<%--                    <span class="dept-detail-value">${department.leaderPhone != null ? department.leaderPhone : '未设置'}</span>--%>
<%--                </div>--%>
<%--                <div class="dept-detail-item">--%>
<%--                    <span class="dept-detail-label">创建时间：</span>--%>
<%--                    <span class="dept-detail-value">--%>
<%--                        <fmt:formatDate value="${department.createTime}" pattern="yyyy-MM-dd"/>--%>
<%--                    </span>--%>
<%--                </div>--%>
<%--            </div>--%>
<%--            <c:if test="${not empty department.description}">--%>
<%--                <div style="margin-top: 15px;">--%>
<%--                    <span class="dept-detail-label">部门描述：</span>--%>
<%--                    <span class="dept-detail-value">${department.description}</span>--%>
<%--                </div>--%>
<%--            </c:if>--%>
<%--        </div>--%>
<%--        --%>
<%--        <div class="page-header">--%>
<%--            <h2>部门成员列表（共 ${users.size()} 人）</h2>--%>
<%--            <a href="${pageContext.request.contextPath}/department/list" class="btn">返回部门列表</a>--%>
<%--        </div>--%>
<%--        --%>
<%--        <div class="content-card">--%>
<%--            <table class="table">--%>
<%--                <thead>--%>
<%--                    <tr>--%>
<%--                        <th>ID</th>--%>
<%--                        <th>用户名</th>--%>
<%--                        <th>真实姓名</th>--%>
<%--                        <th>角色</th>--%>
<%--                        <th>邮箱</th>--%>
<%--                        <th>电话</th>--%>
<%--                        <th>状态</th>--%>
<%--                        <th>创建时间</th>--%>
<%--                        <th>操作</th>--%>
<%--                    </tr>--%>
<%--                </thead>--%>
<%--                <tbody>--%>
<%--                    <c:forEach var="user" items="${users}">--%>
<%--                        <tr>--%>
<%--                            <td>${user.id}</td>--%>
<%--                            <td>${user.username}</td>--%>
<%--                            <td>${user.realName}</td>--%>
<%--                            <td>--%>
<%--                                <c:choose>--%>
<%--                                    <c:when test="${user.role == 'ADMIN'}">--%>
<%--                                        <span class="role-badge role-admin">系统管理员</span>--%>
<%--                                    </c:when>--%>
<%--                                    <c:when test="${user.role == 'MANAGER'}">--%>
<%--                                        <span class="role-badge role-manager">管理方用户</span>--%>
<%--                                    </c:when>--%>
<%--                                    <c:when test="${user.role == 'EVALUATOR'}">--%>
<%--                                        <span class="role-badge role-evaluator">评价方用户</span>--%>
<%--                                    </c:when>--%>
<%--                                    <c:otherwise>--%>
<%--                                        <span class="role-badge">${user.role}</span>--%>
<%--                                    </c:otherwise>--%>
<%--                                </c:choose>--%>
<%--                            </td>--%>
<%--                            <td>${user.email != null ? user.email : '-'}</td>--%>
<%--                            <td>${user.phone != null ? user.phone : '-'}</td>--%>
<%--                            <td>--%>
<%--                                <c:choose>--%>
<%--                                    <c:when test="${user.status == 1}">--%>
<%--                                        <span class="status-active">启用</span>--%>
<%--                                    </c:when>--%>
<%--                                    <c:otherwise>--%>
<%--                                        <span class="status-inactive">禁用</span>--%>
<%--                                    </c:otherwise>--%>
<%--                                </c:choose>--%>
<%--                            </td>--%>
<%--                            <td>--%>
<%--                                <fmt:formatDate value="${user.createTime}" pattern="yyyy-MM-dd"/>--%>
<%--                            </td>--%>
<%--                            <td>--%>
<%--                                <a href="${pageContext.request.contextPath}/user/edit?id=${user.id}" --%>
<%--                                   class="btn btn-small">编辑</a>--%>
<%--                            </td>--%>
<%--                        </tr>--%>
<%--                    </c:forEach>--%>
<%--                    <c:if test="${empty users}">--%>
<%--                        <tr>--%>
<%--                            <td colspan="9" class="empty-state">--%>
<%--                                该部门暂无成员--%>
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
    <title>部门成员 - 政府采购信息化项目绩效评价系统</title>
    <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Noto+Sans+SC:wght@400;500;700&display=swap">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root {
            --primary-orange: #ff6f00;
            --dark-orange: #e65100;
            --light-orange: #ff9c33;
            --pale-orange: #fff6f2;
            --primary-red: #d32f2f;
            --dark-red: #b71c1c;
            --light-red: #ff6659;
            --gradient-orange: linear-gradient(135deg, #ff6f00 0%, #d32f2f 100%);
            --gradient-light: linear-gradient(135deg, #ff9c33 0%, #ff6659 100%);
            --shadow: 0 8px 16px rgba(222, 90, 0, 0.25);
            --border-radius: 12px;
            --card-bg: rgba(255, 255, 255, 0.97);
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            transition: all 0.3s ease;
        }

        body {
            font-family: 'Noto Sans SC', 'Microsoft YaHei', Arial, sans-serif;
            background-color: #fff9f5;
            background-image: linear-gradient(rgba(255, 249, 245, 0.9), rgba(255, 249, 245, 0.9)),
            url("${pageContext.request.contextPath}/bg-pattern-light.png");
            background-size: 400px;
            min-height: 100vh;
        }

        /* 头部样式 */
        .header {
            background: var(--gradient-orange);
            color: white;
            padding: 15px 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: var(--shadow);
            position: relative;
            overflow: hidden;
        }

        .header::before {
            content: '';
            position: absolute;
            top: 0;
            right: -100px;
            bottom: 0;
            width: 200px;
            background: linear-gradient(45deg, transparent, rgba(255,255,255,0.15));
            transform: rotate(30deg);
        }

        .header h1 {
            font-size: 22px;
            font-weight: 700;
            letter-spacing: 0.5px;
        }

        .user-info {
            display: flex;
            align-items: center;
            gap: 25px;
        }

        .user-info span {
            font-size: 15px;
            opacity: 0.9;
        }

        .logout-btn {
            background: rgba(255, 255, 255, 0.3);
            color: white;
            border: 1px solid rgba(255, 255, 255, 0.4);
            padding: 8px 18px;
            border-radius: 50px;
            cursor: pointer;
            text-decoration: none;
            font-weight: 600;
            font-size: 14px;
            position: relative;
            z-index: 2;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .logout-btn:hover {
            background: rgba(255, 255, 255, 0.45);
            transform: translateY(-2px);
            box-shadow: 0 4px 10px rgba(0,0,0,0.15);
        }

        .container {
            max-width: 1200px;
            margin: 30px auto;
            padding: 0 20px;
        }

        /* 面包屑导航 */
        .breadcrumb {
            margin-bottom: 25px;
            display: flex;
            align-items: center;
            font-size: 15px;
            padding: 10px 0;
        }

        .breadcrumb a {
            color: var(--dark-orange);
            text-decoration: none;
            position: relative;
            padding-right: 25px;
            margin-right: 15px;
        }

        .breadcrumb a:after {
            content: '>';
            position: absolute;
            right: 5px;
            top: 50%;
            transform: translateY(-50%);
            color: var(--primary-orange);
            font-weight: 500;
        }

        .breadcrumb a:last-child:after {
            display: none;
        }

        .breadcrumb a:hover {
            color: var(--dark-red);
            text-decoration: underline;
        }

        .breadcrumb .current {
            color: var(--dark-red);
            font-weight: 600;
        }

        /* 部门信息卡片 */
        .dept-info-card {
            background: var(--card-bg);
            padding: 30px;
            border-radius: var(--border-radius);
            box-shadow: var(--shadow);
            margin-bottom: 25px;
            border-left: 5px solid var(--primary-orange);
            animation: fadeInUp 0.5s cubic-bezier(0.22, 0.61, 0.36, 1) forwards;
        }

        .dept-info-card h2 {
            color: var(--dark-orange);
            margin-bottom: 20px;
            font-size: 24px;
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .dept-info-card h2 i {
            width: 45px;
            height: 45px;
            background: rgba(255, 159, 0, 0.15);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: var(--dark-orange);
            font-size: 20px;
        }

        .dept-details {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
        }

        .dept-detail-item {
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .dept-detail-icon {
            width: 40px;
            height: 40px;
            background: rgba(255, 159, 0, 0.1);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: var(--dark-orange);
            font-size: 18px;
        }

        .dept-detail-content {
            flex: 1;
        }

        .dept-detail-label {
            font-size: 13px;
            color: #8a4e0f;
            margin-bottom: 3px;
        }

        .dept-detail-value {
            color: #5c3d10;
            font-weight: 500;
            font-size: 16px;
        }

        /* 页面标题区域 */
        .page-header {
            background: var(--card-bg);
            padding: 25px 30px;
            border-radius: var(--border-radius);
            box-shadow: var(--shadow);
            margin-bottom: 25px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 20px;
            animation: fadeInUp 0.6s cubic-bezier(0.22, 0.61, 0.36, 1) forwards;
        }

        .page-header h2 {
            color: var(--dark-orange);
            margin: 0;
            font-size: 22px;
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .page-header h2 i {
            width: 38px;
            height: 38px;
            background: rgba(255, 159, 0, 0.15);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: var(--dark-orange);
            font-size: 18px;
        }

        /* 按钮样式 */
        .btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            background: var(--gradient-orange);
            color: white;
            padding: 12px 25px;
            border: none;
            border-radius: 50px;
            text-decoration: none;
            font-weight: 600;
            font-size: 14px;
            cursor: pointer;
            transition: all 0.3s ease;
            box-shadow: 0 5px 15px rgba(222, 90, 0, 0.3);
        }

        .btn:hover {
            background: var(--gradient-light);
            transform: translateY(-4px);
            box-shadow: 0 9px 20px rgba(222, 90, 0, 0.4);
        }

        .btn i {
            font-size: 16px;
        }

        /* 内容卡片 */
        .content-card {
            background: var(--card-bg);
            border-radius: var(--border-radius);
            box-shadow: var(--shadow);
            overflow: hidden;
            animation: fadeInUp 0.7s cubic-bezier(0.22, 0.61, 0.36, 1) forwards;
        }

        /* 表格样式 */
        .table {
            width: 100%;
            border-collapse: collapse;
            font-size: 14px;
        }

        .table th {
            background: linear-gradient(to bottom, #fff5e6, #ffe5cc);
            color: var(--dark-orange);
            padding: 18px 20px;
            text-align: left;
            font-weight: 600;
            border-bottom: 2px solid var(--light-orange);
        }

        .table td {
            padding: 16px 20px;
            border-bottom: 1px solid #ffe5cc;
            color: #5c3d10;
        }

        .table tr {
            transition: background 0.3s ease;
        }

        .table tr:hover {
            background: #fffaf0;
        }

        /* 角色标识 */
        .role-badge {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            padding: 6px 15px;
            border-radius: 50px;
            font-size: 13px;
            font-weight: 600;
        }

        .role-admin {
            background: rgba(0, 123, 255, 0.15);
            color: #007bff;
        }

        .role-manager {
            background: rgba(255, 193, 7, 0.15);
            color: #ffc107;
        }

        .role-evaluator {
            background: rgba(40, 167, 69, 0.15);
            color: #28a745;
        }

        /* 状态标签 */
        .status-tag {
            display: inline-block;
            padding: 6px 15px;
            border-radius: 50px;
            font-size: 13px;
            font-weight: 600;
        }

        .status-active {
            background: rgba(40, 167, 69, 0.15);
            color: #28a745;
        }

        .status-inactive {
            background: rgba(220, 53, 69, 0.15);
            color: #dc3545;
        }

        /* 操作按钮 */
        .btn-edit {
            padding: 6px 15px;
            border-radius: 50px;
            font-size: 13px;
            display: inline-flex;
            align-items: center;
            gap: 5px;
            background: rgba(255, 193, 7, 0.15);
            color: #ffc107;
            text-decoration: none;
            transition: all 0.3s ease;
        }

        .btn-edit:hover {
            background: rgba(255, 193, 7, 0.25);
            color: #e0a800;
        }

        /* 空数据提示 */
        .empty-state {
            text-align: center;
            padding: 60px 20px;
            color: #8a4e0f;
        }

        .empty-state i {
            font-size: 60px;
            color: #ff9c33;
            margin-bottom: 20px;
            opacity: 0.7;
        }

        .empty-state p {
            font-size: 16px;
            margin-bottom: 20px;
        }

        /* 动画效果 */
        @keyframes fadeInUp {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        /* 响应式设计 */
        @media (max-width: 992px) {
            .table {
                display: block;
                overflow-x: auto;
            }
        }

        @media (max-width: 768px) {
            .header {
                flex-direction: column;
                text-align: center;
                padding: 20px;
            }

            .user-info {
                margin-top: 15px;
                flex-direction: column;
                gap: 10px;
            }

            .page-header {
                padding: 20px;
                flex-direction: column;
                align-items: flex-start;
            }

            .dept-info-card {
                padding: 25px;
            }

            .dept-details {
                grid-template-columns: 1fr;
            }
        }

        @media (max-width: 480px) {
            .header h1 {
                font-size: 20px;
            }

            .dept-info-card {
                padding: 20px;
            }

            .dept-info-card h2 {
                font-size: 20px;
            }

            .breadcrumb a {
                font-size: 13px;
                padding-right: 20px;
                margin-right: 10px;
            }

            .breadcrumb a:after {
                right: 3px;
            }
        }
    </style>
</head>
<body>
<!-- 头部区域 -->
<div class="header">
    <h1>政府采购信息化项目绩效评价系统</h1>
    <div class="user-info">
        <span>欢迎，${sessionScope.currentUser.realName}（${sessionScope.currentUser.role == 'ADMIN' ? '系统管理员' : '管理方用户'}）</span>
        <a href="${pageContext.request.contextPath}/login?action=logout" class="logout-btn">
            <i class="fas fa-sign-out-alt"></i> 退出登录
        </a>
    </div>
</div>

<div class="container">
    <!-- 面包屑导航 -->
    <div class="breadcrumb">
        <a href="${pageContext.request.contextPath}/admin/dashboard.jsp">首页</a>
        <a href="${pageContext.request.contextPath}/department/list">部门管理</a>
        <a href="${pageContext.request.contextPath}/department/users?id=${department.id}">${department.deptName}</a>
        <span class="current">部门成员</span>
    </div>

    <!-- 部门信息卡片 -->
    <div class="dept-info-card">
        <h2><i class="fas fa-building"></i> ${department.deptName} - 部门信息</h2>
        <div class="dept-details">
            <div class="dept-detail-item">
                <div class="dept-detail-icon">
                    <i class="fas fa-hashtag"></i>
                </div>
                <div class="dept-detail-content">
                    <div class="dept-detail-label">部门编号</div>
                    <div class="dept-detail-value">${department.deptCode}</div>
                </div>
            </div>

            <div class="dept-detail-item">
                <div class="dept-detail-icon">
                    <i class="fas fa-user-tie"></i>
                </div>
                <div class="dept-detail-content">
                    <div class="dept-detail-label">负责人</div>
                    <div class="dept-detail-value">${department.leaderName != null ? department.leaderName : '未设置'}</div>
                </div>
            </div>

            <div class="dept-detail-item">
                <div class="dept-detail-icon">
                    <i class="fas fa-phone"></i>
                </div>
                <div class="dept-detail-content">
                    <div class="dept-detail-label">联系电话</div>
                    <div class="dept-detail-value">${department.leaderPhone != null ? department.leaderPhone : '未设置'}</div>
                </div>
            </div>

            <div class="dept-detail-item">
                <div class="dept-detail-icon">
                    <i class="fas fa-calendar-alt"></i>
                </div>
                <div class="dept-detail-content">
                    <div class="dept-detail-label">创建时间</div>
                    <div class="dept-detail-value">
                        <fmt:formatDate value="${department.createTime}" pattern="yyyy-MM-dd"/>
                    </div>
                </div>
            </div>
        </div>

        <c:if test="${not empty department.description}">
            <div class="dept-detail-item" style="margin-top: 20px;">
                <div class="dept-detail-icon">
                    <i class="fas fa-file-alt"></i>
                </div>
                <div class="dept-detail-content">
                    <div class="dept-detail-label">部门描述</div>
                    <div class="dept-detail-value" style="font-weight: normal;">${department.description}</div>
                </div>
            </div>
        </c:if>
    </div>

    <!-- 页面标题区域 -->
    <div class="page-header">
        <h2><i class="fas fa-users"></i> 部门成员列表（共 ${users.size()} 人）</h2>
        <a href="${pageContext.request.contextPath}/department/list" class="btn">
            <i class="fas fa-arrow-left"></i> 返回部门列表
        </a>
    </div>

    <!-- 成员列表卡片 -->
    <div class="content-card">
        <table class="table">
            <thead>
            <tr>
                <th>ID</th>
                <th>用户名</th>
                <th>真实姓名</th>
                <th>角色</th>
                <th>邮箱</th>
                <th>电话</th>
                <th>状态</th>
                <th>创建时间</th>
                <th>操作</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach var="user" items="${users}">
                <tr>
                    <td>${user.id}</td>
                    <td>${user.username}</td>
                    <td>${user.realName}</td>
                    <td>
                        <c:choose>
                            <c:when test="${user.role == 'ADMIN'}">
                                        <span class="role-badge role-admin">
                                            <i class="fas fa-crown"></i> 系统管理员
                                        </span>
                            </c:when>
                            <c:when test="${user.role == 'MANAGER'}">
                                        <span class="role-badge role-manager">
                                            <i class="fas fa-user-shield"></i> 管理方用户
                                        </span>
                            </c:when>
                            <c:when test="${user.role == 'EVALUATOR'}">
                                        <span class="role-badge role-evaluator">
                                            <i class="fas fa-chart-line"></i> 评价方用户
                                        </span>
                            </c:when>
                            <c:otherwise>
                                        <span class="role-badge">
                                            <i class="fas fa-user"></i> ${user.role}
                                        </span>
                            </c:otherwise>
                        </c:choose>
                    </td>
                    <td>${user.email != null ? user.email : '-'}</td>
                    <td>${user.phone != null ? user.phone : '-'}</td>
                    <td>
                        <c:choose>
                            <c:when test="${user.status == 1}">
                                        <span class="status-tag status-active">
                                            <i class="fas fa-check-circle"></i> 启用
                                        </span>
                            </c:when>
                            <c:otherwise>
                                        <span class="status-tag status-inactive">
                                            <i class="fas fa-ban"></i> 禁用
                                        </span>
                            </c:otherwise>
                        </c:choose>
                    </td>
                    <td>
                        <fmt:formatDate value="${user.createTime}" pattern="yyyy-MM-dd"/>
                    </td>
                    <td>
                        <a href="${pageContext.request.contextPath}/user/edit?id=${user.id}"
                           class="btn-edit">
                            <i class="fas fa-edit"></i> 编辑
                        </a>
                    </td>
                </tr>
            </c:forEach>
            <c:if test="${empty users}">
                <tr>
                    <td colspan="9">
                        <div class="empty-state">
                            <i class="fas fa-users-slash"></i>
                            <p>该部门暂无成员</p>
                            <p>请将用户分配到该部门</p>
                        </div>
                    </td>
                </tr>
            </c:if>
            </tbody>
        </table>
    </div>
</div>

<script>
    // 添加表格行悬停效果
    document.addEventListener('DOMContentLoaded', function() {
        const tableRows = document.querySelectorAll('.table tr:not(:first-child)');
        tableRows.forEach(row => {
            row.addEventListener('mouseenter', function() {
                this.style.transform = 'translateY(-3px)';
                this.style.boxShadow = '0 5px 15px rgba(222, 90, 0, 0.1)';
            });

            row.addEventListener('mouseleave', function() {
                this.style.transform = 'translateY(0)';
                this.style.boxShadow = 'none';
            });
        });
    });
</script>
</body>
</html>