<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>编辑用户 - 政府采购信息化项目绩效评价系统</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Microsoft YaHei', Arial, sans-serif;
            background-color: #f0f8ff;
        }

        .header {
            background: linear-gradient(135deg, #87ceeb 0%, #4682b4 100%);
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
            max-width: 800px;
            margin: 20px auto;
            padding: 0 20px;
        }

        .breadcrumb {
            margin-bottom: 20px;
        }

        .breadcrumb a {
            color: #4682b4;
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
        }

        .page-header h2 {
            color: #333;
            margin: 0;
        }

        .form-card {
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-group label {
            display: block;
            margin-bottom: 5px;
            color: #333;
            font-weight: 500;
        }

        .form-group input,
        .form-group select,
        .form-group textarea {
            width: 100%;
            padding: 12px;
            border: 1px solid #ddd;
            border-radius: 5px;
            font-size: 14px;
            transition: border-color 0.3s;
        }

        .form-group input:focus,
        .form-group select:focus,
        .form-group textarea:focus {
            outline: none;
            border-color: #87ceeb;
            box-shadow: 0 0 0 2px rgba(135, 206, 235, 0.2);
        }

        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
        }

        .btn {
            background: linear-gradient(135deg, #87ceeb 0%, #4682b4 100%);
            color: white;
            padding: 12px 25px;
            border: none;
            border-radius: 5px;
            text-decoration: none;
            display: inline-block;
            transition: transform 0.2s;
            cursor: pointer;
            font-size: 14px;
        }

        .btn:hover {
            transform: translateY(-2px);
        }

        .btn-secondary {
            background: #6c757d;
            margin-right: 10px;
        }

        .error-message {
            background: #fee;
            color: #c33;
            padding: 10px;
            border-radius: 5px;
            margin-bottom: 20px;
            border: 1px solid #fcc;
        }

        .required {
            color: #ff4757;
        }

        .form-actions {
            margin-top: 30px;
            text-align: right;
        }

        .readonly-field {
            background-color: #f8f9fa;
            color: #6c757d;
        }
    </style>
</head>
<body>
    <div class="header">
        <h1>政府采购信息化项目绩效评价系统</h1>
        <div class="user-info">
            <span>欢迎，${sessionScope.currentUser.realName}（系统管理员）</span>
            <a href="${pageContext.request.contextPath}/login?action=logout" class="logout-btn">退出登录</a>
        </div>
    </div>

    <div class="container">
        <div class="breadcrumb">
            <a href="${pageContext.request.contextPath}/admin/dashboard.jsp">首页</a> >
            <a href="${pageContext.request.contextPath}/user/list">用户管理</a> > 编辑用户
        </div>

        <div class="page-header">
            <h2>编辑用户</h2>
        </div>

        <div class="form-card">
            <c:if test="${not empty error}">
                <div class="error-message">
                    ${error}
                </div>
            </c:if>

            <form action="${pageContext.request.contextPath}/user/edit" method="post">
                <input type="hidden" name="id" value="${user.id}">

                <div class="form-row">
                    <div class="form-group">
                        <label for="username">用户名</label>
                        <input type="text" id="username" name="username" value="${user.username}"
                               class="readonly-field" readonly>
                    </div>

                    <div class="form-group">
                        <label for="realName">真实姓名 <span class="required">*</span></label>
                        <input type="text" id="realName" name="realName" value="${user.realName}" required>
                    </div>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label for="role">角色 <span class="required">*</span></label>
                        <select id="role" name="role" required>
                            <option value="">请选择角色</option>
                            <option value="ADMIN" ${user.role == 'ADMIN' ? 'selected' : ''}>系统管理员</option>
                            <option value="MANAGER" ${user.role == 'MANAGER' ? 'selected' : ''}>管理方用户</option>
                            <option value="EVALUATOR" ${user.role == 'EVALUATOR' ? 'selected' : ''}>评价方用户</option>
                        </select>
                    </div>

                    <div class="form-group">
                        <label for="status">状态 <span class="required">*</span></label>
                        <select id="status" name="status" required>
                            <option value="1" ${user.status == 1 ? 'selected' : ''}>启用</option>
                            <option value="0" ${user.status == 0 ? 'selected' : ''}>禁用</option>
                        </select>
                    </div>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label for="email">邮箱</label>
                        <input type="email" id="email" name="email" value="${user.email}">
                    </div>

                    <div class="form-group">
                        <label for="phone">电话</label>
                        <input type="text" id="phone" name="phone" value="${user.phone}">
                    </div>
                </div>

                <div class="form-group">
                    <label for="departmentId">所属部门</label>
                    <select id="departmentId" name="departmentId">
                        <option value="">请选择部门</option>
                        <c:forEach var="dept" items="${departments}">
                            <option value="${dept.id}" ${user.departmentId == dept.id ? 'selected' : ''}>
                                ${dept.deptName}
                            </option>
                        </c:forEach>
                    </select>
                </div>

                <div class="form-actions">
                    <a href="${pageContext.request.contextPath}/user/list" class="btn btn-secondary">取消</a>
                    <button type="submit" class="btn">保存</button>
                </div>
            </form>
        </div>
    </div>
</body>
</html>


<%--<%@ page contentType="text/html;charset=UTF-8" language="java" %>--%>
<%--<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>--%>
<%--<!DOCTYPE html>--%>
<%--<html lang="zh-CN">--%>
<%--<head>--%>
<%--    <meta charset="UTF-8">--%>
<%--    <meta name="viewport" content="width=device-width, initial-scale=1.0">--%>
<%--    <title>编辑用户 - 政府采购信息化项目绩效评价系统</title>--%>
<%--    <style>--%>
<%--        * {--%>
<%--            margin: 0;--%>
<%--            padding: 0;--%>
<%--            box-sizing: border-box;--%>
<%--        }--%>

<%--        body {--%>
<%--            font-family: 'Microsoft YaHei', Arial, sans-serif;--%>
<%--            background-color: #fff9f5;--%>
<%--        }--%>

<%--        .header {--%>
<%--            background: linear-gradient(135deg, #e67e22 0%, #d35400 100%);--%>
<%--            color: white;--%>
<%--            padding: 15px 20px;--%>
<%--            display: flex;--%>
<%--            justify-content: space-between;--%>
<%--            align-items: center;--%>
<%--            box-shadow: 0 2px 4px rgba(0,0,0,0.1);--%>
<%--        }--%>

<%--        .header h1 {--%>
<%--            font-size: 20px;--%>
<%--        }--%>

<%--        .user-info {--%>
<%--            display: flex;--%>
<%--            align-items: center;--%>
<%--            gap: 15px;--%>
<%--        }--%>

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

<%--        .logout-btn:hover {--%>
<%--            background: rgba极(255,255,255,0.3);--%>
<%--        }--%>

<%--        .container {--%>
<%--            max-width: 800px;--%>
<%--            margin: 20px auto;--%>
<%--            padding: 0 20px;--%>
<%--        }--%>

<%--        .breadcrumb {--%>
<%--            margin-bottom: 20px;--%>
<%--            color: #7f8c8d;--%>
<%--        }--%>

<%--        .breadcrumb a {--%>
<%--            color: #e67e22;--%>
<%--            text-decoration: none;--%>
<%--        }--%>

<%--        .breadcrumb a:hover {--%>
<%--            text-decoration: underline;--%>
<%--            color: #d35400;--%>
<%--        }--%>

<%--        .page-header {--%>
<%--            background: white;--%>
<%--            padding: 20px;--%>
<%--            border-radius: 10px;--%>
<%--            box-shadow: 0 5px 20px rgba(230, 126, 34, 0.15);--%>
<%--            margin-bottom: 20px;--%>
<%--        }--%>

<%--        .page-header h2 {--%>
<%--            color: #d35400;--%>
<%--            margin: 0;--%>
<%--            font-size: 24px;--%>
<%--            font-weight: bold;--%>
<%--            position: relative;--%>
<%--            padding-bottom: 10px;--%>
<%--        }--%>

<%--        .page-header h2::after {--%>
<%--            content: '';--%>
<%--            position: absolute;--%>
<%--            bottom: 0;--%>
<%--            left: 0;--%>
<%--            width: 60px;--%>
<%--            height: 4px;--%>
<%--            background: linear-gradient(135deg, #e67e22 0%, #d35400 100%);--%>
<%--            border-radius: 2px;--%>
<%--        }--%>

<%--        .form-card {--%>
<%--            background: white;--%>
<%--            padding: 30px;--%>
<%--            border-radius: 10px;--%>
<%--            box-shadow: 0 5px 20px rgba(230, 126, 34, 0.15);--%>
<%--        }--%>

<%--        .form-group {--%>
<%--            margin-bottom: 25px;--%>
<%--            position: relative;--%>
<%--        }--%>

<%--        .form-group label {--%>
<%--            display: block;--%>
<%--            margin-bottom: 10px;--%>
<%--            color: #2c3e50;--%>
<%--            font-weight: 600;--%>
<%--            display: flex;--%>
<%--            align-items: center;--%>
<%--            gap: 8px;--%>
<%--        }--%>

<%--        .form-group label i {--%>
<%--            color: #e67e22;--%>
<%--            font-size: 16px;--%>
<%--            min-width: 20px;--%>
<%--            text-align: center;--%>
<%--        }--%>

<%--        .form-group input,--%>
<%--        .form-group select,--%>
<%--        .form-group textarea {--%>
<%--            width: 100%;--%>
<%--            padding: 14px 15px 14px 45px;--%>
<%--            border: 1px solid #e0e0e0;--%>
<%--            border-radius: 8px;--%>
<%--            font-size: 15px;--%>
<%--            transition: all 0.3s;--%>
<%--        }--%>

<%--        .form-group input:focus,--%>
<%--        .form-group select:focus,--%>
<%--        .form-group textarea:focus {--%>
<%--            outline: none;--%>
<%--            border-color: #e67e22;--%>
<%--            box-shadow: 0 0 0 3px rgba(230, 126, 34, 0.15);--%>
<%--        }--%>

<%--        .input-icon {--%>
<%--            position: absolute;--%>
<%--            left: 15px;--%>
<%--            top: 43px;--%>
<%--            color: #e67e22;--%>
<%--            font-size: 18px;--%>
<%--        }--%>

<%--        .form-row {--%>
<%--            display: grid;--%>
<%--            grid-template-columns: 1fr 1fr;--%>
<%--            gap: 20px;--%>
<%--        }--%>

<%--        .btn {--%>
<%--            background: linear-gradient(135deg, #e67e22 0%, #d35400 100%);--%>
<%--            color: white;--%>
<%--            padding: 14px 32px;--%>
<%--            border: none;--%>
<%--            border-radius: 5px;--%>
<%--            text-decoration: none;--%>
<%--            display: inline-flex;--%>
<%--            align-items: center;--%>
<%--            justify-content: center;--%>
<%--            gap: 8px;--%>
<%--            transition: transform 0.2s, box-shadow 0.2s;--%>
<%--            cursor: pointer;--%>
<%--            font-size: 15px;--%>
<%--            font-weight: 500;--%>
<%--            box-shadow: 0 3px 8px rgba(230, 126, 34, 0.3);--%>
<%--        }--%>

<%--        .btn:hover {--%>
<%--            transform: translateY(-3px);--%>
<%--            box-shadow: 0 5px 15px rgba(230, 126, 34, 0.4);--%>
<%--        }--%>

<%--        .btn-secondary {--%>
<%--            background: linear-gradient(135deg, #95a5a6 0%, #7f8c8d 100%);--%>
<%--            box-shadow: 0 3px 8px rgba(149, 165, 166, 0.3);--%>
<%--        }--%>

<%--        .error-message {--%>
<%--            background: #fff0e6;--%>
<%--            color: #e74c3c;--%>
<%--            padding: 15px;--%>
<%--            border-radius: 8px;--%>
<%--            margin-bottom: 25px;--%>
<%--            border-left: 4px solid #e74c3c;--%>
<%--            display: flex;--%>
<%--            align-items: center;--%>
<%--            gap: 15px;--%>
<%--        }--%>

<%--        .required {--%>
<%--            color: #e74c3c;--%>
<%--            margin-left: 5px;--%>
<%--        }--%>

<%--        .form-actions {--%>
<%--            margin-top: 30px;--%>
<%--            text-align: right;--%>
<%--        }--%>

<%--        .readonly-field {--%>
<%--            background-color: #fffaf0;--%>
<%--            color: #7f8c8d;--%>
<%--            cursor: not-allowed;--%>
<%--        }--%>
<%--    </style>--%>
<%--</head>--%>
<%--<body>--%>
<%--<div class="header">--%>
<%--    <h1>政府采购信息化项目绩效评价系统</h1>--%>
<%--    <div class="user-info">--%>
<%--        <span>欢迎，${sessionScope.currentUser.realName}（系统管理员）</span>--%>
<%--        <a href="${pageContext.request.contextPath}/login?action=logout" class="logout-btn">退出登录</a>--%>
<%--    </div>--%>
<%--</div>--%>

<%--<div class="container">--%>
<%--    <div class="breadcrumb">--%>
<%--        <a href="${pageContext.request.contextPath}/admin/dashboard.jsp">首页</a> >--%>
<%--        <a href="${pageContext.request.contextPath}/user/list">用户管理</a> > 编辑用户--%>
<%--    </div>--%>

<%--    <div class="page-header">--%>
<%--        <h2>编辑用户</h2>--%>
<%--    </div>--%>

<%--    <div class="form-card">--%>
<%--        <c:if test="${not empty error}">--%>
<%--            <div class="error-message">--%>
<%--                <i class="fas fa-exclamation-triangle"></i> ${error}--%>
<%--            </div>--%>
<%--        </c:if>--%>

<%--        <form action="${pageContext.request.contextPath}/user/edit" method="post">--%>
<%--            <input type="hidden" name="id" value="${user.id}">--%>

<%--            <div class="form-row">--%>
<%--                <div class="form-group">--%>
<%--                    <label for="username">--%>
<%--                        <i class="fas fa-user"></i> 用户名--%>
<%--                    </label>--%>
<%--                    <div class="input-icon">--%>
<%--                        <i class="fas fa-user"></i>--%>
<%--                    </div>--%>
<%--                    <input type="text" id="username" name="username" value="${user.username}"--%>
<%--                           class="readonly-field" readonly>--%>
<%--                </div>--%>

<%--                <div class="form-group">--%>
<%--                    <label for="realName">--%>
<%--                        <i class="fas fa-id-card"></i> 真实姓名 <span class="required">*</span>--%>
<%--                    </label>--%>
<%--                    <div class="input-icon">--%>
<%--                        <i class="fas fa-id-card"></i>--%>
<%--                    </div>--%>
<%--                    <input type="text" id="realName" name="realName" value="${user.realName}" required>--%>
<%--                </div>--%>
<%--            </div>--%>

<%--            <div class="form-row">--%>
<%--                <div class="form-group">--%>
<%--                    <label for="role">--%>
<%--                        <i class="fas fa-user-tag"></i> 角色 <span class="required">*</span>--%>
<%--                    </label>--%>
<%--                    <div class="input-icon">--%>
<%--                        <i class="fas fa-user-tag"></i>--%>
<%--                    </div>--%>
<%--                    <select id="role" name="role" required>--%>
<%--                        <option value="">请选择角色</option>--%>
<%--                        <option value="ADMIN" ${user.role == 'ADMIN' ? 'selected' : ''}>系统管理员</option>--%>
<%--                        <option value="MANAGER" ${user.role == 'MANAGER' ? 'selected' : ''}>管理方用户</option>--%>
<%--                        <option value="EVALUATOR" ${user.role == 'EVALUATOR' ? 'selected' : ''}>评价方用户</option>--%>
<%--                    </select>--%>
<%--                </div>--%>

<%--                <div class="form-group">--%>
<%--                    <label for="status">--%>
<%--                        <i class="fas fa-toggle-on"></i> 状态 <span class="required">*</span>--%>
<%--                    </label>--%>
<%--                    <div class="input-icon">--%>
<%--                        <i class="fas fa-toggle-on"></i>--%>
<%--                    </div>--%>
<%--                    <select id="status" name="status" required>--%>
<%--                        <option value="1" ${user.status == 1 ? 'selected' : ''}>启用</option>--%>
<%--                        <option value="0" ${user.status == 0 ? 'selected' : ''}>禁用</option>--%>
<%--                    </select>--%>
<%--                </div>--%>
<%--            </div>--%>

<%--            <div class极.form-row">--%>
<%--            <div class="form-group">--%>
<%--                <label for="email">--%>
<%--                    <i class="fas fa-envelope"></i> 邮箱--%>
<%--                </label>--%>
<%--                <div class="input-icon">--%>
<%--                    <i class="fas fa-envelope"></i>--%>
<%--                </div>--%>
<%--                <input type="email" id="email" name="email" value="${user.email}">--%>
<%--            </div>--%>

<%--            <div class="form-group">--%>
<%--                <label for="phone">--%>
<%--                    <i class="fas fa-phone"></i> 电话--%>
<%--                </label>--%>
<%--                <div class="input-icon">--%>
<%--                    <i class="fas fa-phone"></i>--%>
<%--                </div>--%>
<%--                <input type="text" id="phone" name="phone" value="${user.phone}">--%>
<%--            </div>--%>
<%--    </div>--%>

<%--    <div class="form-group">--%>
<%--        <label for="departmentId">--%>
<%--            <i class="fas fa-building"></i> 所属部门--%>
<%--        </label>--%>
<%--        <div class="input-icon">--%>
<%--            <i class="fas fa-building"></i>--%>
<%--        </div>--%>
<%--        <select id="departmentId" name="departmentId">--%>
<%--            <option value="">请选择部门</option>--%>
<%--            <c:forEach var="dept" items="${departments}">--%>
<%--                <option value="${dept.id}" ${user.departmentId == dept.id ? 'selected' : ''}>--%>
<%--                        ${dept.deptName}--%>
<%--                </option>--%>
<%--            </c:forEach>--%>
<%--        </select>--%>
<%--    </div>--%>

<%--    <div class="form-actions">--%>
<%--        <a href="${pageContext.request.contextPath}/user/list" class="btn btn-secondary">--%>
<%--            <i class="fas fa-times"></i> 取消--%>
<%--        </a>--%>
<%--        <button type="submit" class="btn">--%>
<%--            <i class="fas fa-save"></i> 保存修改--%>
<%--        </button>--%>
<%--    </div>--%>
<%--    </form>--%>
<%--</div>--%>
<%--</div>--%>

<%--<!-- Font Awesome 图标库 -->--%>
<%--<script src="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/js/all.min.js"></script>--%>
<%--</body>--%>
<%--</html>--%>