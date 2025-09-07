<%--<%@ page contentType="text/html;charset=UTF-8" language="java" %>--%>
<%--<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>--%>
<%--<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>--%>
<%--<!DOCTYPE html>--%>
<%--<html lang="zh-CN">--%>
<%--<head>--%>
<%--    <meta charset="UTF-8">--%>
<%--    <meta name="viewport" content="width=device-width, initial-scale=1.0">--%>
<%--    <title>部门管理 - 政府采购信息化项目绩效评价系统</title>--%>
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
<%--            color: #1e40af;--%>
<%--            margin: 0;--%>
<%--            font-size: 24px;--%>
<%--            font-weight: bold;--%>
<%--        }--%>
<%--        --%>
<%--        .search-form {--%>
<%--            display: flex;--%>
<%--            gap: 10px;--%>
<%--            align-items: center;--%>
<%--        }--%>
<%--        --%>
<%--        .search-form input {--%>
<%--            padding: 8px 12px;--%>
<%--            border: 1px solid #d1d5db;--%>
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
<%--        .dept-name-link {--%>
<%--            color: #1e40af;--%>
<%--            text-decoration: none;--%>
<%--            font-weight: 500;--%>
<%--        }--%>
<%--        --%>
<%--        .dept-name-link:hover {--%>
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
<%--            <a href="${pageContext.request.contextPath}/admin/dashboard.jsp">首页</a> > 部门管理--%>
<%--        </div>--%>
<%--        --%>
<%--        <div class="page-header">--%>
<%--            <h2>部门管理</h2>--%>
<%--            <div style="display: flex; gap: 15px; align-items: center;">--%>
<%--                <form class="search-form" method="get" action="${pageContext.request.contextPath}/department/list">--%>
<%--                    <input type="text" name="keyword" value="${keyword}" placeholder="搜索部门名称、编号或描述">--%>
<%--                    <button type="submit" class="btn">搜索</button>--%>
<%--                </form>--%>
<%--                <a href="${pageContext.request.contextPath}/department/add" class="btn">添加部门</a>--%>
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
<%--                        <th>部门编号</th>--%>
<%--                        <th>部门名称</th>--%>
<%--                        <th>部门描述</th>--%>
<%--                        <th>负责人</th>--%>
<%--                        <th>联系电话</th>--%>
<%--                        <th>状态</th>--%>
<%--                        <th>创建时间</th>--%>
<%--                        <th>操作</th>--%>
<%--                    </tr>--%>
<%--                </thead>--%>
<%--                <tbody>--%>
<%--                    <c:forEach var="dept" items="${departments}">--%>
<%--                        <tr>--%>
<%--                            <td>${dept.id}</td>--%>
<%--                            <td>${dept.deptCode}</td>--%>
<%--                            <td>--%>
<%--                                <a href="${pageContext.request.contextPath}/department/users?id=${dept.id}" --%>
<%--                                   class="dept-name-link" title="查看部门成员">--%>
<%--                                    ${dept.deptName}--%>
<%--                                </a>--%>
<%--                            </td>--%>
<%--                            <td>${dept.description != null ? dept.description : '-'}</td>--%>
<%--                            <td>${dept.leaderName != null ? dept.leaderName : '-'}</td>--%>
<%--                            <td>${dept.leaderPhone != null ? dept.leaderPhone : '-'}</td>--%>
<%--                            <td>--%>
<%--                                <c:choose>--%>
<%--                                    <c:when test="${dept.status == 1}">--%>
<%--                                        <span class="status-active">启用</span>--%>
<%--                                    </c:when>--%>
<%--                                    <c:otherwise>--%>
<%--                                        <span class="status-inactive">禁用</span>--%>
<%--                                    </c:otherwise>--%>
<%--                                </c:choose>--%>
<%--                            </td>--%>
<%--                            <td>--%>
<%--                                <fmt:formatDate value="${dept.createTime}" pattern="yyyy-MM-dd"/>--%>
<%--                            </td>--%>
<%--                            <td>--%>
<%--                                <a href="${pageContext.request.contextPath}/department/users?id=${dept.id}" --%>
<%--                                   class="btn btn-small">查看成员</a>--%>
<%--                                <a href="${pageContext.request.contextPath}/department/edit?id=${dept.id}" --%>
<%--                                   class="btn btn-small">编辑</a>--%>
<%--                                <a href="${pageContext.request.contextPath}/department/delete?id=${dept.id}" --%>
<%--                                   class="btn btn-danger btn-small"--%>
<%--                                   onclick="return confirm('确定要删除这个部门吗？删除后该部门下的用户将失去部门关联。')">删除</a>--%>
<%--                            </td>--%>
<%--                        </tr>--%>
<%--                    </c:forEach>--%>
<%--                    <c:if test="${empty departments}">--%>
<%--                        <tr>--%>
<%--                            <td colspan="9" style="text-align: center; color: #666; padding: 40px;">--%>
<%--                                <c:choose>--%>
<%--                                    <c:when test="${not empty keyword}">--%>
<%--                                        没有找到匹配的部门--%>
<%--                                    </c:when>--%>
<%--                                    <c:otherwise>--%>
<%--                                        暂无部门数据--%>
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
    <title>部门管理 - 政府采购信息化项目绩效评价系统</title>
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
            border-left: 5px solid var(--primary-orange);
            animation: fadeInUp 0.5s cubic-bezier(0.22, 0.61, 0.36, 1) forwards;
        }

        .page-header h2 {
            color: var(--dark-orange);
            margin: 0;
            font-size: 26px;
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .page-header h2 i {
            width: 40px;
            height: 40px;
            background: rgba(255, 159, 0, 0.15);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: var(--dark-orange);
            font-size: 18px;
        }

        .header-actions {
            display: flex;
            gap: 15px;
            align-items: center;
        }

        .search-form {
            display: flex;
            gap: 10px;
            align-items: center;
        }

        .search-form input {
            padding: 12px 15px;
            border: 1px solid #ffd8c2;
            border-radius: 50px;
            font-size: 14px;
            background: var(--pale-orange);
            color: #5c3d10;
            min-width: 250px;
        }

        .search-form input:focus {
            outline: none;
            border-color: var(--light-orange);
            box-shadow: 0 0 0 3px rgba(255, 159, 0, 0.25);
        }

        /* 按钮样式 */
        .btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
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

        /* 错误消息 */
        .error-message {
            background: #fff0e6;
            color: var(--dark-red);
            padding: 15px;
            border-radius: 8px;
            margin-bottom: 25px;
            border: 1px solid #ffcbb3;
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .error-message i {
            font-size: 22px;
        }

        /* 内容卡片 */
        .content-card {
            background: var(--card-bg);
            border-radius: var(--border-radius);
            box-shadow: var(--shadow);
            overflow: hidden;
            animation: fadeInUp 0.6s cubic-bezier(0.22, 0.61, 0.36, 1) forwards;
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
            padding: 16px 15px;
            text-align: left;
            font-weight: 600;
            border-bottom: 2px solid var(--light-orange);
        }

        .table td {
            padding: 14px 15px;
            border-bottom: 1px solid #ffe5cc;
            color: #5c3d10;
        }

        .table tr {
            transition: background 0.3s ease;
        }

        .table tr:hover {
            background: #fffaf0;
        }

        .dept-name-link {
            color: var(--dark-orange);
            text-decoration: none;
            font-weight: 600;
            transition: color 0.3s;
        }

        .dept-name-link:hover {
            color: var(--dark-red);
            text-decoration: underline;
        }

        /* 状态标签 */
        .status-tag {
            display: inline-block;
            padding: 5px 12px;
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
        .action-buttons {
            display: flex;
            gap: 8px;
        }

        .btn-small {
            padding: 8px 15px;
            font-size: 13px;
            border-radius: 50px;
            display: inline-flex;
            align-items: center;
            gap: 5px;
        }

        .btn-view {
            background: rgba(0, 123, 255, 0.15);
            color: #007bff;
        }

        .btn-edit {
            background: rgba(255, 193, 7, 0.15);
            color: #ffc107;
        }

        .btn-delete {
            background: rgba(220, 53, 69, 0.15);
            color: #dc3545;
        }

        .btn-view:hover {
            background: rgba(0, 123, 255, 0.25);
            color: #0069d9;
        }

        .btn-edit:hover {
            background: rgba(255, 193, 7, 0.25);
            color: #e0a800;
        }

        .btn-delete:hover {
            background: rgba(220, 53, 69, 0.25);
            color: #bd2130;
        }

        /* 空数据提示 */
        .empty-message {
            text-align: center;
            padding: 60px 20px;
            color: #8a4e0f;
            font-size: 16px;
        }

        .empty-message i {
            font-size: 48px;
            color: #ffc107;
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

            .page-header {
                flex-direction: column;
                align-items: flex-start;
            }

            .header-actions {
                width: 100%;
                justify-content: space-between;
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
            }

            .action-buttons {
                flex-wrap: wrap;
            }

            .btn-small {
                padding: 6px 12px;
                font-size: 12px;
            }
        }

        @media (max-width: 576px) {
            .search-form {
                width: 100%;
            }

            .search-form input {
                min-width: auto;
                flex: 1;
            }

            .header-actions {
                flex-direction: column;
                gap: 15px;
                width: 100%;
            }

            .btn {
                width: 100%;
                justify-content: center;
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
        <span class="current">部门管理</span>
    </div>

    <!-- 页面标题区域 -->
    <div class="page-header">
        <h2><i class="fas fa-building"></i> 部门管理</h2>
        <div class="header-actions">
            <form class="search-form" method="get" action="${pageContext.request.contextPath}/department/list">
                <input type="text" name="keyword" value="${keyword}" placeholder="搜索部门名称、编号或描述">
                <button type="submit" class="btn btn-small">
                    <i class="fas fa-search"></i> 搜索
                </button>
            </form>
            <a href="${pageContext.request.contextPath}/department/add" class="btn">
                <i class="fas fa-plus"></i> 添加部门
            </a>
        </div>
    </div>

    <!-- 错误消息 -->
    <c:if test="${not empty error}">
        <div class="error-message">
            <i class="fas fa-exclamation-circle"></i>
            <div>${error}</div>
        </div>
    </c:if>

    <!-- 部门列表卡片 -->
    <div class="content-card">
        <table class="table">
            <thead>
            <tr>
                <th>ID</th>
                <th>部门编号</th>
                <th>部门名称</th>
                <th>部门描述</th>
                <th>负责人</th>
                <th>联系电话</th>
                <th>状态</th>
                <th>创建时间</th>
                <th>操作</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach var="dept" items="${departments}">
                <tr>
                    <td>${dept.id}</td>
                    <td>${dept.deptCode}</td>
                    <td>
                        <a href="${pageContext.request.contextPath}/department/users?id=${dept.id}"
                           class="dept-name-link" title="查看部门成员">
                            <i class="fas fa-users"></i> ${dept.deptName}
                        </a>
                    </td>
                    <td>${dept.description != null ? dept.description : '-'}</td>
                    <td>${dept.leaderName != null ? dept.leaderName : '-'}</td>
                    <td>${dept.leaderPhone != null ? dept.leaderPhone : '-'}</td>
                    <td>
                        <c:choose>
                            <c:when test="${dept.status == 1}">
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
                        <fmt:formatDate value="${dept.createTime}" pattern="yyyy-MM-dd"/>
                    </td>
                    <td>
                        <div class="action-buttons">
                            <a href="${pageContext.request.contextPath}/department/users?id=${dept.id}"
                               class="btn-small btn-view" title="查看成员">
                                <i class="fas fa-eye"></i>
                            </a>
                            <a href="${pageContext.request.contextPath}/department/edit?id=${dept.id}"
                               class="btn-small btn-edit" title="编辑">
                                <i class="fas fa-edit"></i>
                            </a>
                            <a href="${pageContext.request.contextPath}/department/delete?id=${dept.id}"
                               class="btn-small btn-delete" title="删除"
                               onclick="return confirm('确定要删除这个部门吗？删除后该部门下的用户将失去部门关联。')">
                                <i class="fas fa-trash-alt"></i>
                            </a>
                        </div>
                    </td>
                </tr>
            </c:forEach>
            <c:if test="${empty departments}">
                <tr>
                    <td colspan="9">
                        <div class="empty-message">
                            <i class="fas fa-building"></i>
                            <p>
                                <c:choose>
                                    <c:when test="${not empty keyword}">
                                        没有找到匹配的部门
                                    </c:when>
                                    <c:otherwise>
                                        暂无部门数据，请添加新部门
                                    </c:otherwise>
                                </c:choose>
                            </p>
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
        const tableRows = document.querySelectorAll('.table tr');
        tableRows.forEach(row => {
            row.addEventListener('mouseenter', function() {
                this.style.transform = 'translateY(-2px)';
                this.style.boxShadow = '0 4px 8px rgba(222, 90, 0, 0.1)';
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