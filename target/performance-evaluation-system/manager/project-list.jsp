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
        }
        
        .btn:hover {
            transform: translateY(-2px);
        }
        
        .content-card {
            background: white;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            overflow: hidden;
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
        
        .status-active {
            color: #28a745;
            font-weight: bold;
        }
        
        .status-inactive {
            color: #dc3545;
            font-weight: bold;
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
        
        .project-name-link {
            color: #1e40af;
            text-decoration: none;
            font-weight: 500;
        }
        
        .project-name-link:hover {
            text-decoration: underline;
        }
        
        .budget-amount {
            font-weight: bold;
            color: #059669;
        }
    </style>
</head>
<body>
    <div class="header">
        <h1>政府采购信息化项目绩效评价系统</h1>
        <div class="user-info">
            <span>欢迎，${sessionScope.currentUser.realName}（管理方用户）</span>
            <a href="${pageContext.request.contextPath}/login?action=logout" class="logout-btn">退出登录</a>
        </div>
    </div>
    
    <div class="container">
        <div class="breadcrumb">
            <a href="${pageContext.request.contextPath}/dashboard">首页</a> > 项目管理
        </div>
        
        <div class="page-header">
            <h2>项目管理</h2>
        </div>
        
        <div class="content-card">
            <c:choose>
                <c:when test="${empty projects}">
                    <div class="empty-state">
                        <i>📊</i>
                        <h3>暂无项目数据</h3>
                        <p>当前没有项目信息，请添加新的项目</p>
                    </div>
                </c:when>
                <c:otherwise>
                    <table class="table">
                        <thead>
                            <tr>
                                <th>项目名称</th>
                                <th>项目编号</th>
                                <th>项目经理</th>
                                <th>预算金额</th>
                                <th>状态</th>
                                <th>创建时间</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="project" items="${projects}">
                                <tr>
                                    <td>
                                        <span class="project-name-link">${project.projectName}</span>
                                    </td>
                                    <td>${project.projectCode}</td>
                                    <td>${project.projectManager}</td>
                                    <td>
                                        <span class="budget-amount">
                                            <fmt:formatNumber value="${project.budget}" pattern="#,##0.00"/>万元
                                        </span>
                                    </td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${project.status == 1}">
                                                <span class="status-active">进行中</span>
                                            </c:when>
                                            <c:when test="${project.status == 0}">
                                                <span class="status-inactive">已完成</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span>未知状态</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>
                                        <fmt:formatDate value="${project.createTime}" pattern="yyyy-MM-dd"/>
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