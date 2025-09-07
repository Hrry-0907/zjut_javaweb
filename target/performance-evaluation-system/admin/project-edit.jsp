<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>编辑项目 - 政府采购信息化项目绩效评价系统</title>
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

        .form-card {
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }

        .form-card h2 {
            color: #333;
            margin-bottom: 20px;
            text-align: center;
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
            padding: 10px;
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
        }

        .form-group textarea {
            height: 100px;
            resize: vertical;
        }

        .form-row {
            display: flex;
            gap: 20px;
        }

        .form-row .form-group {
            flex: 1;
        }

        .btn {
            background: linear-gradient(135deg, #87ceeb 0%, #4682b4 100%);
            color: white;
            padding: 12px 30px;
            border: none;
            border-radius: 5px;
            text-decoration: none;
            display: inline-block;
            transition: transform 0.2s;
            cursor: pointer;
            font-size: 14px;
            margin-right: 10px;
        }

        .btn:hover {
            transform: translateY(-2px);
        }

        .btn-secondary {
            background: #6c757d;
        }

        .btn-group {
            text-align: center;
            margin-top: 30px;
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
            color: #e74c3c;
        }

        .form-help {
            font-size: 12px;
            color: #666;
            margin-top: 5px;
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
            <span>欢迎，${sessionScope.currentUser.realName}（${sessionScope.currentUser.role == 'ADMIN' ? '系统管理员' : '管理方用户'}）</span>
            <a href="${pageContext.request.contextPath}/login?action=logout" class="logout-btn">退出登录</a>
        </div>
    </div>

    <div class="container">
        <div class="breadcrumb">
            <a href="${pageContext.request.contextPath}/admin/dashboard.jsp">首页</a> >
            <a href="${pageContext.request.contextPath}/project/list">项目管理</a> > 编辑项目
        </div>

        <div class="form-card">
            <h2>编辑项目信息</h2>

            <c:if test="${not empty error}">
                <div class="error-message">
                    ${error}
                </div>
            </c:if>

            <form method="post" action="${pageContext.request.contextPath}/project/edit">
                <input type="hidden" name="id" value="${project.id}">

                <div class="form-row">
                    <div class="form-group">
                        <label for="projectCode">项目编号</label>
                        <input type="text" id="projectCode" name="projectCode"
                               value="${project.projectCode}" readonly class="readonly-field">
                        <div class="form-help">项目编号不可修改</div>
                    </div>
                    <div class="form-group">
                        <label for="projectType">项目类型 <span class="required">*</span></label>
                        <select id="projectType" name="projectType" required>
                            <option value="">请选择项目类型</option>
                            <option value="系统开发" ${project.projectType == '系统开发' ? 'selected' : ''}>系统开发</option>
                            <option value="应用软件" ${project.projectType == '应用软件' ? 'selected' : ''}>应用软件</option>
                            <option value="基础设施" ${project.projectType == '基础设施' ? 'selected' : ''}>基础设施</option>
                            <option value="数据库" ${project.projectType == '数据库' ? 'selected' : ''}>数据库</option>
                            <option value="网络安全" ${project.projectType == '网络安全' ? 'selected' : ''}>网络安全</option>
                            <option value="其他" ${project.projectType == '其他' ? 'selected' : ''}>其他</option>
                        </select>
                    </div>
                </div>

                <div class="form-group">
                    <label for="projectName">项目名称 <span class="required">*</span></label>
                    <input type="text" id="projectName" name="projectName"
                           value="${project.projectName}" required>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label for="departmentId">所属部门</label>
                        <select id="departmentId" name="departmentId">
                            <option value="">请选择部门</option>
                            <c:forEach var="dept" items="${departments}">
                                <option value="${dept.id}" ${project.departmentId == dept.id ? 'selected' : ''}>
                                    ${dept.deptName}
                                </option>
                            </c:forEach>
                        </select>
                    </div>
                    <div class="form-group">
                        <label for="budget">预算金额（万元）</label>
                        <input type="number" id="budget" name="budget"
                               value="${project.budget}" step="0.01" min="0">
                    </div>
                </div>

                <div class="form-group">
                    <label for="description">项目描述</label>
                    <textarea id="description" name="description"
                              placeholder="请输入项目的详细描述...">${project.description}</textarea>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label for="startDate">开始日期</label>
                        <input type="date" id="startDate" name="startDate"
                               value="${project.startDate}">
                    </div>
                    <div class="form-group">
                        <label for="endDate">结束日期</label>
                        <input type="date" id="endDate" name="endDate"
                               value="${project.endDate}">
                    </div>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label for="projectManager">项目经理</label>
                        <input type="text" id="projectManager" name="projectManager"
                               value="${project.projectManager}">
                    </div>
                    <div class="form-group">
                        <label for="managerPhone">联系电话</label>
                        <input type="tel" id="managerPhone" name="managerPhone"
                               value="${project.managerPhone}">
                    </div>
                </div>

                <div class="form-group">
                    <label for="status">项目状态</label>
                    <select id="status" name="status">
                        <option value="1" ${project.status == 1 ? 'selected' : ''}>进行中</option>
                        <option value="2" ${project.status == 2 ? 'selected' : ''}>已完成</option>
                        <option value="3" ${project.status == 3 ? 'selected' : ''}>已暂停</option>
                    </select>
                </div>

                <div class="btn-group">
                    <button type="submit" class="btn">保存修改</button>
                    <a href="${pageContext.request.contextPath}/project/list" class="btn btn-secondary">取消</a>
                </div>
            </form>
        </div>
    </div>

    <script>
        // 表单验证
        document.querySelector('form').addEventListener('submit', function(e) {
            const projectName = document.getElementById('projectName').value.trim();
            const projectType = document.getElementById('projectType').value;

            if (!projectName) {
                alert('请输入项目名称');
                e.preventDefault();
                return;
            }

            if (!projectType) {
                alert('请选择项目类型');
                e.preventDefault();
                return;
            }

            // 验证日期
            const startDate = document.getElementById('startDate').value;
            const endDate = document.getElementById('endDate').value;

            if (startDate && endDate && startDate > endDate) {
                alert('开始日期不能晚于结束日期');
                e.preventDefault();
                return;
            }
        });
    </script>
</body>
</html>


<%--<%@ page contentType="text/html;charset=UTF-8" language="java" %>--%>
<%--<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>--%>
<%--<!DOCTYPE html>--%>
<%--<html lang="zh-CN">--%>
<%--<head>--%>
<%--    <meta charset="UTF-8">--%>
<%--    <meta name="viewport" content="width=device-width, initial-scale=1.0">--%>
<%--    <title>编辑项目 - 政府采购信息化项目绩效评价系统</title>--%>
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

<%--        .form-card {--%>
<%--            background: white;--%>
<%--            padding: 35px;--%>
<%--            border-radius: 10px;--%>
<%--            box-shadow: 0 5px 20px rgba(230, 126, 34, 0.15);--%>
<%--        }--%>

<%--        .form-card h2 {--%>
<%--            color: #d35400;--%>
<%--            margin-bottom: 25px;--%>
<%--            text-align: center;--%>
<%--            font-size: 24px;--%>
<%--            position: relative;--%>
<%--            padding-bottom: 15px;--%>
<%--        }--%>

<%--        .form-card h2::after {--%>
<%--            content: '';--%>
<%--            position: absolute;--%>
<%--            bottom: 0;--%>
<%--            left: 50%;--%>
<%--            transform: translateX(-50%);--%>
<%--            width: 100px;--%>
<%--            height: 4px;--%>
<%--            background: linear-gradient(135deg, #e67e22 0%, #d35400 100%);--%>
<%--            border-radius: 2px;--%>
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

<%--        .form-group textarea {--%>
<%--            height: 120px;--%>
<%--            resize: vertical;--%>
<%--        }--%>

<%--        .input-icon {--%>
<%--            position: absolute;--%>
<%--            left: 15px;--%>
<%--            top: 43px;--%>
<%--            color: #e67e22;--%>
<%--            font-size: 18px;--%>
<%--        }--%>

<%--        .form-row {--%>
<%--            display: flex;--%>
<%--            gap: 20px;--%>
<%--        }--%>

<%--        .form-row .form-group {--%>
<%--            flex: 1;--%>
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

<%--        .btn-group {--%>
<%--            text-align: center;--%>
<%--            margin-top: 35px;--%>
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

<%--        .form-help {--%>
<%--            font-size: 13px;--%>
<%--            color: #7f8c8d;--%>
<%--            margin-top: 8px;--%>
<%--            padding-left: 28px;--%>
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
<%--        <span>欢迎，${sessionScope.currentUser.realName}（${sessionScope.currentUser.role == 'ADMIN' ? '系统管理员' : '管理方用户'}）</span>--%>
<%--        <a href="${pageContext.request.contextPath}/login?action=logout" class="logout-btn">退出登录</a>--%>
<%--    </div>--%>
<%--</div>--%>

<%--<div class="container">--%>
<%--    <div class="breadcrumb">--%>
<%--        <a href="${pageContext.request.contextPath}/admin/dashboard.jsp">首页</a> >--%>
<%--        <a href="${pageContext.request.contextPath}/project/list">项目管理</a> > 编辑项目--%>
<%--    </div>--%>

<%--    <div class="form-card">--%>
<%--        <h2>编辑项目信息</h2>--%>

<%--        <c:if test="${not empty error}">--%>
<%--            <div class="error-message">--%>
<%--                <i class="fas fa-exclamation-triangle"></i> ${error}--%>
<%--            </div>--%>
<%--        </c:if>--%>

<%--        <form method="post" action="${pageContext.request.contextPath}/project/edit">--%>
<%--            <input type="hidden" name="id" value="${project.id}">--%>

<%--            <div class="form-row">--%>
<%--                <div class="form-group">--%>
<%--                    <label for="projectCode">--%>
<%--                        <i class="fas fa-hashtag"></i> 项目编号--%>
<%--                    </label>--%>
<%--                    <div class="input-icon">--%>
<%--                        <i class="fas fa-hashtag"></i>--%>
<%--                    </div>--%>
<%--                    <input type="text" id="projectCode" name="projectCode"--%>
<%--                           value="${project.projectCode}" readonly class="readonly-field">--%>
<%--                    <div class="form-help">项目编号不可修改</div>--%>
<%--                </div>--%>
<%--                <div class="form-group">--%>
<%--                    <label for="projectType">--%>
<%--                        <i class="fas fa-project-diagram"></i> 项目类型 <span class="required">*</span>--%>
<%--                    </label>--%>
<%--                    <div class="input-icon">--%>
<%--                        <i class="fas fa-project-diagram"></i>--%>
<%--                    </div>--%>
<%--                    <select id="projectType" name="projectType" required>--%>
<%--                        <option value="">请选择项目类型</option>--%>
<%--                        <option value="系统开发" ${project.projectType == '系统开发' ? 'selected' : ''}>系统开发</option>--%>
<%--                        <option value="应用软件" ${project.projectType == '应用软件' ? 'selected' : ''}>应用软件</option>--%>
<%--                        <option value="基础设施" ${project.projectType == '基础设施' ? 'selected' : ''}>基础设施</option>--%>
<%--                        <option value="数据库" ${project.projectType == '数据库' ? 'selected' : ''}>数据库</option>--%>
<%--                        <option value="网络安全" ${project.projectType == '网络安全' ? 'selected' : ''}>网络安全</option>--%>
<%--                        <option value="其他" ${project.projectType == '其他' ? 'selected' : ''}>其他</option>--%>
<%--                    </select>--%>
<%--                </div>--%>
<%--            </div>--%>

<%--            <div class="form-group">--%>
<%--                <label for="projectName">--%>
<%--                    <i class="fas fa-file-signature"></i> 项目名称 <span class="required">*</span>--%>
<%--                </label>--%>
<%--                <div class="input-icon">--%>
<%--                    <i class="fas fa-file-signature"></i>--%>
<%--                </div>--%>
<%--                <input type="text" id="projectName" name="projectName"--%>
<%--                       value="${project.projectName}" required>--%>
<%--            </div>--%>

<%--            <div class="form-row">--%>
<%--                <div class="form-group">--%>
<%--                    <label for="departmentId">--%>
<%--                        <i class="fas fa-building"></i> 所属部门--%>
<%--                    </label>--%>
<%--                    <div class="input-icon">--%>
<%--                        <i class="fas fa-building"></i>--%>
<%--                    </div>--%>
<%--                    <select id="departmentId" name="departmentId">--%>
<%--                        <option value="">请选择部门</option>--%>
<%--                        <c:forEach var="dept" items="${departments}">--%>
<%--                            <option value="${dept.id}" ${project.departmentId == dept.id ? 'selected' : ''}>--%>
<%--                                    ${dept.deptName}--%>
<%--                            </option>--%>
<%--                        </c:forEach>--%>
<%--                    </select>--%>
<%--                </div>--%>
<%--                <div class="form-group">--%>
<%--                    <label for="budget">--%>
<%--                        <i class="fas fa-money-bill-wave"></i> 预算金额（万元）--%>
<%--                    </label>--%>
<%--                    <div class="input-icon">--%>
<%--                        <i class="fas fa-money-bill-wave"></i>--%>
<%--                    </div>--%>
<%--                    <input type="number" id="budget" name="budget"--%>
<%--                           value="${project.budget}" step="0.01" min="0"--%>
<%--                           placeholder="0.00">--%>
<%--                </div>--%>
<%--            </div>--%>

<%--            <div class="form-group">--%>
<%--                <label for="description">--%>
<%--                    <i class="fas fa-align-left"></i> 项目描述--%>
<%--                </label>--%>
<%--                <div class="input-icon">--%>
<%--                    <i class="fas fa-align-left"></i>--%>
<%--                </div>--%>
<%--                <textarea id="description" name="description"--%>
<%--                          placeholder="请输入项目的详细描述...">${project.description}</textarea>--%>
<%--            </div>--%>

<%--            <div class="form-row">--%>
<%--                <div class="form-group">--%>
<%--                    <label for="startDate">--%>
<%--                        <i class="fas fa-calendar-alt"></i> 开始日期--%>
<%--                    </label>--%>
<%--                    <div class="input-icon">--%>
<%--                        <i class="fas fa-calendar-alt"></i>--%>
<%--                    </div>--%>
<%--                    <input type="date" id="startDate" name="startDate"--%>
<%--                           value="${project.startDate}">--%>
<%--                </div>--%>
<%--                <div class="form-group">--%>
<%--                    <label for="endDate">--%>
<%--                        <i class="fas fa-calendar-check"></i> 结束日期--%>
<%--                    </label>--%>
<%--                    <div class="input-icon">--%>
<%--                        <i class="fas fa-calendar-check"></i>--%>
<%--                    </div>--%>
<%--                    <input type="date" id="endDate" name="endDate"--%>
<%--                           value="${project.endDate}">--%>
<%--                </div>--%>
<%--            </div>--%>

<%--            <div class="form-row">--%>
<%--                <div class="form-group">--%>
<%--                    <label for="projectManager">--%>
<%--                        <i class="fas fa-user-tie"></i> 项目经理--%>
<%--                    </label>--%>
<%--                    <div class="input-icon">--%>
<%--                        <i class="fas fa-user-tie"></i>--%>
<%--                    </div>--%>
<%--                    <input type="text" id="projectManager" name="projectManager"--%>
<%--                           value="${project.projectManager}"--%>
<%--                           placeholder="输入项目经理姓名">--%>
<%--                </div>--%>
<%--                <div class="form-group">--%>
<%--                    <label for="managerPhone">--%>
<%--                        <i class="fas fa-phone-alt"></i> 联系电话--%>
<%--                    </label>--%>
<%--                    <div class="input-icon">--%>
<%--                        <i class="fas fa-phone-alt"></i>--%>
<%--                    </div>--%>
<%--                    <input type="tel" id="managerPhone" name="managerPhone"--%>
<%--                           value="${project.managerPhone}"--%>
<%--                           placeholder="输入联系电话">--%>
<%--                </div>--%>
<%--            </div>--%>

<%--            <div class="form-group">--%>
<%--                <label for="status">--%>
<%--                    <i class="fas fa-toggle-on"></i> 项目状态--%>
<%--                </label>--%>
<%--                <div class="input-icon">--%>
<%--                    <i class="fas fa-toggle-on"></i>--%>
<%--                </div>--%>
<%--                <select id="status" name="status" class="form-control">--%>
<%--                    <option value="1" ${project.status == 1 ? 'selected' : ''}>进行中</option>--%>
<%--                    <option value="2" ${project.status == 2 ? 'selected' : ''}>已完成</option>--%>
<%--                    <option value="3" ${project.status == 3 ? 'selected' : ''}>已暂停</option>--%>
<%--                </select>--%>
<%--            </div>--%>

<%--            <div class="btn-group">--%>
<%--                <button type="submit" class="btn">--%>
<%--                    <i class="fas fa-save"></i> 保存修改--%>
<%--                </button>--%>
<%--                <a href="${pageContext.request.contextPath}/project/list" class="btn btn-secondary">--%>
<%--                    <i class="fas fa-times"></i> 取消--%>
<%--                </a>--%>
<%--            </div>--%>
<%--        </form>--%>
<%--    </div>--%>
<%--</div>--%>

<%--<script>--%>
<%--    // 表单验证--%>
<%--    document.querySelector('form').addEventListener('submit', function(e) {--%>
<%--        const projectName = document.getElementById('projectName').value.trim();--%>
<%--        const projectType = document.getElementById('projectType').value;--%>

<%--        if (!projectName) {--%>
<%--            alert('请输入项目名称');--%>
<%--            e.preventDefault();--%>
<%--            return;--%>
<%--        }--%>

<%--        if (!projectType) {--%>
<%--            alert('请选择项目类型');--%>
<%--            e.preventDefault();--%>
<%--            return;--%>
<%--        }--%>

<%--        // 验证日期--%>
<%--        const startDate = document.getElementById('startDate').value;--%>
<%--        const endDate = document.getElementById('endDate').value;--%>

<%--        if (startDate && endDate && startDate > endDate) {--%>
<%--            alert('开始日期不能晚于结束日期');--%>
<%--            e.preventDefault();--%>
<%--            return;--%>
<%--        }--%>
<%--    });--%>
<%--</script>--%>

<%--<!-- Font Awesome 图标库 -->--%>
<%--<script src="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/js/all.min.js"></script>--%>
<%--</body>--%>
<%--</html>--%>