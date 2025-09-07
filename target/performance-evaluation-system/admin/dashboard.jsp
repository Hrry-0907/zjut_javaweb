<%--<%@ page contentType="text/html;charset=UTF-8" language="java" %>--%>
<%--<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>--%>
<%--<!DOCTYPE html>--%>
<%--<html lang="zh-CN">--%>
<%--<head>--%>
<%--    <meta charset="UTF-8">--%>
<%--    <meta name="viewport" content="width=device-width, initial-scale=1.0">--%>
<%--    <title>系统管理员 - 政府采购信息化项目绩效评价系统</title>--%>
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
<%--        .welcome-card {--%>
<%--            background: white;--%>
<%--            padding: 30px;--%>
<%--            border-radius: 10px;--%>
<%--            box-shadow: 0 2px 10px rgba(0,0,0,0.1);--%>
<%--            margin-bottom: 30px;--%>
<%--            text-align: center;--%>
<%--        }--%>
<%--        --%>
<%--        .welcome-card h2 {--%>
<%--            color: #1e40af;--%>
<%--            margin-bottom: 10px;--%>
<%--            font-size: 28px;--%>
<%--        }--%>
<%--        --%>
<%--        .welcome-card p {--%>
<%--            color: #6b7280;--%>
<%--            font-size: 16px;--%>
<%--        }--%>
<%--        --%>
<%--        .menu-grid {--%>
<%--            display: grid;--%>
<%--            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));--%>
<%--            gap: 20px;--%>
<%--        }--%>
<%--        --%>
<%--        .menu-card {--%>
<%--            background: white;--%>
<%--            padding: 25px;--%>
<%--            border-radius: 10px;--%>
<%--            box-shadow: 0 2px 10px rgba(0,0,0,0.1);--%>
<%--            transition: transform 0.3s, box-shadow 0.3s;--%>
<%--            cursor: pointer;--%>
<%--        }--%>
<%--        --%>
<%--        .menu-card:hover {--%>
<%--            transform: translateY(-5px);--%>
<%--            box-shadow: 0 5px 20px rgba(0,0,0,0.15);--%>
<%--        }--%>
<%--        --%>
<%--        .menu-card h3 {--%>
<%--            color: #333;--%>
<%--            margin-bottom: 10px;--%>
<%--            font-size: 18px;--%>
<%--            display: flex;--%>
<%--            align-items: center;--%>
<%--        }--%>
<%--        --%>
<%--        .menu-card h3::before {--%>
<%--            content: '';--%>
<%--            width: 4px;--%>
<%--            height: 20px;--%>
<%--            background: linear-gradient(135deg, #1e40af 0%, #1e3a8a 100%);--%>
<%--            margin-right: 10px;--%>
<%--            border-radius: 2px;--%>
<%--        }--%>
<%--        --%>
<%--        .menu-card p {--%>
<%--            color: #6b7280;--%>
<%--            margin-bottom: 15px;--%>
<%--            line-height: 1.5;--%>
<%--        }--%>
<%--        --%>
<%--        .menu-card .btn {--%>
<%--            background: linear-gradient(135deg, #1e40af 0%, #1e3a8a 100%);--%>
<%--            color: white;--%>
<%--            padding: 10px 20px;--%>
<%--            border: none;--%>
<%--            border-radius: 5px;--%>
<%--            text-decoration: none;--%>
<%--            display: inline-block;--%>
<%--            transition: transform 0.2s;--%>
<%--        }--%>
<%--        --%>
<%--        .menu-card .btn:hover {--%>
<%--            transform: translateY(-2px);--%>
<%--        }--%>
<%--        --%>
<%--        .stats-grid {--%>
<%--            display: grid;--%>
<%--            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));--%>
<%--            gap: 20px;--%>
<%--            margin-bottom: 30px;--%>
<%--        }--%>
<%--        --%>
<%--        .stat-card {--%>
<%--            background: white;--%>
<%--            padding: 20px;--%>
<%--            border-radius: 10px;--%>
<%--            box-shadow: 0 2px 10px rgba(0,0,0,0.1);--%>
<%--            text-align: center;--%>
<%--            transition: transform 0.3s;--%>
<%--        }--%>
<%--        --%>
<%--        .stat-card:hover {--%>
<%--            transform: translateY(-3px);--%>
<%--        }--%>
<%--        --%>
<%--        .stat-card .icon {--%>
<%--            font-size: 32px;--%>
<%--            margin-bottom: 10px;--%>
<%--        }--%>
<%--        --%>
<%--        .stat-number {--%>
<%--            font-size: 32px;--%>
<%--            font-weight: bold;--%>
<%--            color: #1e40af;--%>
<%--            margin-bottom: 5px;--%>
<%--        }--%>
<%--        --%>
<%--        .stat-label {--%>
<%--            color: #6b7280;--%>
<%--            font-size: 14px;--%>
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
<%--        <div class="welcome-card">--%>
<%--            <h2>系统管理员控制台</h2>--%>
<%--            <p>您可以管理系统用户、查看系统统计信息，确保系统正常运行</p>--%>
<%--        </div>--%>
<%--        --%>
<%--        <div class="stats-grid">--%>
<%--            <div class="stat-card">--%>
<%--                <div class="icon">👥</div>--%>
<%--                <div class="stat-number">${totalUsers}</div>--%>
<%--                <div class="stat-label">总用户数</div>--%>
<%--            </div>--%>
<%--            <div class="stat-card">--%>
<%--                <div class="icon">🏢</div>--%>
<%--                <div class="stat-number">${totalDepartments}</div>--%>
<%--                <div class="stat-label">活跃部门</div>--%>
<%--            </div>--%>
<%--            <div class="stat-card">--%>
<%--                <div class="icon">📊</div>--%>
<%--                <div class="stat-number">${totalProjects}</div>--%>
<%--                <div class="stat-label">进行中项目</div>--%>
<%--            </div>--%>
<%--            <div class="stat-card">--%>
<%--                <div class="icon">📋</div>--%>
<%--                <div class="stat-number">${totalIndicators}</div>--%>
<%--                <div class="stat-label">评价指标</div>--%>
<%--            </div>--%>
<%--        </div>--%>
<%--        --%>
<%--        <div class="menu-grid">--%>
<%--            <div class="menu-card" onclick="location.href='${pageContext.request.contextPath}/user/list'">--%>
<%--                <h3>用户管理</h3>--%>
<%--                <p>管理系统中的所有用户，包括管理方用户和评价方用户的增删改查操作</p>--%>
<%--                <a href="${pageContext.request.contextPath}/user/list" class="btn">进入管理</a>--%>
<%--            </div>--%>
<%--            --%>
<%--            <div class="menu-card" onclick="location.href='${pageContext.request.contextPath}/department/list'">--%>
<%--                <h3>部门管理</h3>--%>
<%--                <p>查看和管理系统中的部门信息，了解各部门的基本情况</p>--%>
<%--                <a href="${pageContext.request.contextPath}/department/list" class="btn">查看部门</a>--%>
<%--            </div>--%>
<%--            --%>
<%--            <div class="menu-card" onclick="location.href='${pageContext.request.contextPath}/project/list'">--%>
<%--                <h3>项目管理</h3>--%>
<%--                <p>管理信息化项目信息，查看项目进展和相关文档</p>--%>
<%--                <a href="${pageContext.request.contextPath}/project/list" class="btn">项目管理</a>--%>
<%--            </div>--%>
<%--            --%>
<%--            <div class="menu-card" onclick="location.href='${pageContext.request.contextPath}/indicator/list'">--%>
<%--                <h3>指标体系管理</h3>--%>
<%--                <p>管理评价指标体系，包括一级指标和二级指标的设置</p>--%>
<%--                <a href="${pageContext.request.contextPath}/indicator/list" class="btn">指标管理</a>--%>
<%--            </div>--%>
<%--            --%>
<%--            <div class="menu-card" onclick="location.href='${pageContext.request.contextPath}/evaluation/list'">--%>
<%--                <h3>评价管理</h3>--%>
<%--                <p>管理绩效评价任务，查看评价进度和结果</p>--%>
<%--                <a href="${pageContext.request.contextPath}/evaluation/list" class="btn">评价管理</a>--%>
<%--            </div>--%>
<%--            --%>
<%--            <div class="menu-card" onclick="location.href='#'">--%>
<%--                <h3>系统设置</h3>--%>
<%--                <p>系统参数配置，日志查看和系统维护功能</p>--%>
<%--                <a href="#" class="btn">系统设置</a>--%>
<%--            </div>--%>
<%--        </div>--%>
<%--    </div>--%>
<%--</body>--%>
<%--</html>--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>系统管理员 - 政府采购信息化项目绩效评价系统</title>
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
            --card-bg: rgba(255, 255, 255, 0.95);
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            transition: all 0.3s ease;
        }

        body {
            font-family: 'Noto Sans SC', 'Microsoft YaHei', Arial, sans-serif;
            background-color: #fef4ec;
            background-image: url("${pageContext.request.contextPath}/bg-pattern.png");
            background-size: 300px;
            min-height: 100vh;
        }

        /* 头部样式 */
        .header {
            background: var(--gradient-orange);
            color: white;
            padding: 20px 30px;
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
            font-size: 24px;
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
            padding: 10px 20px;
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

        /* 欢迎区域 */
        .welcome-card {
            background: var(--card-bg);
            padding: 40px;
            border-radius: var(--border-radius);
            box-shadow: var(--shadow);
            margin-bottom: 35px;
            text-align: center;
            position: relative;
            border-top: 5px solid var(--primary-orange);
            animation: fadeInUp 0.6s cubic-bezier(0.22, 0.61, 0.36, 1) forwards;
        }

        .welcome-card::after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 50%;
            transform: translateX(-50%);
            width: 150px;
            height: 4px;
            background: linear-gradient(90deg, #ff6f00, #d32f2f);
            border-radius: 2px;
        }

        .welcome-card h2 {
            color: var(--dark-orange);
            margin-bottom: 15px;
            font-size: 32px;
            letter-spacing: 0.5px;
        }

        .welcome-card p {
            color: #8a4e0f;
            font-size: 17px;
            max-width: 700px;
            margin: 0 auto;
            line-height: 1.6;
        }

        /* 统计卡片 */
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(230px, 1fr));
            gap: 22px;
            margin-bottom: 40px;
        }

        .stat-card {
            background: var(--card-bg);
            padding: 30px 25px;
            border-radius: var(--border-radius);
            box-shadow: var(--shadow);
            text-align: center;
            position: relative;
            overflow: hidden;
            animation: fadeInUp 0.5s cubic-bezier(0.22, 0.61, 0.36, 1) forwards;
        }

        .stat-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 16px 24px rgba(222, 90, 0, 0.3);
        }

        .stat-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 5px;
            background: linear-gradient(90deg, var(--primary-orange), var(--primary-red));
        }

        .icon-circle {
            width: 70px;
            height: 70px;
            margin: 0 auto 20px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 28px;
        }

        .stat-card:nth-child(1) .icon-circle {
            background: linear-gradient(45deg, #fff6f2, #ffe5d8);
            color: var(--primary-orange);
        }

        .stat-card:nth-child(2) .icon-circle {
            background: linear-gradient(45deg, #fff1e5, #ffd8c2);
            color: #ff6f00;
        }

        .stat-card:nth-child(3) .icon-circle {
            background: linear-gradient(45deg, #fff5f5, #ffeae6);
            color: var(--dark-red);
        }

        .stat-card:nth-child(4) .icon-circle {
            background: linear-gradient(45deg, #fff9e0, #fff0be);
            color: #f57c00;
        }

        .stat-number {
            font-size: 38px;
            font-weight: 700;
            color: var(--dark-orange);
            margin-bottom: 10px;
            letter-spacing: 1px;
        }

        .stat-label {
            color: #6b3509;
            font-size: 16px;
        }

        /* 菜单网格 */
        .menu-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 25px;
        }

        .menu-card {
            background: var(--card-bg);
            padding: 30px;
            border-radius: var(--border-radius);
            box-shadow: var(--shadow);
            transition: all 0.4s ease;
            position: relative;
            overflow: hidden;
            animation: fadeInUp 0.5s cubic-bezier(0.22, 0.61, 0.36, 1) forwards;
            border-left: 4px solid var(--primary-orange);
        }

        .menu-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 20px 30px rgba(222, 90, 0, 0.3);
        }

        .menu-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: linear-gradient(45deg, transparent, rgba(255,255,255,0.3));
            opacity: 0.1;
        }

        .menu-card h3 {
            color: var(--dark-orange);
            margin-bottom: 20px;
            font-size: 22px;
            font-weight: 700;
            display: flex;
            align-items: center;
        }

        .menu-card h3 i {
            width: 42px;
            height: 42px;
            background: rgba(255, 159, 0, 0.15);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: var(--dark-orange);
            font-size: 20px;
            margin-right: 15px;
        }

        .menu-card p {
            color: #734116;
            margin-bottom: 25px;
            line-height: 1.7;
            font-size: 15px;
        }

        .menu-card .btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            background: var(--gradient-orange);
            color: white;
            padding: 12px 28px;
            border: none;
            border-radius: 50px;
            text-decoration: none;
            font-weight: 600;
            font-size: 15px;
            transition: all 0.3s ease;
            cursor: pointer;
            box-shadow: 0 5px 15px rgba(226, 95, 0, 0.35);
        }

        .menu-card .btn:hover {
            background: var(--gradient-light);
            transform: translateY(-3px);
            box-shadow: 0 8px 20px rgba(226, 95, 0, 0.5);
        }

        .menu-card .btn:active {
            transform: translateY(1px);
            box-shadow: 0 3px 10px rgba(226, 95, 0, 0.4);
        }

        /* 动画效果 */
        @keyframes fadeInUp {
            from { opacity: 0; transform: translateY(25px); }
            to { opacity: 1; transform: translateY(0); }
        }

        /* 延迟动画 */
        .stat-card:nth-child(1) { animation-delay: 0.1s; }
        .stat-card:nth-child(2) { animation-delay: 0.2s; }
        .stat-card:nth-child(3) { animation-delay: 0.3s; }
        .stat-card:nth-child(4) { animation-delay: 0.4s; }

        .menu-card:nth-child(1) { animation-delay: 0.2s; }
        .menu-card:nth-child(2) { animation-delay: 0.3s; }
        .menu-card:nth-child(3) { animation-delay: 0.4s; }
        .menu-card:nth-child(4) { animation-delay: 0.5s; }
        .menu-card:nth-child(5) { animation-delay: 0.6s; }
        .menu-card:nth-child(6) { animation-delay: 0.7s; }

        /* 响应式设计 */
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

            .welcome-card {
                padding: 30px 20px;
            }

            .stat-card {
                padding: 25px 20px;
            }
        }

        @media (max-width: 480px) {
            .header h1 {
                font-size: 20px;
            }

            .welcome-card h2 {
                font-size: 26px;
            }

            .menu-card {
                padding: 25px;
            }
        }
    </style>
