<%--<%@ page contentType="text/html;charset=UTF-8" language="java" %>--%>
<%--<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>--%>
<%--<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>--%>
<%--<!DOCTYPE html>--%>
<%--<html lang="zh-CN">--%>
<%--<head>--%>
<%--    <meta charset="UTF-8">--%>
<%--    <meta name="viewport" content="width=device-width, initial-scale=1.0">--%>
<%--    <title>二级指标管理 - 政府采购信息化项目绩效评价系统</title>--%>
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
<%--        .first-indicator-info {--%>
<%--            background: #f8fafc;--%>
<%--            padding: 15px;--%>
<%--            border-radius: 8px;--%>
<%--            border-left: 4px solid #1e40af;--%>
<%--            margin-bottom: 10px;--%>
<%--        }--%>
<%--        --%>
<%--        .first-indicator-info h3 {--%>
<%--            color: #1e40af;--%>
<%--            margin-bottom: 5px;--%>
<%--        }--%>
<%--        --%>
<%--        .first-indicator-info p {--%>
<%--            color: #6b7280;--%>
<%--            margin: 0;--%>
<%--        }--%>
<%--        --%>
<%--        .btn-group {--%>
<%--            display: flex;--%>
<%--            gap: 10px;--%>
<%--            align-items: center;--%>
<%--            flex-wrap: wrap;--%>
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
<%--        .btn-success {--%>
<%--            background: linear-gradient(135deg, #059669 0%, #047857 100%);--%>
<%--        }--%>
<%--        --%>
<%--        .btn-danger {--%>
<%--            background: linear-gradient(135deg, #dc2626 0%, #b91c1c 100%);--%>
<%--        }--%>
<%--        --%>
<%--        .btn-small {--%>
<%--            padding: 5px 10px;--%>
<%--            font-size: 12px;--%>
<%--            margin: 0 2px;--%>
<%--        }--%>
<%--        --%>
<%--        .indicator-section {--%>
<%--            background: white;--%>
<%--            border-radius: 10px;--%>
<%--            box-shadow: 0 2px 10px rgba(0,0,0,0.1);--%>
<%--            margin-bottom: 20px;--%>
<%--            overflow: hidden;--%>
<%--        }--%>
<%--        --%>
<%--        .section-header {--%>
<%--            background: linear-gradient(135deg, #f8fafc 0%, #e2e8f0 100%);--%>
<%--            padding: 15px 20px;--%>
<%--            border-bottom: 1px solid #e2e8f0;--%>
<%--            display: flex;--%>
<%--            justify-content: space-between;--%>
<%--            align-items: center;--%>
<%--        }--%>
<%--        --%>
<%--        .section-title {--%>
<%--            color: #1e293b;--%>
<%--            font-size: 18px;--%>
<%--            font-weight: 600;--%>
<%--            display: flex;--%>
<%--            align-items: center;--%>
<%--        }--%>
<%--        --%>
<%--        .section-title::before {--%>
<%--            content: '';--%>
<%--            width: 4px;--%>
<%--            height: 20px;--%>
<%--            background: linear-gradient(135deg, #1e40af 0%, #1e3a8a 100%);--%>
<%--            margin-right: 10px;--%>
<%--            border-radius: 2px;--%>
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
<%--            border-bottom: 1px solid #e2e8f0;--%>
<%--        }--%>
<%--        --%>
<%--        .table th {--%>
<%--            background: #f8fafc;--%>
<%--            font-weight: 600;--%>
<%--            color: #374151;--%>
<%--        }--%>
<%--        --%>
<%--        .table tr:hover {--%>
<%--            background: #f8fafc;--%>
<%--        }--%>
<%--        --%>
<%--        .status-active {--%>
<%--            color: #059669;--%>
<%--            font-weight: bold;--%>
<%--        }--%>
<%--        --%>
<%--        .status-inactive {--%>
<%--            color: #dc2626;--%>
<%--            font-weight: bold;--%>
<%--        }--%>
<%--        --%>
<%--        .indicator-code {--%>
<%--            font-family: 'Courier New', monospace;--%>
<%--            background: #f1f5f9;--%>
<%--            padding: 2px 6px;--%>
<%--            border-radius: 3px;--%>
<%--            font-size: 12px;--%>
<%--            color: #475569;--%>
<%--        }--%>
<%--        --%>
<%--        .weight-badge {--%>
<%--            background: #dbeafe;--%>
<%--            color: #1e40af;--%>
<%--            padding: 2px 8px;--%>
<%--            border-radius: 12px;--%>
<%--            font-size: 12px;--%>
<%--            font-weight: 500;--%>
<%--        }--%>
<%--        --%>
<%--        .score-badge {--%>
<%--            background: #dcfce7;--%>
<%--            color: #059669;--%>
<%--            padding: 2px 8px;--%>
<%--            border-radius: 12px;--%>
<%--            font-size: 12px;--%>
<%--            font-weight: 500;--%>
<%--        }--%>
<%--        --%>
<%--        .error-message {--%>
<%--            background: #fef2f2;--%>
<%--            color: #dc2626;--%>
<%--            padding: 10px;--%>
<%--            border-radius: 5px;--%>
<%--            margin-bottom: 20px;--%>
<%--            border: 1px solid #fecaca;--%>
<%--        }--%>
<%--        --%>
<%--        .empty-state {--%>
<%--            text-align: center;--%>
<%--            padding: 40px;--%>
<%--            color: #6b7280;--%>
<%--        }--%>
<%--        --%>
<%--        .empty-state-icon {--%>
<%--            font-size: 48px;--%>
<%--            margin-bottom: 10px;--%>
<%--            opacity: 0.5;--%>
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
<%--            <a href="${pageContext.request.contextPath}/indicator/list">指标体系管理</a> > --%>
<%--            二级指标管理--%>
<%--        </div>--%>
<%--        --%>
<%--        <div class="page-header">--%>
<%--            <div>--%>
<%--                <h2>二级指标管理</h2>--%>
<%--                <c:if test="${not empty firstIndicator}">--%>
<%--                    <div class="first-indicator-info">--%>
<%--                        <h3>${firstIndicator.indicatorCode} - ${firstIndicator.indicatorName}</h3>--%>
<%--                        <p>${firstIndicator.description}</p>--%>
<%--                    </div>--%>
<%--                </c:if>--%>
<%--            </div>--%>
<%--            <div class="btn-group">--%>
<%--                <a href="${pageContext.request.contextPath}/indicator/list" class="btn">返回指标列表</a>--%>
<%--                <c:if test="${not empty firstIndicator}">--%>
<%--                    <a href="${pageContext.request.contextPath}/indicator/second/add?firstId=${firstIndicator.id}" --%>
<%--                       class="btn btn-success">添加二级指标</a>--%>
<%--                </c:if>--%>
<%--            </div>--%>
<%--        </div>--%>
<%--        --%>
<%--        <c:if test="${not empty error}">--%>
<%--            <div class="error-message">--%>
<%--                ${error}--%>
<%--            </div>--%>
<%--        </c:if>--%>
<%--        --%>
<%--        <!-- 二级指标列表 -->--%>
<%--        <div class="indicator-section">--%>
<%--            <div class="section-header">--%>
<%--                <div class="section-title">二级指标列表</div>--%>
<%--            </div>--%>
<%--            --%>
<%--            <c:choose>--%>
<%--                <c:when test="${not empty secondIndicators}">--%>
<%--                    <table class="table">--%>
<%--                        <thead>--%>
<%--                            <tr>--%>
<%--                                <th>指标编号</th>--%>
<%--                                <th>指标名称</th>--%>
<%--                                <th>权重</th>--%>
<%--                                <th>满分</th>--%>
<%--                                <th>排序</th>--%>
<%--                                <th>状态</th>--%>
<%--                                <th>创建时间</th>--%>
<%--                                <th>操作</th>--%>
<%--                            </tr>--%>
<%--                        </thead>--%>
<%--                        <tbody>--%>
<%--                            <c:forEach var="indicator" items="${secondIndicators}">--%>
<%--                                <tr>--%>
<%--                                    <td>--%>
<%--                                        <span class="indicator-code">${indicator.indicatorCode}</span>--%>
<%--                                    </td>--%>
<%--                                    <td>${indicator.indicatorName}</td>--%>
<%--                                    <td>--%>
<%--                                        <c:if test="${indicator.weight != null}">--%>
<%--                                            <span class="weight-badge">--%>
<%--                                                <fmt:formatNumber value="${indicator.weight}" pattern="#0.##"/>%--%>
<%--                                            </span>--%>
<%--                                        </c:if>--%>
<%--                                        <c:if test="${indicator.weight == null}">-</c:if>--%>
<%--                                    </td>--%>
<%--                                    <td>--%>
<%--                                        <c:if test="${indicator.maxScore != null}">--%>
<%--                                            <span class="score-badge">--%>
<%--                                                <fmt:formatNumber value="${indicator.maxScore}" pattern="#0.##"/>分--%>
<%--                                            </span>--%>
<%--                                        </c:if>--%>
<%--                                        <c:if test="${indicator.maxScore == null}">-</c:if>--%>
<%--                                    </td>--%>
<%--                                    <td>${indicator.sortOrder}</td>--%>
<%--                                    <td>--%>
<%--                                        <c:choose>--%>
<%--                                            <c:when test="${indicator.status == 1}">--%>
<%--                                                <span class="status-active">启用</span>--%>
<%--                                            </c:when>--%>
<%--                                            <c:otherwise>--%>
<%--                                                <span class="status-inactive">禁用</span>--%>
<%--                                            </c:otherwise>--%>
<%--                                        </c:choose>--%>
<%--                                    </td>--%>
<%--                                    <td>--%>
<%--                                        <fmt:formatDate value="${indicator.createTime}" pattern="yyyy-MM-dd"/>--%>
<%--                                    </td>--%>
<%--                                    <td>--%>
<%--                                        <a href="${pageContext.request.contextPath}/indicator/second/edit?id=${indicator.id}" --%>
<%--                                           class="btn btn-small">编辑</a>--%>
<%--                                        <a href="${pageContext.request.contextPath}/indicator/second/delete?id=${indicator.id}" --%>
<%--                                           class="btn btn-danger btn-small"--%>
<%--                                           onclick="return confirm('确定要删除这个二级指标吗？')">删除</a>--%>
<%--                                    </td>--%>
<%--                                </tr>--%>
<%--                            </c:forEach>--%>
<%--                        </tbody>--%>
<%--                    </table>--%>
<%--                </c:when>--%>
<%--                <c:otherwise>--%>
<%--                    <div class="empty-state">--%>
<%--                        <div class="empty-state-icon">📋</div>--%>
<%--                        <p>该一级指标下暂无二级指标</p>--%>
<%--                        <c:if test="${not empty firstIndicator}">--%>
<%--                            <p style="margin-top: 10px;">--%>
<%--                                <a href="${pageContext.request.contextPath}/indicator/second/add?firstId=${firstIndicator.id}" --%>
<%--                                   class="btn btn-success">添加第一个二级指标</a>--%>
<%--                            </p>--%>
<%--                        </c:if>--%>
<%--                    </div>--%>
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
    <title>二级指标管理 - 政府采购信息化项目绩效评价系统</title>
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
            padding: 0 20极;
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

        .first-indicator-info {
            background: #fff0e6;
            padding: 15px;
            border-radius: 8px;
            border-left: 4px solid #e67e22;
            margin-bottom: 15px;
        }

        .first-indicator-info h3 {
            color: #d35400;
            margin-bottom: 5px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .first-indicator-info p {
            color: #8a4e0f;
            margin: 0;
            padding-left: 28px;
        }

        .btn-group {
            display: flex;
            gap: 15px;
            align-items: center;
            flex-wrap: wrap;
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

        .btn-success {
            background: linear-gradient(135deg, #27ae60 0%, #219653 100%);
            box-shadow: 0 5px 15px rgba(39, 174, 96, 0.3);
        }

        .btn-success:hover {
            box-shadow: 0 9px 20px rgba(39, 174, 96, 0.4);
        }

        .btn-danger {
            background: linear-gradient(135deg, #e74c3c 0%, #c0392b 100%);
            box-shadow: 0 5px 15px rgba(231, 76, 60, 0.3);
        }

        .btn-danger:hover {
            box-shadow: 0 9px 20px rgba(231, 76, 60, 0.4);
        }

        .btn-small {
            padding: 8px 15px;
            font-size: 13px;
            margin: 0 5px;
        }

        .indicator-section {
            background: white;
            border-radius: 10px;
            box-shadow: 0 5px 20px rgba(230, 126, 34, 0.15);
            overflow: hidden;
        }

        .section-header {
            background: linear-gradient(135deg, #fff0e6 0%, #ffe5d8 100%);
            padding: 15px 20px;
            border-bottom: 1px solid #ffd8c2;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .section-title {
            color: #d35400;
            font-size: 18px;
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .section-title::before {
            content: '';
            width: 5px;
            height: 25px;
            background: linear-gradient(135deg, #e67e22 0%, #d35400 100%);
            border-radius: 3px;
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
            background: #fff5e6;
            font-weight: 600;
            color: #d35400;
            font-size: 15px;
        }

        .table tr {
            transition: background 0.3s ease;
        }

        .table tr:hover {
            background: #fffaf0;
        }

        .status-active {
            color: #27ae60;
            font-weight: bold;
        }

        .status-inactive {
            color: #e74c3c;
            font-weight: bold;
        }

        .indicator-code {
            font-family: 'Courier New', monospace;
            background: #fff0e6;
            padding: 5px 10px;
            border-radius: 5px;
            font-size: 13px;
            color: #d35400;
        }

        .weight-badge {
            background: #fff0e6;
            color: #d35400;
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 13px;
            font-weight: 500;
            display: inline-block;
        }

        .score-badge {
            background: #e8f5e9;
            color: #388e3c;
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 13px;
            font-weight: 500;
            display: inline-block;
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

        .action-buttons {
            display: flex;
            gap: 8px;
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
        <a href="${pageContext.request.contextPath}/admin/dashboard.jsp">首页</a> >
        <a href="${pageContext.request.contextPath}/indicator/list">指标体系管理</a> >
        二级指标管理
    </div>

    <div class="page-header">
        <div>
            <h2>二级指标管理</h2>
            <c:if test="${not empty firstIndicator}">
                <div class="first-indicator-info">
                    <h3>
                        <i class="fas fa-chart-line"></i> ${firstIndicator.indicatorCode} - ${firstIndicator.indicatorName}
                    </h3>
                    <p>${firstIndicator.description}</p>
                </div>
            </c:if>
        </div>
        <div class="btn-group">
            <a href="${pageContext.request.context极}/indicator/list" class="btn">
                <i class="fas fa-arrow-left"></极> 返回指标列表
            </a>
            <c:if test="${not empty firstIndicator}">
                <a href="${pageContext.request.contextPath}/indicator/second/add?firstId=${firstIndicator.id}"
                   class="btn btn-success">
                    <i class="fas fa-plus"></i> 添加二级指标
                </a>
            </c:if>
        </div>
    </div>

    <c:if test="${not empty error}">
        <div class="error-message">
            <i class="fas fa-exclamation-triangle"></i> ${error}
        </div>
    </c:if>

    <!-- 二级指标列表 -->
    <div class="indicator-section">
        <div class="section-header">
            <div class="section-title">二级指标列表</div>
        </div>

        <c:choose>
            <c:when test="${not empty secondIndicators}">
                <table class="table">
                    <thead>
                    <tr>
                        <th>指标编号</th>
                        <th>指标名称</th>
                        <th>权重</th>
                        <th>满分</th>
                        <th>排序</th>
                        <th>状态</th>
                        <th>创建时间</th>
                        <th>操作</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="indicator" items="${secondIndicators}">
                        <tr>
                            <td>
                                <span class="indicator-code">${indicator.indicatorCode}</span>
                            </td>
                            <td>${indicator.indicatorName}</td>
                            <td>
                                <c:if test="${indicator.weight != null}">
                                            <span class="weight-badge">
                                                <fmt:formatNumber value="${indicator.weight}" pattern="#0.##"/>%
                                            </span>
                                </c:if>
                                <c:if test="${indicator.weight == null}">-</c:if>
                            </td>
                            <td>
                                <c:if test="${indicator.maxScore != null}">
                                            <span class="score-badge">
                                                <fmt:formatNumber value="${indicator.maxScore}" pattern="#0.##"/>分
                                            </span>
                                </c:if>
                                <c:if test="${indicator.maxScore == null}">-</c:if>
                            </td>
                            <td>${indicator.sortOrder}</td>
                            <td>
                                <c:choose>
                                    <c:when test="${indicator.status == 1}">
                                        <span class="status-active">启用</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="status-inactive">禁用</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td>
                                <fmt:formatDate value="${indicator.createTime}" pattern="yyyy-MM-dd"/>
                            </td>
                            <td>
                                <div class="action-buttons">
                                    <a href="${pageContext.request.contextPath}/indicator/second/edit?id=${indicator.id}"
                                       class="btn btn-small btn-icon">
                                        <i class="fas fa-edit"></i> 编辑
                                    </a>
                                    <a href="${pageContext.request.contextPath}/indicator/second/delete?id=${indicator.id}"
                                       class="btn btn-danger btn-small btn-icon"
                                       onclick="return confirm('确定要删除这个二级指标吗？')">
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
                    <h3>该一级指标下暂无二级指标</h3>
                    <p>请添加新的二级指标以开始管理</p>
                    <c:if test="${not empty firstIndicator}">
                        <p style="margin-top: 20px;">
                            <a href="${pageContext.request.contextPath}/indicator/second/add?firstId=${firstIndicator.id}"
                               class="btn btn-success">
                                <i class="fas fa-plus"></i> 添加二级指标
                            </a>
                        </p>
                    </c:if>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</div>

<!-- Font Awesome 图标库 -->
<script src="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/js/all.min.js"></script>
</body>
</html>