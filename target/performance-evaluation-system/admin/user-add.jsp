<%--&lt;%&ndash;<%@ page contentType="text/html;charset=UTF-8" language="java" %>&ndash;%&gt;--%>
<%--&lt;%&ndash;<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>&ndash;%&gt;--%>
<%--&lt;%&ndash;<!DOCTYPE html>&ndash;%&gt;--%>
<%--&lt;%&ndash;<html lang="zh-CN">&ndash;%&gt;--%>
<%--&lt;%&ndash;<head>&ndash;%&gt;--%>
<%--&lt;%&ndash;    <meta charset="UTF-8">&ndash;%&gt;--%>
<%--&lt;%&ndash;    <meta name="viewport" content="width=device-width, initial-scale=1.0">&ndash;%&gt;--%>
<%--&lt;%&ndash;    <title>添加用户 - 政府采购信息化项目绩效评价系统</title>&ndash;%&gt;--%>
<%--&lt;%&ndash;    <style>&ndash;%&gt;--%>
<%--&lt;%&ndash;        * {&ndash;%&gt;--%>
<%--&lt;%&ndash;            margin: 0;&ndash;%&gt;--%>
<%--&lt;%&ndash;            padding: 0;&ndash;%&gt;--%>
<%--&lt;%&ndash;            box-sizing: border-box;&ndash;%&gt;--%>
<%--&lt;%&ndash;        }&ndash;%&gt;--%>
<%--&lt;%&ndash;        &ndash;%&gt;--%>
<%--&lt;%&ndash;        body {&ndash;%&gt;--%>
<%--&lt;%&ndash;            font-family: 'Microsoft YaHei', Arial, sans-serif;&ndash;%&gt;--%>
<%--&lt;%&ndash;            background-color: #f0f8ff;&ndash;%&gt;--%>
<%--&lt;%&ndash;        }&ndash;%&gt;--%>
<%--&lt;%&ndash;        &ndash;%&gt;--%>
<%--&lt;%&ndash;        .header {&ndash;%&gt;--%>
<%--&lt;%&ndash;            background: linear-gradient(135deg, #87ceeb 0%, #4682b4 100%);&ndash;%&gt;--%>
<%--&lt;%&ndash;            color: white;&ndash;%&gt;--%>
<%--&lt;%&ndash;            padding: 15px 20px;&ndash;%&gt;--%>
<%--&lt;%&ndash;            display: flex;&ndash;%&gt;--%>
<%--&lt;%&ndash;            justify-content: space-between;&ndash;%&gt;--%>
<%--&lt;%&ndash;            align-items: center;&ndash;%&gt;--%>
<%--&lt;%&ndash;            box-shadow: 0 2px 4px rgba(0,0,0,0.1);&ndash;%&gt;--%>
<%--&lt;%&ndash;        }&ndash;%&gt;--%>
<%--&lt;%&ndash;        &ndash;%&gt;--%>
<%--&lt;%&ndash;        .header h1 {&ndash;%&gt;--%>
<%--&lt;%&ndash;            font-size: 20px;&ndash;%&gt;--%>
<%--&lt;%&ndash;        }&ndash;%&gt;--%>
<%--&lt;%&ndash;        &ndash;%&gt;--%>
<%--&lt;%&ndash;        .user-info {&ndash;%&gt;--%>
<%--&lt;%&ndash;            display: flex;&ndash;%&gt;--%>
<%--&lt;%&ndash;            align-items: center;&ndash;%&gt;--%>
<%--&lt;%&ndash;            gap: 15px;&ndash;%&gt;--%>
<%--&lt;%&ndash;        }&ndash;%&gt;--%>
<%--&lt;%&ndash;        &ndash;%&gt;--%>
<%--&lt;%&ndash;        .logout-btn {&ndash;%&gt;--%>
<%--&lt;%&ndash;            background: rgba(255,255,255,0.2);&ndash;%&gt;--%>
<%--&lt;%&ndash;            color: white;&ndash;%&gt;--%>
<%--&lt;%&ndash;            border: none;&ndash;%&gt;--%>
<%--&lt;%&ndash;            padding: 8px 15px;&ndash;%&gt;--%>
<%--&lt;%&ndash;            border-radius: 5px;&ndash;%&gt;--%>
<%--&lt;%&ndash;            cursor: pointer;&ndash;%&gt;--%>
<%--&lt;%&ndash;            text-decoration: none;&ndash;%&gt;--%>
<%--&lt;%&ndash;            transition: background 0.3s;&ndash;%&gt;--%>
<%--&lt;%&ndash;        }&ndash;%&gt;--%>
<%--&lt;%&ndash;        &ndash;%&gt;--%>
<%--&lt;%&ndash;        .logout-btn:hover {&ndash;%&gt;--%>
<%--&lt;%&ndash;            background: rgba(255,255,255,0.3);&ndash;%&gt;--%>
<%--&lt;%&ndash;        }&ndash;%&gt;--%>
<%--&lt;%&ndash;        &ndash;%&gt;--%>
<%--&lt;%&ndash;        .container {&ndash;%&gt;--%>
<%--&lt;%&ndash;            max-width: 800px;&ndash;%&gt;--%>
<%--&lt;%&ndash;            margin: 20px auto;&ndash;%&gt;--%>
<%--&lt;%&ndash;            padding: 0 20px;&ndash;%&gt;--%>
<%--&lt;%&ndash;        }&ndash;%&gt;--%>
<%--&lt;%&ndash;        &ndash;%&gt;--%>
<%--&lt;%&ndash;        .breadcrumb {&ndash;%&gt;--%>
<%--&lt;%&ndash;            margin-bottom: 20px;&ndash;%&gt;--%>
<%--&lt;%&ndash;        }&ndash;%&gt;--%>
<%--&lt;%&ndash;        &ndash;%&gt;--%>
<%--&lt;%&ndash;        .breadcrumb a {&ndash;%&gt;--%>
<%--&lt;%&ndash;            color: #4682b4;&ndash;%&gt;--%>
<%--&lt;%&ndash;            text-decoration: none;&ndash;%&gt;--%>
<%--&lt;%&ndash;        }&ndash;%&gt;--%>
<%--&lt;%&ndash;        &ndash;%&gt;--%>
<%--&lt;%&ndash;        .breadcrumb a:hover {&ndash;%&gt;--%>
<%--&lt;%&ndash;            text-decoration: underline;&ndash;%&gt;--%>
<%--&lt;%&ndash;        }&ndash;%&gt;--%>
<%--&lt;%&ndash;        &ndash;%&gt;--%>
<%--&lt;%&ndash;        .page-header {&ndash;%&gt;--%>
<%--&lt;%&ndash;            background: white;&ndash;%&gt;--%>
<%--&lt;%&ndash;            padding: 20px;&ndash;%&gt;--%>
<%--&lt;%&ndash;            border-radius: 10px;&ndash;%&gt;--%>
<%--&lt;%&ndash;            box-shadow: 0 2px 10px rgba(0,0,0,0.1);&ndash;%&gt;--%>
<%--&lt;%&ndash;            margin-bottom: 20px;&ndash;%&gt;--%>
<%--&lt;%&ndash;        }&ndash;%&gt;--%>
<%--&lt;%&ndash;        &ndash;%&gt;--%>
<%--&lt;%&ndash;        .page-header h2 {&ndash;%&gt;--%>
<%--&lt;%&ndash;            color: #333;&ndash;%&gt;--%>
<%--&lt;%&ndash;            margin: 0;&ndash;%&gt;--%>
<%--&lt;%&ndash;        }&ndash;%&gt;--%>
<%--&lt;%&ndash;        &ndash;%&gt;--%>
<%--&lt;%&ndash;        .form-card {&ndash;%&gt;--%>
<%--&lt;%&ndash;            background: white;&ndash;%&gt;--%>
<%--&lt;%&ndash;            padding: 30px;&ndash;%&gt;--%>
<%--&lt;%&ndash;            border-radius: 10px;&ndash;%&gt;--%>
<%--&lt;%&ndash;            box-shadow: 0 2px 10px rgba(0,0,0,0.1);&ndash;%&gt;--%>
<%--&lt;%&ndash;        }&ndash;%&gt;--%>
<%--&lt;%&ndash;        &ndash;%&gt;--%>
<%--&lt;%&ndash;        .form-group {&ndash;%&gt;--%>
<%--&lt;%&ndash;            margin-bottom: 20px;&ndash;%&gt;--%>
<%--&lt;%&ndash;        }&ndash;%&gt;--%>
<%--&lt;%&ndash;        &ndash;%&gt;--%>
<%--&lt;%&ndash;        .form-group label {&ndash;%&gt;--%>
<%--&lt;%&ndash;            display: block;&ndash;%&gt;--%>
<%--&lt;%&ndash;            margin-bottom: 5px;&ndash;%&gt;--%>
<%--&lt;%&ndash;            color: #333;&ndash;%&gt;--%>
<%--&lt;%&ndash;            font-weight: 500;&ndash;%&gt;--%>
<%--&lt;%&ndash;        }&ndash;%&gt;--%>
<%--&lt;%&ndash;        &ndash;%&gt;--%>
<%--&lt;%&ndash;        .form-group input,&ndash;%&gt;--%>
<%--&lt;%&ndash;        .form-group select,&ndash;%&gt;--%>
<%--&lt;%&ndash;        .form-group textarea {&ndash;%&gt;--%>
<%--&lt;%&ndash;            width: 100%;&ndash;%&gt;--%>
<%--&lt;%&ndash;            padding: 12px;&ndash;%&gt;--%>
<%--&lt;%&ndash;            border: 1px solid #ddd;&ndash;%&gt;--%>
<%--&lt;%&ndash;            border-radius: 5px;&ndash;%&gt;--%>
<%--&lt;%&ndash;            font-size: 14px;&ndash;%&gt;--%>
<%--&lt;%&ndash;            transition: border-color 0.3s;&ndash;%&gt;--%>
<%--&lt;%&ndash;        }&ndash;%&gt;--%>
<%--&lt;%&ndash;        &ndash;%&gt;--%>
<%--&lt;%&ndash;        .form-group input:focus,&ndash;%&gt;--%>
<%--&lt;%&ndash;        .form-group select:focus,&ndash;%&gt;--%>
<%--&lt;%&ndash;        .form-group textarea:focus {&ndash;%&gt;--%>
<%--&lt;%&ndash;            outline: none;&ndash;%&gt;--%>
<%--&lt;%&ndash;            border-color: #87ceeb;&ndash;%&gt;--%>
<%--&lt;%&ndash;            box-shadow: 0 0 0 2px rgba(135, 206, 235, 0.2);&ndash;%&gt;--%>
<%--&lt;%&ndash;        }&ndash;%&gt;--%>
<%--&lt;%&ndash;        &ndash;%&gt;--%>
<%--&lt;%&ndash;        .form-row {&ndash;%&gt;--%>
<%--&lt;%&ndash;            display: grid;&ndash;%&gt;--%>
<%--&lt;%&ndash;            grid-template-columns: 1fr 1fr;&ndash;%&gt;--%>
<%--&lt;%&ndash;            gap: 20px;&ndash;%&gt;--%>
<%--&lt;%&ndash;        }&ndash;%&gt;--%>
<%--&lt;%&ndash;        &ndash;%&gt;--%>
<%--&lt;%&ndash;        .btn {&ndash;%&gt;--%>
<%--&lt;%&ndash;            background: linear-gradient(135deg, #87ceeb 0%, #4682b4 100%);&ndash;%&gt;--%>
<%--&lt;%&ndash;            color: white;&ndash;%&gt;--%>
<%--&lt;%&ndash;            padding: 12px 25px;&ndash;%&gt;--%>
<%--&lt;%&ndash;            border: none;&ndash;%&gt;--%>
<%--&lt;%&ndash;            border-radius: 5px;&ndash;%&gt;--%>
<%--&lt;%&ndash;            text-decoration: none;&ndash;%&gt;--%>
<%--&lt;%&ndash;            display: inline-block;&ndash;%&gt;--%>
<%--&lt;%&ndash;            transition: transform 0.2s;&ndash;%&gt;--%>
<%--&lt;%&ndash;            cursor: pointer;&ndash;%&gt;--%>
<%--&lt;%&ndash;            font-size: 14px;&ndash;%&gt;--%>
<%--&lt;%&ndash;        }&ndash;%&gt;--%>
<%--&lt;%&ndash;        &ndash;%&gt;--%>
<%--&lt;%&ndash;        .btn:hover {&ndash;%&gt;--%>
<%--&lt;%&ndash;            transform: translateY(-2px);&ndash;%&gt;--%>
<%--&lt;%&ndash;        }&ndash;%&gt;--%>
<%--&lt;%&ndash;        &ndash;%&gt;--%>
<%--&lt;%&ndash;        .btn-secondary {&ndash;%&gt;--%>
<%--&lt;%&ndash;            background: #6c757d;&ndash;%&gt;--%>
<%--&lt;%&ndash;            margin-right: 10px;&ndash;%&gt;--%>
<%--&lt;%&ndash;        }&ndash;%&gt;--%>
<%--&lt;%&ndash;        &ndash;%&gt;--%>
<%--&lt;%&ndash;        .error-message {&ndash;%&gt;--%>
<%--&lt;%&ndash;            background: #fee;&ndash;%&gt;--%>
<%--&lt;%&ndash;            color: #c33;&ndash;%&gt;--%>
<%--&lt;%&ndash;            padding: 10px;&ndash;%&gt;--%>
<%--&lt;%&ndash;            border-radius: 5px;&ndash;%&gt;--%>
<%--&lt;%&ndash;            margin-bottom: 20px;&ndash;%&gt;--%>
<%--&lt;%&ndash;            border: 1px solid #fcc;&ndash;%&gt;--%>
<%--&lt;%&ndash;        }&ndash;%&gt;--%>
<%--&lt;%&ndash;        &ndash;%&gt;--%>
<%--&lt;%&ndash;        .required {&ndash;%&gt;--%>
<%--&lt;%&ndash;            color: #ff4757;&ndash;%&gt;--%>
<%--&lt;%&ndash;        }&ndash;%&gt;--%>
<%--&lt;%&ndash;        &ndash;%&gt;--%>
<%--&lt;%&ndash;        .form-actions {&ndash;%&gt;--%>
<%--&lt;%&ndash;            margin-top: 30px;&ndash;%&gt;--%>
<%--&lt;%&ndash;            text-align: right;&ndash;%&gt;--%>
<%--&lt;%&ndash;        }&ndash;%&gt;--%>
<%--&lt;%&ndash;    </style>&ndash;%&gt;--%>
<%--&lt;%&ndash;</head>&ndash;%&gt;--%>
<%--&lt;%&ndash;<body>&ndash;%&gt;--%>
<%--&lt;%&ndash;    <div class="header">&ndash;%&gt;--%>
<%--&lt;%&ndash;        <h1>政府采购信息化项目绩效评价系统</h1>&ndash;%&gt;--%>
<%--&lt;%&ndash;        <div class="user-info">&ndash;%&gt;--%>
<%--&lt;%&ndash;            <span>欢迎，${sessionScope.currentUser.realName}（系统管理员）</span>&ndash;%&gt;--%>
<%--&lt;%&ndash;            <a href="${pageContext.request.contextPath}/login?action=logout" class="logout-btn">退出登录</a>&ndash;%&gt;--%>
<%--&lt;%&ndash;        </div>&ndash;%&gt;--%>
<%--&lt;%&ndash;    </div>&ndash;%&gt;--%>
<%--&lt;%&ndash;    &ndash;%&gt;--%>
<%--&lt;%&ndash;    <div class="container">&ndash;%&gt;--%>
<%--&lt;%&ndash;        <div class="breadcrumb">&ndash;%&gt;--%>
<%--&lt;%&ndash;            <a href="${pageContext.request.contextPath}/admin/dashboard.jsp">首页</a> > &ndash;%&gt;--%>
<%--&lt;%&ndash;            <a href="${pageContext.request.contextPath}/user/list">用户管理</a> > 添加用户&ndash;%&gt;--%>
<%--&lt;%&ndash;        </div>&ndash;%&gt;--%>
<%--&lt;%&ndash;        &ndash;%&gt;--%>
<%--&lt;%&ndash;        <div class="page-header">&ndash;%&gt;--%>
<%--&lt;%&ndash;            <h2>添加用户</h2>&ndash;%&gt;--%>
<%--&lt;%&ndash;        </div>&ndash;%&gt;--%>
<%--&lt;%&ndash;        &ndash;%&gt;--%>
<%--&lt;%&ndash;        <div class="form-card">&ndash;%&gt;--%>
<%--&lt;%&ndash;            <c:if test="${not empty error}">&ndash;%&gt;--%>
<%--&lt;%&ndash;                <div class="error-message">&ndash;%&gt;--%>
<%--&lt;%&ndash;                    ${error}&ndash;%&gt;--%>
<%--&lt;%&ndash;                </div>&ndash;%&gt;--%>
<%--&lt;%&ndash;            </c:if>&ndash;%&gt;--%>
<%--&lt;%&ndash;            &ndash;%&gt;--%>
<%--&lt;%&ndash;            <form action="${pageContext.request.contextPath}/user/add" method="post">&ndash;%&gt;--%>
<%--&lt;%&ndash;                <div class="form-row">&ndash;%&gt;--%>
<%--&lt;%&ndash;                    <div class="form-group">&ndash;%&gt;--%>
<%--&lt;%&ndash;                        <label for="username">用户名 <span class="required">*</span></label>&ndash;%&gt;--%>
<%--&lt;%&ndash;                        <input type="text" id="username" name="username" value="${param.username}" required>&ndash;%&gt;--%>
<%--&lt;%&ndash;                    </div>&ndash;%&gt;--%>
<%--&lt;%&ndash;                    &ndash;%&gt;--%>
<%--&lt;%&ndash;                    <div class="form-group">&ndash;%&gt;--%>
<%--&lt;%&ndash;                        <label for="password">密码 <span class="required">*</span></label>&ndash;%&gt;--%>
<%--&lt;%&ndash;                        <input type="password" id="password" name="password" required>&ndash;%&gt;--%>
<%--&lt;%&ndash;                    </div>&ndash;%&gt;--%>
<%--&lt;%&ndash;                </div>&ndash;%&gt;--%>
<%--&lt;%&ndash;                &ndash;%&gt;--%>
<%--&lt;%&ndash;                <div class="form-row">&ndash;%&gt;--%>
<%--&lt;%&ndash;                    <div class="form-group">&ndash;%&gt;--%>
<%--&lt;%&ndash;                        <label for="realName">真实姓名 <span class="required">*</span></label>&ndash;%&gt;--%>
<%--&lt;%&ndash;                        <input type="text" id="realName" name="realName" value="${param.realName}" required>&ndash;%&gt;--%>
<%--&lt;%&ndash;                    </div>&ndash;%&gt;--%>
<%--&lt;%&ndash;                    &ndash;%&gt;--%>
<%--&lt;%&ndash;                    <div class="form-group">&ndash;%&gt;--%>
<%--&lt;%&ndash;                        <label for="role">角色 <span class="required">*</span></label>&ndash;%&gt;--%>
<%--&lt;%&ndash;                        <select id="role" name="role" required>&ndash;%&gt;--%>
<%--&lt;%&ndash;                            <option value="">请选择角色</option>&ndash;%&gt;--%>
<%--&lt;%&ndash;                            <option value="ADMIN" ${param.role == 'ADMIN' ? 'selected' : ''}>系统管理员</option>&ndash;%&gt;--%>
<%--&lt;%&ndash;                            <option value="MANAGER" ${param.role == 'MANAGER' ? 'selected' : ''}>管理方用户</option>&ndash;%&gt;--%>
<%--&lt;%&ndash;                            <option value="EVALUATOR" ${param.role == 'EVALUATOR' ? 'selected' : ''}>评价方用户</option>&ndash;%&gt;--%>
<%--&lt;%&ndash;                        </select>&ndash;%&gt;--%>
<%--&lt;%&ndash;                    </div>&ndash;%&gt;--%>
<%--&lt;%&ndash;                </div>&ndash;%&gt;--%>
<%--&lt;%&ndash;                &ndash;%&gt;--%>
<%--&lt;%&ndash;                <div class="form-row">&ndash;%&gt;--%>
<%--&lt;%&ndash;                    <div class="form-group">&ndash;%&gt;--%>
<%--&lt;%&ndash;                        <label for="email">邮箱</label>&ndash;%&gt;--%>
<%--&lt;%&ndash;                        <input type="email" id="email" name="email" value="${param.email}">&ndash;%&gt;--%>
<%--&lt;%&ndash;                    </div>&ndash;%&gt;--%>
<%--&lt;%&ndash;                    &ndash;%&gt;--%>
<%--&lt;%&ndash;                    <div class="form-group">&ndash;%&gt;--%>
<%--&lt;%&ndash;                        <label for="phone">电话</label>&ndash;%&gt;--%>
<%--&lt;%&ndash;                        <input type="text" id="phone" name="phone" value="${param.phone}">&ndash;%&gt;--%>
<%--&lt;%&ndash;                    </div>&ndash;%&gt;--%>
<%--&lt;%&ndash;                </div>&ndash;%&gt;--%>
<%--&lt;%&ndash;                &ndash;%&gt;--%>
<%--&lt;%&ndash;                <div class="form-group">&ndash;%&gt;--%>
<%--&lt;%&ndash;                    <label for="departmentId">所属部门</label>&ndash;%&gt;--%>
<%--&lt;%&ndash;                    <select id="departmentId" name="departmentId">&ndash;%&gt;--%>
<%--&lt;%&ndash;                        <option value="">请选择部门</option>&ndash;%&gt;--%>
<%--&lt;%&ndash;                        <c:forEach var="dept" items="${departments}">&ndash;%&gt;--%>
<%--&lt;%&ndash;                            <option value="${dept.id}" ${param.departmentId == dept.id ? 'selected' : ''}>&ndash;%&gt;--%>
<%--&lt;%&ndash;                                ${dept.deptName}&ndash;%&gt;--%>
<%--&lt;%&ndash;                            </option>&ndash;%&gt;--%>
<%--&lt;%&ndash;                        </c:forEach>&ndash;%&gt;--%>
<%--&lt;%&ndash;                    </select>&ndash;%&gt;--%>
<%--&lt;%&ndash;                </div>&ndash;%&gt;--%>
<%--&lt;%&ndash;                &ndash;%&gt;--%>
<%--&lt;%&ndash;                <div class="form-actions">&ndash;%&gt;--%>
<%--&lt;%&ndash;                    <a href="${pageContext.request.contextPath}/user/list" class="btn btn-secondary">取消</a>&ndash;%&gt;--%>
<%--&lt;%&ndash;                    <button type="submit" class="btn">保存</button>&ndash;%&gt;--%>
<%--&lt;%&ndash;                </div>&ndash;%&gt;--%>
<%--&lt;%&ndash;            </form>&ndash;%&gt;--%>
<%--&lt;%&ndash;        </div>&ndash;%&gt;--%>
<%--&lt;%&ndash;    </div>&ndash;%&gt;--%>
<%--&lt;%&ndash;</body>&ndash;%&gt;--%>
<%--&lt;%&ndash;</html>&ndash;%&gt;--%>

<%--<%@ page contentType="text/html;charset=UTF-8" language="java" %>--%>
<%--<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>--%>
<%--<!DOCTYPE html>--%>
<%--<html lang="zh-CN">--%>
<%--<head>--%>
<%--    <meta charset="UTF-8">--%>
<%--    <meta name="viewport" content="width=device-width, initial-scale=1.0">--%>
<%--    <title>添加用户 - 政府采购信息化项目绩效评价系统</title>--%>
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
<%--            background: rgba(255,255,255,0.3);--%>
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
<%--        <a href="${pageContext.request.contextPath}/user/list">用户管理</a> > 添加用户--%>
<%--    </div>--%>

<%--    <div class="page-header">--%>
<%--        <h2>添加用户</h2>--%>
<%--    </div>--%>

<%--    <div class="form-card">--%>
<%--        <c:if test="${not empty error}">--%>
<%--            <div class="error-message">--%>
<%--                <i class="fas fa-exclamation-triangle"></i> ${error}--%>
<%--            </div>--%>
<%--        </c:if>--%>

<%--        <form action="${pageContext.request.contextPath}/user/add" method="post">--%>
<%--            <div class="form-row">--%>
<%--                <div class="form-group">--%>
<%--                    <label for="username">--%>
<%--                        <i class="fas fa-user"></i> 用户名 <span class="required">*</span>--%>
<%--                    </label>--%>
<%--                    <div class="input-icon">--%>
<%--                        <i class="fas fa-user"></i>--%>
<%--                    </div>--%>
<%--                    <input type="text" id="username" name="username" value="${param.username}" required>--%>
<%--                </div>--%>

<%--                <div class="form-group">--%>
<%--                    <label for="password">--%>
<%--                        <i class="fas fa-lock"></i> 密码 <span class="required">*</span>--%>
<%--                    </label>--%>
<%--                    <div class="input-icon">--%>
<%--                        <i class="fas fa-lock"></i>--%>
<%--                    </div>--%>
<%--                    <input type="password" id="password" name="password" required>--%>
<%--                </div>--%>
<%--            </div>--%>

<%--            <div class="form-row">--%>
<%--                <div class="form-group">--%>
<%--                    <label for="realName">--%>
<%--                        <i class="fas fa-id-card"></i> 真实姓名 <span class="required">*</span>--%>
<%--                    </label>--%>
<%--                    <div class="input-icon">--%>
<%--                        <i class="fas fa-id-card"></i>--%>
<%--                    </div>--%>
<%--                    <input type="text" id="realName" name="realName" value="${param.realName}" required>--%>
<%--                </div>--%>

<%--                <div class="form-group">--%>
<%--                    <label for="role">--%>
<%--                        <i class="fas fa-user-tag"></i> 角色 <span class="required">*</span>--%>
<%--                    </label>--%>
<%--                    <div class="input-icon">--%>
<%--                        <i class="fas fa-user-tag"></i>--%>
<%--                    </div>--%>
<%--                    <select id="role" name="role" required>--%>
<%--                        <option value="">请选择角色</option>--%>
<%--                        <option value="ADMIN" ${param.role == 'ADMIN' ? 'selected' : ''}>系统管理员</option>--%>
<%--                        <option value="MANAGER" ${param.role == 'MANAGER' ? 'selected' : ''}>管理方用户</option>--%>
<%--                        <option value="EVALUATOR" ${param.role == 'EVALUATOR' ? 'selected' : ''}>评价方用户</option>--%>
<%--                    </select>--%>
<%--                </div>--%>
<%--            </div>--%>

<%--            <div class="form-row">--%>
<%--                <div class="form-group">--%>
<%--                    <label for="email">--%>
<%--                        <i class="fas fa-envelope"></i> 邮箱--%>
<%--                    </label>--%>
<%--                    <div class="input-icon">--%>
<%--                        <i class="fas fa-envelope"></i>--%>
<%--                    </div>--%>
<%--                    <input type="email" id="email" name="email" value="${param.email}">--%>
<%--                </div>--%>

<%--                <div class="form-group">--%>
<%--                    <label for="phone">--%>
<%--                        <i class="fas fa-phone"></i> 电话--%>
<%--                    </label>--%>
<%--                    <div class="input-icon">--%>
<%--                        <i class="fas fa-phone"></i>--%>
<%--                    </div>--%>
<%--                    <input type="text" id="phone" name="phone" value="${param.phone}">--%>
<%--                </div>--%>
<%--            </div>--%>

<%--            <div class="form-group">--%>
<%--                <label for="departmentId">--%>
<%--                    <i class="fas fa-building"></i> 所属部门--%>
<%--                </label>--%>
<%--                <div class="input-icon">--%>
<%--                    <i class="fas fa-building"></i>--%>
<%--                </div>--%>
<%--                <select id="departmentId" name="departmentId">--%>
<%--                    <option value="">请选择部门</option>--%>
<%--                    <c:forEach var="dept" items="${departments}">--%>
<%--                        <option value="${dept.id}" ${param.departmentId == dept.id ? 'selected' : ''}>--%>
<%--                                ${dept.deptName}--%>
<%--                        </option>--%>
<%--                    </c:forEach>--%>
<%--                </select>--%>
<%--            </div>--%>

<%--            <div class="form-actions">--%>
<%--                <a href="${pageContext.request.contextPath}/user/list" class="btn btn-secondary">--%>
<%--                    <i class="fas fa-times"></i> 取消--%>
<%--                </a>--%>
<%--                <button type="submit" class="btn">--%>
<%--                    <i class="fas fa-save"></i> 保存用户--%>
<%--                </button>--%>
<%--            </div>--%>
<%--        </form>--%>
<%--    </div>--%>
<%--</div>--%>

<%--<!-- Font Awesome 图标库 -->--%>
<%--<script src="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/js/all.min.js"></script>--%>
<%--</body>--%>
<%--</html>--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>添加用户 - 政府采购信息化项目绩效评价系统</title>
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
            max-width: 800px;
            margin: 20px auto;
            padding: 0 20px;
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
        }

        .page-header h2 {
            color: #d35400;
            margin: 0;
            font-size: 24px;
            font-weight: bold;
            position: relative;
            padding-bottom: 15px;
        }

        .page-header h2::after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 0;
            width: 100px;
            height: 4px;
            background: linear-gradient(135deg, #e67e22 0%, #d35400 100%);
            border-radius: 2px;
        }

        .form-card {
            background: white;
            padding: 35px;
            border-radius: 10px;
            box-shadow: 0 5px 20px rgba(230, 126, 34, 0.15);
        }

        .form-group {
            margin-bottom: 25px;
            position: relative;
        }

        .form-group label {
            display: block;
            margin-bottom: 10px;
            color: #2c3e50;
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .form-group label i {
            color: #e67e22;
            font-size: 16px;
            min-width: 20px;
            text-align: center;
        }

        .form-group input,
        .form-group select,
        .form-group textarea {
            width: 100%;
            padding: 14px 15px 14px 45px;
            border: 1px solid #e0e0e0;
            border-radius: 8px;
            font-size: 15px;
            transition: all 0.3s;
        }

        .form-group input:focus,
        .form-group select:focus,
        .form-group textarea:focus {
            outline: none;
            border-color: #e67e22;
            box-shadow: 0 0 0 3px rgba(230, 126, 34, 0.15);
        }

        .form-group textarea {
            height: 120px;
            resize: vertical;
        }

        .input-icon {
            position: absolute;
            left: 15px;
            top: 43px;
            color: #e67e22;
            font-size: 18px;
        }

        .form-row {
            display: flex;
            gap: 20px;
        }

        极        .form-row .form-group {
            flex: 1;
        }

        .btn {
            background: linear-gradient(135deg, #e67e22 0%, #d35400 100%);
            color: white;
            padding: 14px 32px;
            border: none;
            border-radius: 5px;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            transition: transform 0.2s, box-shadow 0.2s;
            cursor: pointer;
            font-size: 15px;
            font-weight: 500;
            box-shadow: 0 3px 8px rgba(230, 126, 34, 0.3);
        }

        .btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 5px 15px rgba(230, 126, 34, 0.4);
        }

        .btn-secondary {
            background: linear-gradient(135deg, #95a5a6 0%, #7f8c8d 100%);
            box-shadow: 0 3px 8px rgba(149, 165, 166, 0.3);
        }

        .error-message {
            background: #fff0e6;
            color: #e74c3c;
            padding: 15px;
            border-radius: 8px;
            margin-bottom: 25px;
            border-left: 4px solid #e74c3c;
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .required {
            color: #e74c3c;
            margin-left: 5px;
        }

        .form-actions {
            margin-top: 35px;
            text-align: right;
        }

        .help-text {
            font-size: 13px;
            color: #7f8c8d;
            margin-top: 8px;
            padding-left: 28px;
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
        <a href="${pageContext.request.contextPath}/user/list">用户管理</a> > 添加用户
    </div>

    <div class="page-header">
        <h2>添加用户</h2>
    </div>

    <div class="form-card">
        <c:if test="${not empty error}">
            <div class="error-message">
                <i class="fas fa-exclamation-triangle"></i> ${error}
            </div>
        </c:if>

        <form action="${pageContext.request.contextPath}/user/add" method="post">
            <div class="form-row">
                <div class="form-group">
                    <label for="username">
                        <i class="fas fa-user"></i> 用户名 <span class="required">*</span>
                    </label>
                    <div class="input-icon">
                        <i class="fas fa-user"></i>
                    </div>
                    <input type="text" id="username" name="username"
                           value="${param.username}" required maxlength="50"
                           placeholder="输入用户名">
                    <div class="help-text">用户名用于登录系统，建议使用字母和数字组合</div>
                </div>

                <div class="form-group">
                    <label for="password">
                        <i class="fas fa-lock"></i> 密码 <span class="required">*</span>
                    </label>
                    <div class="input-icon">
                        <i class="fas fa-lock"></i>
                    </div>
                    <input type="password" id="password" name="password" required
                           placeholder="设置登录密码">
                    <div class="help-text">密码长度至少8位，包含字母和数字</div>
                </div>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label for="realName">
                        <i class="fas fa-id-card"></i> 真实姓名 <span class="required">*</span>
                    </label>
                    <div class="input-icon">
                        <i class="fas fa-id-card"></i>
                    </div>
                    <input type="text" id="realName" name="realName"
                           value="${param.realName}" required maxlength="20"
                           placeholder="输入用户真实姓名">
                </div>

                <div class="form-group">
                    <label for="role">
                        <i class="fas fa-user-tag"></i> 角色 <span class="required">*</span>
                    </label>
                    <div class="input-icon">
                        <i class="fas fa-user-tag"></i>
                        </极
                        <select id="role" name="role" required>
                            <option value="">请选择角色</option>
                            <option value="ADMIN" ${param.role == 'ADMIN' ? 'selected' : ''}>系统管理员</option>
                            <option value="MANAGER" ${param.role == 'MANAGER' ? 'selected' : ''}>管理方用户</option>
                            <option value="EVALUATOR" ${param.role == 'EVALUATOR' ? 'selected' : ''}>评价方用户</option>
                        </select>
                    </div>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label for="email">
                            <i class="fas fa-envelope"></i> 邮箱
                        </label>
                        <div class="input-icon">
                            <i class="fas fa-envelope"></i>
                        </div>
                        <input type="email" id="email" name="email"
                               value="${param.email}" maxlength="50"
                               placeholder="输入邮箱地址">
                    </div>

                    <div class="form-group">
                        <label for="phone">
                            <i class="fas fa-phone"></i> 电话
                        </label>
                        <div class="input-icon">
                            <i class="fas fa-phone"></i>
                        </div>
                        <input type="tel" id="phone" name="phone"
                               value="${param.phone}" maxlength="20"
                               placeholder="输入联系电话">
                    </div>
                </div>

                <div class="form-group">
                    <label for="departmentId">
                        <i class="fas fa-building"></i> 所属部门
                    </label>
                    <div class="input-icon">
                        <i class="fas fa-building"></i>
                    </div>
                    <select id="departmentId" name="departmentId">
                        <option value="">请选择部门</option>
                        <c:forEach var="dept" items="${departments}">
                            <option value="${dept.id}" ${param.departmentId == dept.id ? 'selected' : ''}>
                                    ${dept.deptName}
                            </option>
                        </c:forEach>
                    </select>
                </div>

                <div class="form-actions">
                    <a href="${pageContext.request.contextPath}/user/list" class="btn btn-secondary">
                        <i class="fas fa-times"></i> 取消
                    </a>
                    <button type="submit" class="btn">
                        <i class="fas fa-user-plus"></i> 添加用户
                    </button>
                </div>
            </div>
        </form>
    </div>
</div>

<!-- Font Awesome 图标库 -->
<script src="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/js/all.min.js"></script>

<script>
    // 表单验证
    document.querySelector('form').addEventListener('submit', function(e) {
        const username = document.getElementById('username').value.trim();
        const password = document.getElementById('password').value;
        const realName = document.getElementById('realName').value.trim();
        const role = document.getElementById('role').value;

        if (!username) {
            alert('请输入用户名');
            e.preventDefault();
            return;
        }

        if (!password) {
            alert('请输入密码');
            e.preventDefault();
            return;
        }

        if (password.length < 8) {
            alert('密码长度至少需要8位');
            e.preventDefault();
            return;
        }

        if (!realName) {
            alert('请输入真实姓名');
            e.preventDefault();
            return;
        }

        if (!role) {
            alert('请选择用户角色');
            e.preventDefault();
            return;
        }
    });
</script>
</body>
</html>