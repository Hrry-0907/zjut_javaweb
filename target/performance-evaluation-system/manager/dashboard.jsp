<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>管理方用户 - 政府采购信息化项目绩效评价系统</title>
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
        
        .welcome-card {
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            margin-bottom: 30px;
            text-align: center;
        }
        
        .welcome-card h2 {
            color: #333;
            margin-bottom: 10px;
        }
        
        .welcome-card p {
            color: #666;
            font-size: 16px;
        }
        
        .menu-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 20px;
        }
        
        .menu-card {
            background: white;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            transition: transform 0.3s, box-shadow 0.3s;
            cursor: pointer;
        }
        
        .menu-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 5px 20px rgba(0,0,0,0.15);
        }
        
        .menu-card h3 {
            color: #333;
            margin-bottom: 10px;
            font-size: 18px;
        }
        
        .menu-card p {
            color: #666;
            margin-bottom: 15px;
            line-height: 1.5;
        }
        
        .menu-card .btn {
            background: linear-gradient(135deg, #1e40af 0%, #1e3a8a 100%);
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 5px;
            text-decoration: none;
            display: inline-block;
            transition: transform 0.2s;
        }
        
        .menu-card .btn:hover {
            transform: translateY(-2px);
        }
        
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }
        
        .stat-card {
            background: white;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            text-align: center;
        }
        
        .stat-number {
            font-size: 32px;
            font-weight: bold;
            color: #1e40af;
            margin-bottom: 5px;
        }
        
        .stat-label {
            color: #666;
            font-size: 14px;
        }
        
        .user-dept-info {
            background: linear-gradient(135deg, #f8fafc 0%, #e2e8f0 100%);
            padding: 15px;
            border-radius: 8px;
            margin-bottom: 20px;
            border-left: 4px solid #1e40af;
        }
        
        .user-dept-info h3 {
            color: #1e40af;
            margin-bottom: 5px;
        }
        
        .user-dept-info p {
            color: #6b7280;
            margin: 0;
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
        <div class="user-dept-info">
            <h3>当前部门：${sessionScope.currentUser.departmentName != null ? sessionScope.currentUser.departmentName : '未分配部门'}</h3>
            <p>您可以管理本部门的项目、用户和绩效评价任务</p>
        </div>
        
        <div class="welcome-card">
            <h2>管理方用户控制台</h2>
            <p>您可以管理评价方用户、部门项目、指标体系和绩效评价任务</p>
        </div>
        
        <div class="stats-grid">
            <div class="stat-card">
                <div class="icon">👥</div>
                <div class="stat-number">${managedUsers}</div>
                <div class="stat-label">管理用户数</div>
            </div>
            <div class="stat-card">
                <div class="icon">📊</div>
                <div class="stat-number">${departmentProjects}</div>
                <div class="stat-label">部门项目数</div>
            </div>
            <div class="stat-card">
                <div class="icon">📋</div>
                <div class="stat-number">${evaluationTasks}</div>
                <div class="stat-label">评价任务数</div>
            </div>
            <div class="stat-card">
                <div class="icon">✅</div>
                <div class="stat-number">${completedEvaluations}</div>
                <div class="stat-label">已完成评价</div>
            </div>
        </div>
        
        <div class="menu-grid">
            <div class="menu-card" onclick="location.href='${pageContext.request.contextPath}/user/list'">
                <h3>用户管理</h3>
                <p>管理评价方用户信息，包括用户的增删改查操作，按部门展示用户信息</p>
                <a href="${pageContext.request.contextPath}/user/list" class="btn">进入管理</a>
            </div>
            
            <div class="menu-card" onclick="location.href='${pageContext.request.contextPath}/department/list'">
                <h3>部门管理</h3>
                <p>浏览和管理部门信息，支持条件模糊查询，查看部门下属人员信息</p>
                <a href="${pageContext.request.contextPath}/department/list" class="btn">进入管理</a>
            </div>
            
            <div class="menu-card" onclick="location.href='${pageContext.request.contextPath}/project/list'">
                <h3>项目管理</h3>
                <p>管理信息化项目信息，上传项目文档，按部门展示项目信息</p>
                <a href="${pageContext.request.contextPath}/project/list" class="btn">进入管理</a>
            </div>
            
            <div class="menu-card" onclick="location.href='${pageContext.request.contextPath}/indicator/list'">
                <h3>指标体系管理</h3>
                <p>管理评价指标体系，包括一级指标和二级指标的增删改查操作</p>
                <a href="${pageContext.request.contextPath}/indicator/list" class="btn">进入管理</a>
            </div>
            
            <div class="menu-card" onclick="location.href='${pageContext.request.contextPath}/evaluation/list'">
                <h3>绩效评价管理</h3>
                <p>创建和管理绩效评价任务，设置评价指标权重，查看评价结果</p>
                <a href="${pageContext.request.contextPath}/evaluation/list" class="btn">进入管理</a>
            </div>
            
            <div class="menu-card" onclick="location.href='${pageContext.request.contextPath}/dashboard'">
                <h3>返回首页</h3>
                <p>返回到管理控制台首页，查看系统概览和统计信息</p>
                <a href="${pageContext.request.contextPath}/dashboard" class="btn">返回首页</a>
            </div>
        </div>
    </div>
</body>
</html> 