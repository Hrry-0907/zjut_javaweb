<%--<%@ page contentType="text/html;charset=UTF-8" language="java" %>--%>
<%--<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>--%>
<%--<!DOCTYPE html>--%>
<%--<html lang="zh-CN">--%>
<%--<head>--%>
<%--    <meta charset="UTF-8">--%>
<%--    <meta name="viewport" content="width=device-width, initial-scale=1.0">--%>
<%--    <title>编辑部门 - 政府采购信息化项目绩效评价系统</title>--%>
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
<%--            max-width: 800px;--%>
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
<%--        .page-header {--%>
<%--            background: white;--%>
<%--            padding: 20px;--%>
<%--            border-radius: 10px;--%>
<%--            box-shadow: 0 2px 10px rgba(0,0,0,0.1);--%>
<%--            margin-bottom: 20px;--%>
<%--        }--%>
<%--        --%>
<%--        .page-header h2 {--%>
<%--            color: #333;--%>
<%--            margin: 0;--%>
<%--        }--%>
<%--        --%>
<%--        .form-card {--%>
<%--            background: white;--%>
<%--            padding: 30px;--%>
<%--            border-radius: 10px;--%>
<%--            box-shadow: 0 2px 10px rgba(0,0,0,0.1);--%>
<%--        }--%>
<%--        --%>
<%--        .form-group {--%>
<%--            margin-bottom: 20px;--%>
<%--        }--%>
<%--        --%>
<%--        .form-group label {--%>
<%--            display: block;--%>
<%--            margin-bottom: 5px;--%>
<%--            color: #333;--%>
<%--            font-weight: 500;--%>
<%--        }--%>
<%--        --%>
<%--        .form-group input,--%>
<%--        .form-group select,--%>
<%--        .form-group textarea {--%>
<%--            width: 100%;--%>
<%--            padding: 12px;--%>
<%--            border: 1px solid #ddd;--%>
<%--            border-radius: 5px;--%>
<%--            font-size: 14px;--%>
<%--            transition: border-color 0.3s;--%>
<%--        }--%>
<%--        --%>
<%--        .form-group input:focus,--%>
<%--        .form-group select:focus,--%>
<%--        .form-group textarea:focus {--%>
<%--            outline: none;--%>
<%--            border-color: #87ceeb;--%>
<%--            box-shadow: 0 0 0 2px rgba(135, 206, 235, 0.2);--%>
<%--        }--%>
<%--        --%>
<%--        .form-group textarea {--%>
<%--            resize: vertical;--%>
<%--            min-height: 80px;--%>
<%--        }--%>
<%--        --%>
<%--        .form-row {--%>
<%--            display: grid;--%>
<%--            grid-template-columns: 1fr 1fr;--%>
<%--            gap: 20px;--%>
<%--        }--%>
<%--        --%>
<%--        .btn {--%>
<%--            background: linear-gradient(135deg, #87ceeb 0%, #4682b4 100%);--%>
<%--            color: white;--%>
<%--            padding: 12px 25px;--%>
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
<%--        .btn-secondary {--%>
<%--            background: #6c757d;--%>
<%--            margin-right: 10px;--%>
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
<%--        .required {--%>
<%--            color: #ff4757;--%>
<%--        }--%>
<%--        --%>
<%--        .form-actions {--%>
<%--            margin-top: 30px;--%>
<%--            text-align: right;--%>
<%--        }--%>
<%--        --%>
<%--        .readonly-field {--%>
<%--            background-color: #f8f9fa;--%>
<%--            color: #6c757d;--%>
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
<%--            <a href="${pageContext.request.contextPath}/department/list">部门管理</a> > 编辑部门--%>
<%--        </div>--%>
<%--        --%>
<%--        <div class="page-header">--%>
<%--            <h2>编辑部门</h2>--%>
<%--        </div>--%>
<%--        --%>
<%--        <div class="form-card">--%>
<%--            <c:if test="${not empty error}">--%>
<%--                <div class="error-message">--%>
<%--                    ${error}--%>
<%--                </div>--%>
<%--            </c:if>--%>
<%--            --%>
<%--            <form action="${pageContext.request.contextPath}/department/edit" method="post">--%>
<%--                <input type="hidden" name="id" value="${department.id}">--%>
<%--                --%>
<%--                <div class="form-row">--%>
<%--                    <div class="form-group">--%>
<%--                        <label for="deptCode">部门编号</label>--%>
<%--                        <input type="text" id="deptCode" name="deptCode" value="${department.deptCode}" --%>
<%--                               class="readonly-field" readonly>--%>
<%--                    </div>--%>
<%--                    --%>
<%--                    <div class="form-group">--%>
<%--                        <label for="deptName">部门名称 <span class="required">*</span></label>--%>
<%--                        <input type="text" id="deptName" name="deptName" value="${department.deptName}" required>--%>
<%--                    </div>--%>
<%--                </div>--%>
<%--                --%>
<%--                <div class="form-group">--%>
<%--                    <label for="description">部门描述</label>--%>
<%--                    <textarea id="description" name="description" placeholder="请输入部门职能描述">${department.description}</textarea>--%>
<%--                </div>--%>
<%--                --%>
<%--                <div class="form-row">--%>
<%--                    <div class="form-group">--%>
<%--                        <label for="leaderName">负责人姓名</label>--%>
<%--                        <input type="text" id="leaderName" name="leaderName" value="${department.leaderName}">--%>
<%--                    </div>--%>
<%--                    --%>
<%--                    <div class="form-group">--%>
<%--                        <label for="leaderPhone">负责人电话</label>--%>
<%--                        <input type="text" id="leaderPhone" name="leaderPhone" value="${department.leaderPhone}">--%>
<%--                    </div>--%>
<%--                </div>--%>
<%--                --%>
<%--                <div class="form-group">--%>
<%--                    <label for="status">状态 <span class="required">*</span></label>--%>
<%--                    <select id="status" name="status" required>--%>
<%--                        <option value="1" ${department.status == 1 ? 'selected' : ''}>启用</option>--%>
<%--                        <option value="0" ${department.status == 0 ? 'selected' : ''}>禁用</option>--%>
<%--                    </select>--%>
<%--                </div>--%>
<%--                --%>
<%--                <div class="form-actions">--%>
<%--                    <a href="${pageContext.request.contextPath}/department/list" class="btn btn-secondary">取消</a>--%>
<%--                    <button type="submit" class="btn">保存</button>--%>
<%--                </div>--%>
<%--            </form>--%>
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
    <title>编辑部门 - 政府采购信息化项目绩效评价系统</title>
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
            background-image: linear-gradient(rgba(255, 249, 245, 0.8), rgba(255, 249, 245, 0.8)),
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
            max-width: 900px;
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

        /* 页面标题 */
        .page-header {
            background: var(--card-bg);
            padding: 25px 30px;
            border-radius: var(--border-radius);
            box-shadow: var(--shadow);
            margin-bottom: 25px;
            position: relative;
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

        /* 错误消息 */
        .error-message {
            background: #fff0e6;
            color: var(--dark-red);
            padding: 15px;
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
        }

        .required {
            color: var(--dark-red);
            margin-left: 5px;
        }

        .form-group input,
        .form-group select,
        .form-group textarea {
            width: 100%;
            padding: 15px;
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

        .readonly-field {
            background-color: #f5f5f5;
            color: #777;
            border-color: #e0e0e0;
        }

        .form-row {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 25px;
        }

        .form-group textarea {
            min-height: 120px;
            resize: vertical;
        }

        /* 状态选择器样式 */
        .status-selector {
            display: flex;
            gap: 20px;
        }

        .status-option {
            display: flex;
            align-items: center;
            gap: 10px;
            cursor: pointer;
            padding: 10px 15px;
            border-radius: 8px;
            background: var(--pale-orange);
            border: 2px solid transparent;
        }

        .status-option.active {
            border-color: var(--primary-orange);
            background: rgba(255, 159, 0, 0.1);
        }

        .status-radio {
            display: none;
        }

        .status-label {
            display: flex;
            align-items: center;
            gap: 8px;
            font-weight: 500;
            cursor: pointer;
        }

        .status-indicator {
            width: 18px;
            height: 18px;
            border-radius: 50%;
            border: 2px solid #aaa;
            position: relative;
        }

        .status-option.active .status-indicator {
            border-color: var(--dark-orange);
            background-color: var(--dark-orange);
        }

        .status-option.active .status-indicator::after {
            content: '';
            position: absolute;
            top: 3px;
            left: 3px;
            width: 8px;
            height: 8px;
            background: white;
            border-radius: 50%;
        }

        /* 表单操作按钮 */
        .form-actions {
            margin-top: 30px;
            display: flex;
            justify-content: flex-end;
            gap: 18px;
        }

        .btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            color: white;
            padding: 14px 35px;
            border: none;
            border-radius: 50px;
            text-decoration: none;
            font-weight: 600;
            font-size: 15px;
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

            .form-row {
                grid-template-columns: 1fr;
                gap: 15px;
            }

            .status-selector {
                flex-direction: column;
                gap: 10px;
            }
        }

        @media (max-width: 480px) {
            .header h1 {
                font-size: 20px;
            }

            .page-header {
                padding: 20px;
            }

            .page-header h2 {
                font-size: 22px;
            }

            .form-card {
                padding: 25px 20px;
            }

            .btn {
                padding: 12px 25px;
                font-size: 14px;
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
        <span class="current">编辑部门</span>
    </div>

    <!-- 页面标题 -->
    <div class="page-header">
        <h2><i class="fas fa-edit"></i> 编辑部门</h2>
    </div>

    <!-- 表单卡片 -->
    <div class="form-card">
        <c:if test="${not empty error}">
            <div class="error-message">
                <i class="fas fa-exclamation-circle"></i>
                <div>${error}</div>
            </div>
        </c:if>

        <form action="${pageContext.request.contextPath}/department/edit" method="post">
            <input type="hidden" name="id" value="${department.id}">

            <div class="form-row">
                <div class="form-group">
                    <label for="deptCode">部门编号</label>
                    <input type="text" id="deptCode" name="deptCode" value="${department.deptCode}"
                           class="readonly-field" readonly placeholder="部门编号（不可修改）">
                </div>

                <div class="form-group">
                    <label for="deptName">部门名称<span class="required">*</span></label>
                    <input type="text" id="deptName" name="deptName" value="${department.deptName}" required
                           placeholder="请输入部门全称">
                </div>
            </div>

            <div class="form-group">
                <label for="description">部门描述</label>
                <textarea id="description" name="description"
                          placeholder="请输入部门主要职能、职责范围等描述信息">${department.description}</textarea>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label for="leaderName">负责人姓名</label>
                    <input type="text" id="leaderName" name="leaderName" value="${department.leaderName}"
                           placeholder="请输入部门负责人姓名">
                </div>

                <div class="form-group">
                    <label for="leaderPhone">负责人电话</label>
                    <input type="text" id="leaderPhone" name="leaderPhone" value="${department.leaderPhone}"
                           placeholder="请输入部门负责人联系电话">
                </div>
            </div>

            <div class="form-group">
                <label>状态<span class="required">*</span></label>
                <div class="status-selector">
                    <div class="status-option ${department.status == 1 ? 'active' : ''}">
                        <label class="status-label">
                            <input type="radio" name="status" class="status-radio"
                                   value="1" ${department.status == 1 ? 'checked' : ''}>
                            <span class="status-indicator"></span>
                            启用
                        </label>
                    </div>
                    <div class="status-option ${department.status == 0 ? 'active' : ''}">
                        <label class="status-label">
                            <input type="radio" name="status" class="status-radio"
                                   value="0" ${department.status == 0 ? 'checked' : ''}>
                            <span class="status-indicator"></span>
                            禁用
                        </label>
                    </div>
                </div>
            </div>

            <div class="form-actions">
                <a href="${pageContext.request.contextPath}/department/list" class="btn btn-secondary">
                    <i class="fas fa-times"></i> 取消
                </a>
                <button type="submit" class="btn btn-primary">
                    <i class="fas fa-save"></i> 保存
                </button>
            </div>
        </form>
    </div>
</div>

<script>
    // 输入框获得焦点时添加动画效果
    document.addEventListener('DOMContentLoaded', function() {
        const inputs = document.querySelectorAll('input, textarea');
        inputs.forEach(input => {
            input.addEventListener('focus', function() {
                this.parentElement.style.transform = 'translateY(-3px)';
            });

            input.addEventListener('blur', function() {
                this.parentElement.style.transform = 'translateY(0)';
            });
        });

        // 状态选择器交互
        const statusOptions = document.querySelectorAll('.status-option');
        statusOptions.forEach(option => {
            option.addEventListener('click', function() {
                // 更新所有选项状态
                statusOptions.forEach(opt => opt.classList.remove('active'));

                // 更新当前选项状态
                this.classList.add('active');

                // 激活单选框
                const radio = this.querySelector('.status-radio');
                radio.checked = true;
            });
        });
    });
</script>
</body>
</html>