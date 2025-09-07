<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>评价控制台 - 政府采购信息化项目绩效评价系统</title>
    <style>
        body {
            font-family: 'Microsoft YaHei', Arial, sans-serif;
            background-color: #f5f7fa;
            margin: 0;
            padding: 20px;
        }
        
        .header {
            background: linear-gradient(135deg, #1e3a8a 0%, #1e40af 100%);
            color: white;
            padding: 15px 20px;
            border-radius: 10px;
            margin-bottom: 20px;
        }
        
        .container {
            max-width: 1200px;
            margin: 0 auto;
        }
        
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }
        
        .stats-card {
            background: white;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            text-align: center;
        }
        
        .stats-card h3 {
            color: #1e40af;
            font-size: 24px;
            margin: 10px 0;
        }
        
        .welcome-section {
            background: white;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            margin-bottom: 20px;
            text-align: center;
        }
        
        .welcome-section h2 {
            color: #1e40af;
            margin-bottom: 10px;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>政府采购信息化项目绩效评价系统</h1>
            <p>欢迎，${sessionScope.currentUser.realName}（评价方用户）</p>
            <a href="${pageContext.request.contextPath}/login?action=logout" style="color: white;">退出登录</a>
        </div>
        
        <div class="welcome-section">
            <h2>评价控制台</h2>
            <p>欢迎使用政府采购信息化项目绩效评价系统</p>
        </div>
        
        <div class="stats-grid">
            <div class="stats-card">
                <h3>${pendingTasks}</h3>
                <p>待评价任务</p>
            </div>
            <div class="stats-card">
                <h3>${inProgressTasks}</h3>
                <p>进行中任务</p>
            </div>
            <div class="stats-card">
                <h3>${completedTasks}</h3>
                <p>已完成任务</p>
            </div>
            <div class="stats-card">
                <h3>${completionRate}%</h3>
                <p>完成率</p>
            </div>
        </div>
        
        <div style="background: white; padding: 20px; border-radius: 10px; box-shadow: 0 2px 10px rgba(0,0,0,0.1);">
            <h3>快捷操作</h3>
            <p><a href="${pageContext.request.contextPath}/evaluator/tasks">评价任务管理</a></p>
            <p><a href="${pageContext.request.contextPath}/evaluator/my-evaluations">我的评价记录</a></p>
        </div>
    </div>
</body>
</html> 