</head>
<body>
<!-- 头部区域 -->
<div class="header">
    <h1>政府采购信息化项目绩效评价系统</h1>
    <div class="user-info">
        <span>欢迎，${sessionScope.currentUser.realName}（系统管理员）</span>
        <a href="${pageContext.request.contextPath}/login?action=logout" class="logout-btn">
            <i class="fas fa-sign-out-alt"></i> 退出登录
        </a>
    </div>
</div>

<div class="container">
    <!-- 欢迎卡片 -->
    <div class="welcome-card">
        <h2>系统管理员控制台</h2>
        <p>您可以管理系统用户、查看系统统计信息，确保系统正常运行</p>
    </div>

    <!-- 统计卡片区域 -->
    <div class="stats-grid">
        <div class="stat-card">
            <div class="icon-circle">
                <i class="fas fa-users"></i>
            </div>
            <div class="stat-number">${totalUsers}</div>
            <div class="stat-label">总用户数</div>
        </div>

        <div class="stat-card">
            <div class="icon-circle">
                <i class="fas fa-building"></i>
            </div>
            <div class="stat-number">${totalDepartments}</div>
            <div class="stat-label">活跃部门</div>
        </div>

        <div class="stat-card">
            <div class="icon-circle">
                <i class="fas fa-project-diagram"></i>
            </div>
            <div class="stat-number">${totalProjects}</div>
            <div class="stat-label">进行中项目</div>
        </div>

        <div class="stat-card">
            <div class="icon-circle">
                <i class="fas fa-chart-pie"></i>
            </div>
            <div class="stat-number">${totalIndicators}</div>
            <div class="stat-label">评价指标</div>
        </div>
    </div>

    <!-- 功能菜单区域 -->
    <div class="menu-grid">
        <div class="menu-card">
            <h3><i class="fas fa-user-cog"></i> 用户管理</h3>
            <p>管理系统中的所有用户，包括管理方用户和评价方用户的增删改查操作</p>
            <a href="${pageContext.request.contextPath}/user/list" class="btn">
                <i class="fas fa-cogs"></i> 进入管理
            </a>
        </div>

        <div class="menu-card">
            <h3><i class="fas fa-sitemap"></i> 部门管理</h3>
            <p>查看和管理系统中的部门信息，了解各部门的基本情况</p>
            <a href="${pageContext.request.contextPath}/department/list" class="btn">
                <i class="fas fa-bullseye"></i> 查看部门
            </a>
        </div>

        <div class="menu-card">
            <h3><i class="fas fa-tasks"></i> 项目管理</h3>
            <p>管理信息化项目信息，查看项目进展和相关文档</p>
            <a href="${pageContext.request.contextPath}/project/list" class="btn">
                <i class="fas fa-check-circle"></i> 项目管理
            </a>
        </div>

        <div class="menu-card">
            <h3><i class="fas fa-tachometer-alt"></i> 指标体系管理</h3>
            <p>管理评价指标体系，包括一级指标和二级指标的设置</p>
            <a href="${pageContext.request.contextPath}/indicator/list" class="btn">
                <i class="fas fa-sliders-h"></i> 指标管理
            </a>
        </div>

        <div class="menu-card">
            <h3><i class="fas fa-file-alt"></i> 评价管理</h3>
            <p>管理绩效评价任务，查看评价进度和结果</p>
            <a href="${pageContext.request.contextPath}/evaluation/list" class="btn">
                <i class="fas fa-file-contract"></i> 评价管理
            </a>
        </div>

        <div class="menu-card">
            <h3><i class="fas fa-cogs"></i> 系统设置</h3>
            <p>系统参数配置，日志查看和系统维护功能</p>
            <a href="#" class="btn">
                <i class="fas fa-toolbox"></i> 系统设置
            </a>
        </div>
    </div>
</div>

<script>
    // 添加菜单卡片悬停效果
    document.addEventListener('DOMContentLoaded', function() {
        const menuCards = document.querySelectorAll('.menu-card');
        menuCards.forEach(card => {
            card.addEventListener('mouseenter', function() {
                const btn = this.querySelector('.btn');
                if(btn) btn.style.transform = 'translateY(-3px)';
            });

            card.addEventListener('mouseleave', function() {
                const btn = this.querySelector('.btn');
                if(btn) btn.style.transform = 'translateY(0)';
            });
        });
    });
</script>
</body>
</html>