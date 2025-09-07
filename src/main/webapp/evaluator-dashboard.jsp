<%--<%@ page contentType="text/html;charset=UTF-8" language="java" %>--%>
<%--<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>--%>
<%--<!DOCTYPE html>--%>
<%--<html lang="zh-CN">--%>
<%--<head>--%>
<%--    <meta charset="UTF-8">--%>
<%--    <meta name="viewport" content="width=device-width, initial-scale=1.0">--%>
<%--    <title>评价控制台 - 政府采购信息化项目绩效评价系统</title>--%>
<%--    <style>--%>
<%--        body {--%>
<%--            font-family: 'Microsoft YaHei', Arial, sans-serif;--%>
<%--            background-color: #f5f7fa;--%>
<%--            margin: 0;--%>
<%--            padding: 20px;--%>
<%--        }--%>
<%--        --%>
<%--        .header {--%>
<%--            background: linear-gradient(135deg, #1e3a8a 0%, #1e40af 100%);--%>
<%--            color: white;--%>
<%--            padding: 15px 20px;--%>
<%--            border-radius: 10px;--%>
<%--            margin-bottom: 20px;--%>
<%--            display: flex;--%>
<%--            justify-content: space-between;--%>
<%--            align-items: center;--%>
<%--        }--%>
<%--        --%>
<%--        .container {--%>
<%--            max-width: 1200px;--%>
<%--            margin: 0 auto;--%>
<%--        }--%>
<%--        --%>
<%--        .stats-grid {--%>
<%--            display: grid;--%>
<%--            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));--%>
<%--            gap: 20px;--%>
<%--            margin-bottom: 30px;--%>
<%--        }--%>
<%--        --%>
<%--        .stats-card {--%>
<%--            background: white;--%>
<%--            padding: 20px;--%>
<%--            border-radius: 10px;--%>
<%--            box-shadow: 0 2px 10px rgba(0,0,0,0.1);--%>
<%--            text-align: center;--%>
<%--        }--%>
<%--        --%>
<%--        .stats-card h3 {--%>
<%--            color: #1e40af;--%>
<%--            font-size: 24px;--%>
<%--            margin: 10px 0;--%>
<%--        }--%>
<%--        --%>
<%--        .welcome-section {--%>
<%--            background: white;--%>
<%--            padding: 20px;--%>
<%--            border-radius: 10px;--%>
<%--            box-shadow: 0 2px 10px rgba(0,0,0,0.1);--%>
<%--            margin-bottom: 20px;--%>
<%--            text-align: center;--%>
<%--        }--%>
<%--        --%>
<%--        .welcome-section h2 {--%>
<%--            color: #1e40af;--%>
<%--            margin-bottom: 10px;--%>
<%--        }--%>
<%--        --%>
<%--        .quick-actions {--%>
<%--            background: white;--%>
<%--            padding: 20px;--%>
<%--            border-radius: 10px;--%>
<%--            box-shadow: 0 2px 10px rgba(0,0,0,0.1);--%>
<%--        }--%>
<%--        --%>
<%--        .quick-actions h3 {--%>
<%--            color: #1e40af;--%>
<%--            margin-bottom: 15px;--%>
<%--        }--%>
<%--        --%>
<%--        .action-links {--%>
<%--            display: grid;--%>
<%--            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));--%>
<%--            gap: 15px;--%>
<%--        }--%>
<%--        --%>
<%--        .action-link {--%>
<%--            display: block;--%>
<%--            padding: 15px;--%>
<%--            background: linear-gradient(135deg, #1e40af 0%, #1e3a8a 100%);--%>
<%--            color: white;--%>
<%--            text-decoration: none;--%>
<%--            border-radius: 8px;--%>
<%--            text-align: center;--%>
<%--            transition: transform 0.2s;--%>
<%--        }--%>
<%--        --%>
<%--        .action-link:hover {--%>
<%--            transform: translateY(-2px);--%>
<%--            color: white;--%>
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
<%--            color: white;--%>
<%--        }--%>
<%--    </style>--%>
<%--</head>--%>
<%--<body>--%>
<%--    <div class="container">--%>
<%--        <div class="header">--%>
<%--            <div>--%>
<%--                <h1>政府采购信息化项目绩效评价系统</h1>--%>
<%--                <p>欢迎，${sessionScope.currentUser.realName}（评价方用户）</p>--%>
<%--            </div>--%>
<%--            <a href="${pageContext.request.contextPath}/login?action=logout" class="logout-btn">退出登录</a>--%>
<%--        </div>--%>
<%--        --%>
<%--        <div class="welcome-section">--%>
<%--            <h2>评价控制台</h2>--%>
<%--            <p>欢迎使用政府采购信息化项目绩效评价系统，您可以在这里管理和执行项目评价任务</p>--%>
<%--        </div>--%>
<%--        --%>
<%--        <div class="stats-grid">--%>
<%--            <div class="stats-card">--%>
<%--                <h3>${pendingTasks}</h3>--%>
<%--                <p>待评价任务</p>--%>
<%--            </div>--%>
<%--            <div class="stats-card">--%>
<%--                <h3>${inProgressTasks}</h3>--%>
<%--                <p>进行中任务</p>--%>
<%--            </div>--%>
<%--            <div class="stats-card">--%>
<%--                <h3>${completedTasks}</h3>--%>
<%--                <p>已完成任务</p>--%>
<%--            </div>--%>
<%--            <div class="stats-card">--%>
<%--                <h3>${completionRate}%</h3>--%>
<%--                <p>完成率</p>--%>
<%--            </div>--%>
<%--        </div>--%>
<%--        --%>
<%--        <div class="quick-actions">--%>
<%--            <h3>快捷操作</h3>--%>
<%--            <div class="action-links">--%>
<%--                <a href="${pageContext.request.contextPath}/evaluator/tasks" class="action-link">--%>
<%--                    📋 评价任务管理--%>
<%--                </a>--%>
<%--                <a href="${pageContext.request.contextPath}/evaluator/tasks?status=NOT_STARTED" class="action-link">--%>
<%--                    ⏳ 待开始任务--%>
<%--                </a>--%>
<%--                <a href="${pageContext.request.contextPath}/evaluator/tasks?status=IN_PROGRESS" class="action-link">--%>
<%--                    🔄 进行中任务--%>
<%--                </a>--%>
<%--                <a href="${pageContext.request.contextPath}/evaluator/my-evaluations" class="action-link">--%>
<%--                    ✅ 我的评价记录--%>
<%--                </a>--%>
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
    <title>评价控制台 - 政府采购信息化项目绩效评价系统</title>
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
            padding: 20px;
            min-height: 100vh;
        }

        .container {
            max-width: 1200px;
            margin: 0 auto;
        }

        /* 头部样式 */
        .header {
            background: var(--gradient-orange);
            color: white;
            padding: 20px 25px;
            border-radius: var(--border-radius);
            margin-bottom: 25px;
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
            width: 150px;
            background: linear-gradient(45deg, transparent, rgba(255,255,255,0.15));
            transform: rotate(30deg);
        }

        .header-content h1 {
            font-size: 26px;
            font-weight: 700;
            margin-bottom: 5px;
            letter-spacing: 0.5px;
        }

        .header-content p {
            font-size: 15px;
            opacity: 0.9;
        }

        .logout-btn {
            background: rgba(255, 255, 255, 0.3);
            color: white;
            border: 1px solid rgba(255, 255, 255, 0.4);
            padding: 12px 20px;
            border-radius: 50px;
            cursor: pointer;
            text-decoration: none;
            font-weight: 600;
            font-size: 14px;
            position: relative;
            z-index: 2;
            display: flex;
            align-items: center;
        }

        .logout-btn i {
            margin-right: 8px;
        }

        .logout-btn:hover {
            background: rgba(255, 255, 255, 0.45);
            transform: translateY(-2px);
            box-shadow: 0 4px 10px rgba(0,0,0,0.15);
        }

        /* 欢迎区域 */
        .welcome-section {
            background: var(--card-bg);
            padding: 25px;
            border-radius: var(--border-radius);
            box-shadow: var(--shadow);
            margin-bottom: 30px;
            text-align: center;
            border-top: 3px solid var(--primary-orange);
            animation: fadeInUp 0.6s cubic-bezier(0.22, 0.61, 0.36, 1) forwards;
        }

        .welcome-section h2 {
            color: var(--dark-orange);
            margin-bottom: 15px;
            font-size: 28px;
            letter-spacing: 0.5px;
        }

        .welcome-section p {
            color: #8a4e0f;
            font-size: 16px;
            max-width: 700px;
            margin: 0 auto;
            line-height: 1.6;
        }

        /* 统计卡片 */
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(230px, 1fr));
            gap: 22px;
            margin-bottom: 30px;
        }

        .stats-card {
            background: var(--card-bg);
            padding: 25px 20px;
            border-radius: var(--border-radius);
            box-shadow: var(--shadow);
            text-align: center;
            position: relative;
            overflow: hidden;
        }

        .stats-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 6px;
            height: 100%;
            background: var(--gradient-orange);
        }

        .stats-card:nth-child(2)::before {
            background: linear-gradient(135deg, #ff9c33 0%, #ff6f00 100%);
        }

        .stats-card:nth-child(3)::before {
            background: linear-gradient(135deg, #b71c1c 0%, #d32f2f 100%);
        }

        .stats-card:nth-child(4)::before {
            background: linear-gradient(135deg, #ffca28 0%, #ff9800 100%);
        }

        .stats-icon {
            width: 65px;
            height: 65px;
            margin: 0 auto 15px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 28px;
        }

        .pending-icon {
            background: linear-gradient(45deg, #fff6f2, #ffe5d8);
            color: var(--primary-orange);
        }

        .progress-icon {
            background: linear-gradient(45deg, #fff1e5, #ffd8c2);
            color: #ff6f00;
        }

        .completed-icon {
            background: linear-gradient(45deg, #fff5f5, #ffeae6);
            color: var(--dark-red);
        }

        .rate-icon {
            background: linear-gradient(45deg, #fff9e0, #fff0be);
            color: #f57c00;
        }

        .stats-card h3 {
            color: #333;
            font-size: 30px;
            margin: 5px 0;
            font-weight: 700;
        }

        .stats-card p {
            color: #777;
            font-size: 15px;
        }

        /* 快捷操作区域 */
        .quick-actions {
            background: var(--card-bg);
            padding: 25px;
            border-radius: var(--border-radius);
            box-shadow: var(--shadow);
        }

        .quick-actions h3 {
            color: var(--dark-orange);
            margin-bottom: 25px;
            font-size: 22px;
            display: flex;
            align-items: center;
            padding-left: 8px;
        }

        .quick-actions h3 i {
            margin-right: 12px;
            width: 40px;
            height: 40px;
            background: linear-gradient(45deg, #fff3e0, #ffe0b2);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: var(--dark-orange);
        }

        .action-links {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
        }

        .action-link {
            display: flex;
            flex-direction: column;
            padding: 25px 20px;
            background: var(--pale-orange);
            color: #333;
            text-decoration: none;
            border-radius: var(--border-radius);
            border-left: 4px solid var(--primary-orange);
            position: relative;
            overflow: hidden;
        }

        .action-link:nth-child(2) {
            border-left-color: #ff9800;
        }

        .action-link:nth-child(3) {
            border-left-color: #ef5350;
        }

        .action-link:nth-child(4) {
            border-left-color: #00c853;
        }

        .action-link::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: linear-gradient(45deg, transparent, rgba(255,255,255,0.8));
            opacity: 0.6;
            z-index: 1;
        }

        .action-link-icon {
            width: 60px;
            height: 60px;
            background: white;
            border-radius: 15px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 28px;
            margin-bottom: 20px;
            z-index: 2;
            box-shadow: 0 4px 8px rgba(0,0,0,0.08);
        }

        .action-link:nth-child(1) .action-link-icon {
            background: linear-gradient(45deg, #fff3e0, #ffcc80);
            color: var(--dark-orange);
        }

        .action-link:nth-child(2) .action-link-icon {
            background: linear-gradient(45deg, #fff8e1, #ffd180);
            color: #ff6f00;
        }

        .action-link:nth-child(3) .action-link-icon {
            background: linear-gradient(45deg, #ffebee, #ff8a80);
            color: var(--dark-red);
        }

        .action-link:nth-child(4) .action-link-icon {
            background: linear-gradient(45deg, #e8f5e9, #a7ffeb);
            color: #388e3c;
        }

        .action-link-title {
            font-size: 18px;
            font-weight: 600;
            margin-bottom: 8px;
            z-index: 2;
        }

        .action-link-desc {
            font-size: 14px;
            color: #666;
            z-index: 2;
        }

        .action-link:hover {
            transform: translateY(-5px);
            box-shadow: 0 12px 20px rgba(222, 90, 0, 0.25);
            color: #2d2d2d;
        }

        /* 动画效果 */
        @keyframes fadeInUp {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .stats-card, .action-link {
            animation: fadeInUp 0.5s cubic-bezier(0.22, 0.61, 0.36, 1) forwards;
        }

        .stats-card:nth-child(1) { animation-delay: 0.1s; }
        .stats-card:nth-child(2) { animation-delay: 0.2s; }
        .stats-card:nth-child(3) { animation-delay: 0.3s; }
        .stats-card:nth-child(4) { animation-delay: 0.4s; }

        .action-link:nth-child(1) { animation-delay: 0.2s; }
        .action-link:nth-child(2) { animation-delay: 0.3s; }
        .action-link:nth-child(3) { animation-delay: 0.4s; }
        .action-link:nth-child(4) { animation-delay: 0.5s; }

        /* 响应式设计 */
        @media (max-width: 768px) {
            .header {
                flex-direction: column;
                text-align: center;
            }

            .logout-btn {
                margin-top: 15px;
            }

            .welcome-section h2 {
                font-size: 24px;
            }
        }

        @media (max-width: 480px) {
            .header-content h1 {
                font-size: 22px;
            }

            .welcome-section {
                padding: 20px;
            }

            .stats-card {
                padding: 20px 15px;
            }

            .quick-actions {
                padding: 20px;
            }
        }
    </style>
</head>
<body>
<div class="container">
    <!-- 头部区域 -->
    <div class="header">
        <div class="header-content">
            <h1>政府采购信息化项目绩效评价系统</h1>
            <p>欢迎，${sessionScope.currentUser.realName}（评价方用户）</p>
        </div>
        <a href="${pageContext.request.contextPath}/login?action=logout" class="logout-btn">
            <i class="fas fa-sign-out-alt"></i> 退出登录
        </a>
    </div>

    <!-- 欢迎区域 -->
    <div class="welcome-section">
        <h2>评价控制台</h2>
        <p>欢迎使用政府采购信息化项目绩效评价系统，您可以在这里管理和执行项目评价任务</p>
    </div>

    <!-- 统计卡片区域 -->
    <div class="stats-grid">
        <div class="stats-card">
            <div class="stats-icon pending-icon">
                <i class="fas fa-tasks"></i>
            </div>
            <h3>${pendingTasks}</h3>
            <p>待评价任务</p>
        </div>

        <div class="stats-card">
            <div class="stats-icon progress-icon">
                <i class="fas fa-spinner"></i>
            </div>
            <h3>${inProgressTasks}</h3>
            <p>进行中任务</p>
        </div>

        <div class="stats-card">
            <div class="stats-icon completed-icon">
                <i class="fas fa-check-circle"></i>
            </div>
            <h3>${completedTasks}</h3>
            <p>已完成任务</p>
        </div>

        <div class="stats-card">
            <div class="stats-icon rate-icon">
                <i class="fas fa-chart-line"></i>
            </div>
            <h3>${completionRate}%</h3>
            <p>完成率</p>
        </div>
    </div>

    <!-- 快捷操作区域 -->
    <div class="quick-actions">
        <h3><i class="fas fa-bolt"></i> 快捷操作</h3>
        <div class="action-links">
            <a href="${pageContext.request.contextPath}/evaluator/tasks" class="action-link">
                <div class="action-link-icon">
                    <i class="fas fa-clipboard-list"></i>
                </div>
                <div class="action-link-title">评价任务管理</div>
                <div class="action-link-desc">查看和操作所有评价任务</div>
            </a>

            <a href="${pageContext.request.contextPath}/evaluator/tasks?status=NOT_STARTED" class="action-link">
                <div class="action-link-icon">
                    <i class="fas fa-hourglass-start"></i>
                </div>
                <div class="action-link-title">待开始任务</div>
                <div class="action-link-desc">处理尚未开始的任务</div>
            </a>

            <a href="${pageContext.request.contextPath}/evaluator/tasks?status=IN_PROGRESS" class="action-link">
                <div class="action-link-icon">
                    <i class="fas fa-sync-alt"></i>
                </div>
                <div class="action-link-title">进行中任务</div>
                <div class="action-link-desc">继续完成正在执行的任务</div>
            </a>

            <a href="${pageContext.request.contextPath}/evaluator/my-evaluations" class="action-link">
                <div class="action-link-icon">
                    <i class="fas fa-history"></i>
                </div>
                <div class="action-link-title">我的评价记录</div>
                <div class="action-link-desc">查看历史评价记录</div>
            </a>
        </div>
    </div>
</div>

<script>
    // 添加悬停效果
    document.addEventListener('DOMContentLoaded', function() {
        const statsCards = document.querySelectorAll('.stats-card');
        statsCards.forEach(card => {
            card.addEventListener('mouseenter', function() {
                this.style.transform = 'translateY(-8px)';
                this.style.boxShadow = '0 16px 24px rgba(222, 90, 0, 0.3)';
            });

            card.addEventListener('mouseleave', function() {
                this.style.transform = 'translateY(0)';
                this.style.boxShadow = '0 8px 16px rgba(222, 90, 0, 0.25)';
            });
        });

        // 页面加载后的欢迎提示
        setTimeout(() => {
            console.log('欢迎使用政府采购绩效评价系统');
        }, 1000);
    });
</script>
</body>
</html>