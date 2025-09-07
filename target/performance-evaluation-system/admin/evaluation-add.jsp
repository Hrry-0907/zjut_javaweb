<%--<%@ page contentType="text/html;charset=UTF-8" language="java" %>--%>
<%--<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>--%>
<%--<!DOCTYPE html>--%>
<%--<html lang="zh-CN">--%>
<%--<head>--%>
<%--    <meta charset="UTF-8">--%>
<%--    <meta name="viewport" content="width=device-width, initial-scale=1.0">--%>
<%--    <title>创建评价任务 - 政府采购信息化项目绩效评价系统</title>--%>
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
<%--        .form-card {--%>
<%--            background: white;--%>
<%--            padding: 30px;--%>
<%--            border-radius: 10px;--%>
<%--            box-shadow: 0 2px 10px rgba(0,0,0,0.1);--%>
<%--        }--%>
<%--        --%>
<%--        .form-title {--%>
<%--            color: #1e40af;--%>
<%--            font-size: 24px;--%>
<%--            font-weight: bold;--%>
<%--            margin-bottom: 20px;--%>
<%--            text-align: center;--%>
<%--        }--%>
<%--        --%>
<%--        .form-group {--%>
<%--            margin-bottom: 20px;--%>
<%--        }--%>
<%--        --%>
<%--        .form-group label {--%>
<%--            display: block;--%>
<%--            margin-bottom: 8px;--%>
<%--            font-weight: bold;--%>
<%--            color: #374151;--%>
<%--        }--%>
<%--        --%>
<%--        .required {--%>
<%--            color: #dc2626;--%>
<%--        }--%>
<%--        --%>
<%--        .form-group input,--%>
<%--        .form-group select,--%>
<%--        .form-group textarea {--%>
<%--            width: 100%;--%>
<%--            padding: 12px;--%>
<%--            border: 1px solid #d1d5db;--%>
<%--            border-radius: 6px;--%>
<%--            font-size: 14px;--%>
<%--            transition: border-color 0.3s;--%>
<%--        }--%>
<%--        --%>
<%--        .form-group input:focus,--%>
<%--        .form-group select:focus,--%>
<%--        .form-group textarea:focus {--%>
<%--            outline: none;--%>
<%--            border-color: #1e40af;--%>
<%--            box-shadow: 0 0 0 3px rgba(30, 64, 175, 0.1);--%>
<%--        }--%>
<%--        --%>
<%--        .form-group textarea {--%>
<%--            resize: vertical;--%>
<%--            min-height: 100px;--%>
<%--        }--%>
<%--        --%>
<%--        .form-row {--%>
<%--            display: grid;--%>
<%--            grid-template-columns: 1fr 1fr;--%>
<%--            gap: 20px;--%>
<%--        }--%>
<%--        --%>
<%--        .btn-group {--%>
<%--            display: flex;--%>
<%--            gap: 15px;--%>
<%--            justify-content: center;--%>
<%--            margin-top: 30px;--%>
<%--        }--%>
<%--        --%>
<%--        .btn {--%>
<%--            padding: 12px 30px;--%>
<%--            border: none;--%>
<%--            border-radius: 6px;--%>
<%--            font-size: 14px;--%>
<%--            cursor: pointer;--%>
<%--            text-decoration: none;--%>
<%--            display: inline-block;--%>
<%--            text-align: center;--%>
<%--            transition: all 0.3s;--%>
<%--        }--%>
<%--        --%>
<%--        .btn-primary {--%>
<%--            background: linear-gradient(135deg, #1e40af 0%, #1e3a8a 100%);--%>
<%--            color: white;--%>
<%--        }--%>
<%--        --%>
<%--        .btn-primary:hover {--%>
<%--            transform: translateY(-2px);--%>
<%--            box-shadow: 0 4px 12px rgba(30, 64, 175, 0.3);--%>
<%--        }--%>
<%--        --%>
<%--        .btn-secondary {--%>
<%--            background: #6b7280;--%>
<%--            color: white;--%>
<%--        }--%>
<%--        --%>
<%--        .btn-secondary:hover {--%>
<%--            background: #4b5563;--%>
<%--        }--%>
<%--        --%>
<%--        .error-message {--%>
<%--            background: #fee2e2;--%>
<%--            color: #991b1b;--%>
<%--            padding: 12px;--%>
<%--            border-radius: 6px;--%>
<%--            margin-bottom: 20px;--%>
<%--            border: 1px solid #fca5a5;--%>
<%--        }--%>
<%--        --%>
<%--        .help-text {--%>
<%--            font-size: 12px;--%>
<%--            color: #6b7280;--%>
<%--            margin-top: 5px;--%>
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
<%--            <a href="${pageContext.request.contextPath}/dashboard">首页</a> > --%>
<%--            <a href="${pageContext.request.contextPath}/evaluation/list">评价管理</a> > --%>
<%--            创建评价任务--%>
<%--        </div>--%>
<%--        --%>
<%--        <div class="form-card">--%>
<%--            <h2 class="form-title">创建评价任务</h2>--%>
<%--            --%>
<%--            <c:if test="${not empty error}">--%>
<%--                <div class="error-message">${error}</div>--%>
<%--            </c:if>--%>
<%--            --%>
<%--            <form method="post" action="${pageContext.request.contextPath}/evaluation/add">--%>
<%--                <div class="form-group">--%>
<%--                    <label for="taskName">任务名称 <span class="required">*</span></label>--%>
<%--                    <input type="text" id="taskName" name="taskName" value="${param.taskName}" required>--%>
<%--                    <div class="help-text">请输入评价任务的名称，建议包含项目名称和评价类型</div>--%>
<%--                </div>--%>
<%--                --%>
<%--                <div class="form-group">--%>
<%--                    <label for="projectId">关联项目 <span class="required">*</span></label>--%>
<%--                    <select id="projectId" name="projectId" required>--%>
<%--                        <option value="">请选择项目</option>--%>
<%--                        <c:forEach var="project" items="${projects}">--%>
<%--                            <option value="${project.id}" ${param.projectId == project.id ? 'selected' : ''}>--%>
<%--                                ${project.projectName} (${project.projectCode})--%>
<%--                            </option>--%>
<%--                        </c:forEach>--%>
<%--                    </select>--%>
<%--                    <div class="help-text">选择要进行绩效评价的项目</div>--%>
<%--                </div>--%>
<%--                --%>
<%--                <div class="form-row">--%>
<%--                    <div class="form-group">--%>
<%--                        <label for="startTime">开始时间 <span class="required">*</span></label>--%>
<%--                        <input type="datetime-local" id="startTime" name="startTime" value="${param.startTime}" required>--%>
<%--                        <div class="help-text">评价任务的开始时间</div>--%>
<%--                    </div>--%>
<%--                    --%>
<%--                    <div class="form-group">--%>
<%--                        <label for="endTime">结束时间 <span class="required">*</span></label>--%>
<%--                        <input type="datetime-local" id="endTime" name="endTime" value="${param.endTime}" required>--%>
<%--                        <div class="help-text">评价任务的结束时间</div>--%>
<%--                    </div>--%>
<%--                </div>--%>
<%--                --%>
<%--                <div class="form-group">--%>
<%--                    <label for="status">任务状态</label>--%>
<%--                    <select id="status" name="status">--%>
<%--                        <option value="NOT_STARTED" ${param.status == 'NOT_STARTED' ? 'selected' : ''}>未开始</option>--%>
<%--                        <option value="IN_PROGRESS" ${param.status == 'IN_PROGRESS' ? 'selected' : ''}>进行中</option>--%>
<%--                        <option value="COMPLETED" ${param.status == 'COMPLETED' ? 'selected' : ''}>已完成</option>--%>
<%--                    </select>--%>
<%--                    <div class="help-text">设置任务的初始状态</div>--%>
<%--                </div>--%>
<%--                --%>
<%--                <div class="form-group">--%>
<%--                    <label for="description">任务描述</label>--%>
<%--                    <textarea id="description" name="description" placeholder="请输入任务描述...">${param.description}</textarea>--%>
<%--                    <div class="help-text">详细描述评价任务的目标、要求和注意事项</div>--%>
<%--                </div>--%>
<%--                --%>
<%--                <div class="btn-group">--%>
<%--                    <button type="submit" class="btn btn-primary">创建任务</button>--%>
<%--                    <a href="${pageContext.request.contextPath}/evaluation/list" class="btn btn-secondary">取消</a>--%>
<%--                </div>--%>
<%--            </form>--%>
<%--        </div>--%>
<%--    </div>--%>
<%--    --%>
<%--    <script>--%>
<%--        // 设置默认时间--%>
<%--        document.addEventListener('DOMContentLoaded', function() {--%>
<%--            const startTimeInput = document.getElementById('startTime');--%>
<%--            const endTimeInput = document.getElementById('endTime');--%>
<%--            --%>
<%--            if (!startTimeInput.value) {--%>
<%--                const now = new Date();--%>
<%--                now.setMinutes(now.getMinutes() - now.getTimezoneOffset());--%>
<%--                startTimeInput.value = now.toISOString().slice(0, 16);--%>
<%--            }--%>
<%--            --%>
<%--            if (!endTimeInput.value) {--%>
<%--                const endTime = new Date();--%>
<%--                endTime.setDate(endTime.getDate() + 30); // 默认30天后结束--%>
<%--                endTime.setMinutes(endTime.getMinutes() - endTime.getTimezoneOffset());--%>
<%--                endTimeInput.value = endTime.toISOString().slice(0, 16);--%>
<%--            }--%>
<%--        });--%>
<%--        --%>
<%--        // 验证结束时间不能早于开始时间--%>
<%--        function validateTime() {--%>
<%--            const startTime = document.getElementById('startTime').value;--%>
<%--            const endTime = document.getElementById('endTime').value;--%>
<%--            --%>
<%--            if (startTime && endTime && new Date(endTime) <= new Date(startTime)) {--%>
<%--                alert('结束时间不能早于或等于开始时间');--%>
<%--                return false;--%>
<%--            }--%>
<%--            return true;--%>
<%--        }--%>
<%--        --%>
<%--        document.querySelector('form').addEventListener('submit', function(e) {--%>
<%--            if (!validateTime()) {--%>
<%--                e.preventDefault();--%>
<%--            }--%>
<%--        });--%>
<%--    </script>--%>
<%--</body>--%>
<%--</html>--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>创建评价任务 - 政府采购信息化项目绩效评价系统</title>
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
            max-width: 850px;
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

        /* 表单卡片 */
        .form-card {
            background: var(--card-bg);
            padding: 40px;
            border-radius: var(--border-radius);
            box-shadow: var(--shadow);
            position: relative;
            animation: fadeInUp 0.6s cubic-bezier(0.22, 0.61, 0.36, 1) forwards;
        }

        .form-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 5px;
            background: linear-gradient(90deg, var(--primary-orange), var(--primary-red));
            border-radius: var(--border-radius) var(--border-radius) 0 0;
        }

        /* 表单标题 */
        .form-title {
            color: var(--dark-orange);
            font-size: 26px;
            text-align: center;
            margin-bottom: 30px;
            display: flex;
            justify-content: center;
            align-items: center;
            gap: 15px;
        }

        .form-title i {
            width: 50px;
            height: 50px;
            background: rgba(255, 159, 0, 0.15);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: var(--dark-orange);
            font-size: 20px;
        }

        /* 错误消息 */
        .error-message {
            background: #fff0e6;
            color: var(--dark-red);
            padding: 15px 20px;
            border-radius: 8px;
            margin-bottom: 30px;
            border: 1px solid #ffcbb3;
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .error-message i {
            font-size: 22px;
        }

        /* 表单元素 */
        .form-group {
            margin-bottom: 28px;
        }

        .form-group label {
            display: block;
            margin-bottom: 10px;
            color: #734116;
            font-weight: 600;
            font-size: 15px;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .required {
            color: var(--dark-red);
            font-size: 18px;
        }

        .form-group input,
        .form-group select,
        .form-group textarea {
            width: 100%;
            padding: 16px 20px;
            border: 1px solid #ffd8c2;
            border-radius: 8px;
            font-size: 15px;
            background: var(--pale-orange);
            color: #5c3d10;
        }

        .form-group input:focus,
        .form-group select:focus,
        .form-group textarea:focus {
            outline: none;
            border-color: var(--light-orange);
            box-shadow: 0 0 0 3px rgba(255, 159, 0, 0.25);
        }

        .form-group textarea {
            min-height: 120px;
            resize: vertical;
        }

        .form-row {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 25px;
        }

        /* 帮助文本 */
        .help-text {
            font-size: 13px;
            color: #c86a0a;
            margin-top: 10px;
            padding-left: 8px;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        /* 按钮组 */
        .btn-group {
            display: flex;
            justify-content: center;
            gap: 30px;
            margin-top: 40px;
        }

        .btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            color: white;
            padding: 14px 40px;
            border: none;
            border-radius: 50px;
            text-decoration: none;
            font-weight: 600;
            font-size: 16px;
            cursor: pointer;
            transition: all 0.3s ease;
            box-shadow: 0 5px 15px rgba(222, 90, 0, 0.3);
        }

        .btn:hover {
            transform: translateY(-4px);
            box-shadow: 0 9px 20px rgba(222, 90, 0, 0.4);
        }

        .btn-primary {
            background: var(--gradient-orange);
        }

        .btn-secondary {
            background: #777;
        }

        .btn-primary:hover {
            background: var(--gradient-light);
        }

        .btn-secondary:hover {
            background: #5a6268;
        }

        /* 动画效果 */
        @keyframes fadeInUp {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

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

            .form-card {
                padding: 30px;
            }

            .form-title {
                font-size: 22px;
            }

            .form-title i {
                width: 40px;
                height: 40px;
                font-size: 18px;
            }

            .btn {
                padding: 12px 30px;
            }
        }

        @media (max-width: 480px) {
            .header h1 {
                font-size: 20px;
            }

            .form-card {
                padding: 25px 20px;
            }

            .form-row {
                grid-template-columns: 1fr;
                gap: 15px;
            }

            .btn-group {
                flex-direction: column;
                gap: 15px;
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
        <a href="${pageContext.request.contextPath}/dashboard">首页</a>
        <a href="${pageContext.request.contextPath}/evaluation/list">评价管理</a>
        <span class="current">创建评价任务</span>
    </div>

    <!-- 表单卡片 -->
    <div class="form-card">
        <h2 class="form-title">
            <i class="fas fa-tasks"></i>
            创建评价任务
        </h2>

        <c:if test="${not empty error}">
            <div class="error-message">
                <i class="fas fa-exclamation-circle"></i>
                <div>${error}</div>
            </div>
        </c:if>

        <form method="post" action="${pageContext.request.contextPath}/evaluation/add">
            <div class="form-group">
                <label for="taskName">
                    <i class="fas fa-file-signature"></i>
                    任务名称 <span class="required">*</span>
                </label>
                <input type="text" id="taskName" name="taskName" value="${param.taskName}"
                       placeholder="请输入评价任务名称" required>
                <div class="help-text">
                    <i class="fas fa-info-circle"></i>
                    请输入评价任务的名称，建议包含项目名称和评价类型
                </div>
            </div>

            <div class="form-group">
                <label for="projectId">
                    <i class="fas fa-project-diagram"></i>
                    关联项目 <span class="required">*</span>
                </label>
                <select id="projectId" name="projectId" required>
                    <option value="">请选择项目</option>
                    <c:forEach var="project" items="${projects}">
                        <option value="${project.id}" ${param.projectId == project.id ? 'selected' : ''}>
                                ${project.projectName} (${project.projectCode})
                        </option>
                    </c:forEach>
                </select>
                <div class="help-text">
                    <i class="fas fa-info-circle"></i>
                    选择要进行绩效评价的项目
                </div>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label for="startTime">
                        <i class="fas fa-play-circle"></i>
                        开始时间 <span class="required">*</span>
                    </label>
                    <input type="datetime-local" id="startTime" name="startTime" value="${param.startTime}" required>
                    <div class="help-text">
                        <i class="fas fa-info-circle"></i>
                        评价任务的开始时间
                    </div>
                </div>

                <div class="form-group">
                    <label for="endTime">
                        <i class="fas fa-stop-circle"></i>
                        结束时间 <span class="required">*</span>
                    </label>
                    <input type="datetime-local" id="endTime" name="endTime" value="${param.endTime}" required>
                    <div class="help-text">
                        <i class="fas fa-info-circle"></i>
                        评价任务的结束时间
                    </div>
                </div>
            </div>

            <div class="form-group">
                <label for="status">
                    <i class="fas fa-chart-line"></i>
                    任务状态
                </label>
                <select id="status" name="status">
                    <option value="NOT_STARTED" ${param.status == 'NOT_STARTED' ? 'selected' : ''}>未开始</option>
                    <option value="IN_PROGRESS" ${param.status == 'IN_PROGRESS' ? 'selected' : ''}>进行中</option>
                    <option value="COMPLETED" ${param.status == 'COMPLETED' ? 'selected' : ''}>已完成</option>
                </select>
                <div class="help-text">
                    <i class="fas fa-info-circle"></i>
                    设置任务的初始状态
                </div>
            </div>

            <div class="form-group">
                <label for="description">
                    <i class="fas fa-file-alt"></i>
                    任务描述
                </label>
                <textarea id="description" name="description"
                          placeholder="请输入任务目标、要求和注意事项...">${param.description}</textarea>
                <div class="help-text">
                    <i class="fas fa-info-circle"></i>
                    详细描述评价任务的目标、要求和注意事项
                </div>
            </div>

            <div class="btn-group">
                <a href="${pageContext.request.contextPath}/evaluation/list" class="btn btn-secondary">
                    <i class="fas fa-arrow-left"></i> 取消
                </a>
                <button type="submit" class="btn btn-primary">
                    <i class="fas fa-plus-circle"></i> 创建任务
                </button>
            </div>
        </form>
    </div>
</div>

<script>
    // 设置默认时间
    document.addEventListener('DOMContentLoaded', function() {
        const startTimeInput = document.getElementById('startTime');
        const endTimeInput = document.getElementById('endTime');

        if (!startTimeInput.value) {
            const now = new Date();
            now.setMinutes(now.getMinutes() - now.getTimezoneOffset());
            startTimeInput.value = now.toISOString().slice(0, 16);
        }

        if (!endTimeInput.value) {
            const endTime = new Date();
            endTime.setDate(endTime.getDate() + 30); // 默认30天后结束
            endTime.setMinutes(endTime.getMinutes() - endTime.getTimezoneOffset());
            endTimeInput.value = endTime.toISOString().slice(0, 16);
        }
    });

    // 验证结束时间不能早于开始时间
    function validateTime() {
        const startTime = document.getElementById('startTime').value;
        const endTime = document.getElementById('endTime').value;

        if (startTime && endTime && new Date(endTime) <= new Date(startTime)) {
            alert('结束时间不能早于或等于开始时间');
            return false;
        }
        return true;
    }

    document.querySelector('form').addEventListener('submit', function(e) {
        if (!validateTime()) {
            e.preventDefault();
        }
    });

    // 添加表单输入动画效果
    document.addEventListener('DOMContentLoaded', function() {
        const inputs = document.querySelectorAll('input, select, textarea');
        inputs.forEach(input => {
            input.addEventListener('focus', function() {
                this.parentElement.style.transform = 'translateY(-3px)';
            });

            input.addEventListener('blur', function() {
                this.parentElement.style.transform = 'translateY(0)';
            });
        });
    });
</script>
</body>
</html>