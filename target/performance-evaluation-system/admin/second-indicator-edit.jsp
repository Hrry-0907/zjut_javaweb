<%--<%@ page contentType="text/html;charset=UTF-8" language="java" %>--%>
<%--<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>--%>
<%--<!DOCTYPE html>--%>
<%--<html lang="zh-CN">--%>
<%--<head>--%>
<%--    <meta charset="UTF-8">--%>
<%--    <meta name="viewport" content="width=device-width, initial-scale=1.0">--%>
<%--    <title>编辑二级指标 - 政府采购信息化项目绩效评价系统</title>--%>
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
<%--        .form-container {--%>
<%--            background: white;--%>
<%--            padding: 30px;--%>
<%--            border-radius: 10px;--%>
<%--            box-shadow: 0 2px 10px rgba(0,0,0,0.1);--%>
<%--        }--%>
<%--        --%>
<%--        .form-container h2 {--%>
<%--            color: #333;--%>
<%--            margin-bottom: 20px;--%>
<%--            padding-bottom: 10px;--%>
<%--            border-bottom: 2px solid #1e40af;--%>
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
<%--        .form-group textarea,--%>
<%--        .form-group select {--%>
<%--            width: 100%;--%>
<%--            padding: 10px;--%>
<%--            border: 1px solid #ddd;--%>
<%--            border-radius: 5px;--%>
<%--            font-size: 14px;--%>
<%--        }--%>
<%--        --%>
<%--        .form-group input:focus,--%>
<%--        .form-group textarea:focus,--%>
<%--        .form-group select:focus {--%>
<%--            outline: none;--%>
<%--            border-color: #1e40af;--%>
<%--        }--%>
<%--        --%>
<%--        .form-group textarea {--%>
<%--            height: 80px;--%>
<%--            resize: vertical;--%>
<%--        }--%>
<%--        --%>
<%--        .form-group input[readonly] {--%>
<%--            background-color: #f9fafb;--%>
<%--            color: #6b7280;--%>
<%--        }--%>
<%--        --%>
<%--        .form-row {--%>
<%--            display: flex;--%>
<%--            gap: 20px;--%>
<%--        }--%>
<%--        --%>
<%--        .form-row .form-group {--%>
<%--            flex: 1;--%>
<%--        }--%>
<%--        --%>
<%--        .btn-group {--%>
<%--            display: flex;--%>
<%--            gap: 10px;--%>
<%--            justify-content: flex-end;--%>
<%--            margin-top: 30px;--%>
<%--        }--%>
<%--        --%>
<%--        .btn {--%>
<%--            background: linear-gradient(135deg, #1e40af 0%, #1e3a8a 100%);--%>
<%--            color: white;--%>
<%--            padding: 12px 30px;--%>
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
<%--            background: #6b7280;--%>
<%--        }--%>
<%--        --%>
<%--        .error-message {--%>
<%--            background: #fef2f2;--%>
<%--            color: #dc2626;--%>
<%--            padding: 10px;--%>
<%--            border-radius: 5px;--%>
<%--            margin-bottom: 20px;--%>
<%--            border: 1px solid #fecaca;--%>
<%--        }--%>
<%--        --%>
<%--        .help-text {--%>
<%--            font-size: 12px;--%>
<%--            color: #6b7280;--%>
<%--            margin-top: 5px;--%>
<%--        }--%>
<%--        --%>
<%--        .required {--%>
<%--            color: #dc2626;--%>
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
<%--            <a href="${pageContext.request.contextPath}/indicator/list">指标体系管理</a> > --%>
<%--            编辑二级指标--%>
<%--        </div>--%>
<%--        --%>
<%--        <div class="form-container">--%>
<%--            <h2>编辑二级指标</h2>--%>
<%--            --%>
<%--            <c:if test="${not empty error}">--%>
<%--                <div class="error-message">--%>
<%--                    ${error}--%>
<%--                </div>--%>
<%--            </c:if>--%>
<%--            --%>
<%--            <form action="${pageContext.request.contextPath}/indicator/second/edit" method="post">--%>
<%--                <input type="hidden" name="id" value="${indicator.id}">--%>
<%--                --%>
<%--                <div class="form-group">--%>
<%--                    <label for="indicatorCode">指标编号</label>--%>
<%--                    <input type="text" id="indicatorCode" name="indicatorCode" --%>
<%--                           value="${indicator.indicatorCode}" readonly>--%>
<%--                    <div class="help-text">指标编号不可修改</div>--%>
<%--                </div>--%>
<%--                --%>
<%--                <div class="form-group">--%>
<%--                    <label for="indicatorName">指标名称 <span class="required">*</span></label>--%>
<%--                    <input type="text" id="indicatorName" name="indicatorName" --%>
<%--                           value="${indicator.indicatorName}" required maxlength="100"--%>
<%--                           placeholder="请输入指标名称">--%>
<%--                </div>--%>
<%--                --%>
<%--                <div class="form-group">--%>
<%--                    <label for="firstIndicatorId">所属一级指标 <span class="required">*</span></label>--%>
<%--                    <select id="firstIndicatorId" name="firstIndicatorId" required>--%>
<%--                        <option value="">请选择一级指标</option>--%>
<%--                        <c:forEach var="firstIndicator" items="${firstIndicators}">--%>
<%--                            <option value="${firstIndicator.id}" --%>
<%--                                    ${indicator.firstIndicatorId == firstIndicator.id ? 'selected' : ''}>--%>
<%--                                ${firstIndicator.indicatorCode} - ${firstIndicator.indicatorName}--%>
<%--                            </option>--%>
<%--                        </c:forEach>--%>
<%--                    </select>--%>
<%--                </div>--%>
<%--                --%>
<%--                <div class="form-group">--%>
<%--                    <label for="description">指标描述</label>--%>
<%--                    <textarea id="description" name="description" maxlength="500"--%>
<%--                              placeholder="请输入指标的详细描述">${indicator.description}</textarea>--%>
<%--                    <div class="help-text">详细描述该指标的评价内容和标准</div>--%>
<%--                </div>--%>
<%--                --%>
<%--                <div class="form-row">--%>
<%--                    <div class="form-group">--%>
<%--                        <label for="weight">权重 (%)</label>--%>
<%--                        <input type="number" id="weight" name="weight" --%>
<%--                               value="${indicator.weight}" min="0" max="100" step="0.01"--%>
<%--                               placeholder="0.00">--%>
<%--                        <div class="help-text">该指标在一级指标中的权重百分比</div>--%>
<%--                    </div>--%>
<%--                    --%>
<%--                    <div class="form-group">--%>
<%--                        <label for="maxScore">满分</label>--%>
<%--                        <input type="number" id="maxScore" name="maxScore" --%>
<%--                               value="${indicator.maxScore}" min="0" max="100" step="0.01"--%>
<%--                               placeholder="100.00">--%>
<%--                        <div class="help-text">该指标的满分分值</div>--%>
<%--                    </div>--%>
<%--                </div>--%>
<%--                --%>
<%--                <div class="form-row">--%>
<%--                    <div class="form-group">--%>
<%--                        <label for="sortOrder">排序</label>--%>
<%--                        <input type="number" id="sortOrder" name="sortOrder" --%>
<%--                               value="${indicator.sortOrder}" min="0" max="999"--%>
<%--                               placeholder="0">--%>
<%--                        <div class="help-text">数字越小排序越靠前</div>--%>
<%--                    </div>--%>
<%--                    --%>
<%--                    <div class="form-group">--%>
<%--                        <label for="status">状态</label>--%>
<%--                        <select id="status" name="status">--%>
<%--                            <option value="1" ${indicator.status == 1 ? 'selected' : ''}>启用</option>--%>
<%--                            <option value="0" ${indicator.status == 0 ? 'selected' : ''}>禁用</option>--%>
<%--                        </select>--%>
<%--                    </div>--%>
<%--                </div>--%>
<%--                --%>
<%--                <div class="btn-group">--%>
<%--                    <a href="${pageContext.request.contextPath}/indicator/list" class="btn btn-secondary">取消</a>--%>
<%--                    <button type="submit" class="btn">保存修改</button>--%>
<%--                </div>--%>
<%--            </form>--%>
<%--        </div>--%>
<%--    </div>--%>
<%--    --%>
<%--    <script>--%>
<%--        // 表单验证--%>
<%--        document.querySelector('form').addEventListener('submit', function(e) {--%>
<%--            const indicatorName = document.getElementById('indicatorName').value.trim();--%>
<%--            const firstIndicatorId = document.getElementById('firstIndicatorId').value;--%>
<%--            --%>
<%--            if (!indicatorName) {--%>
<%--                alert('请输入指标名称');--%>
<%--                e.preventDefault();--%>
<%--                return;--%>
<%--            }--%>
<%--            --%>
<%--            if (!firstIndicatorId) {--%>
<%--                alert('请选择所属一级指标');--%>
<%--                e.preventDefault();--%>
<%--                return;--%>
<%--            }--%>
<%--        });--%>
<%--    </script>--%>
<%--</body>--%>
<%--</html>--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ tag极 prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>编辑二级指标 - 政府采购信息化项目绩效评价系统</title>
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
            box-shadow: 0 2极 4px rgba(0,0,0,0.1);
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

        .form-container {
            background: white;
            padding: 35px;
            border-radius: 10px;
            box-shadow: 0 5px 20px rgba(230, 126, 34, 0.15);
        }

        .form-container h2 {
            color: #d35400;
            margin-bottom: 25px;
            text-align: center;
            font-size: 24px;
            position: relative;
            padding-bottom: 15px;
        }

        .form-container h2::after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 50%;
            transform: translateX(-50%);
            width: 100px;
            height: 4px;
            background: linear-gradient(135deg, #e67e22 0%, #d35400 100%);
            border-radius: 2px;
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
        .form-group textarea,
        .form-group select {
            width: 100%;
            padding: 14px 15px 14px 45px;
            border: 1px solid #e0e0e0;
            border-radius: 8px;
            font-size: 15px;
            transition: all 0.3s;
        }

        .form-group input:focus,
        .form-group textarea:focus,
        .form-group select:focus {
            outline: none;
            border-color: #e67e22;
            box-shadow: 0 0 0 3px rgba(230, 126, 34, 0.15);
        }

        .form-group textarea {
            height: 100px;
            resize: vertical;
        }

        .form-group input[readonly] {
            background-color: #fffaf0;
            color: #7f8c8d;
            cursor: not-allowed;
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

        .form-row .form-group {
            flex: 1;
        }

        .btn-group {
            display: flex;
            gap: 15px;
            justify-content: flex-end;
            margin-top: 30px;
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

        .help-text {
            font-size: 13px;
            color: #7f8c8d;
            margin-top: 8px;
            padding-left: 28px;
        }

        .required {
            color: #e74c3c;
            margin-left: 5px;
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
        <a href="${pageContext.request.contextPath}/indicator/list">指标体系管理</a> >
        编辑二级指标
    </div>

    <div class="form-container">
        <h2>编辑二级指标</h2>

        <c:if test="${not empty error}">
            <div class="error-message">
                <i class="fas fa-exclamation-triangle"></i> ${error}
            </div>
        </c:if>

        <form action="${pageContext.request.contextPath}/indicator/second/edit" method="post">
            <input type="hidden" name="id" value="${indicator.id}">

            <div class="form-group">
                <label for="indicatorCode">
                    <i class="fas fa-hashtag"></i> 指标编号
                </label>
                <div class="input-icon">
                    <i class="fas fa-hashtag"></i>
                </div>
                <input type="text" id="indicatorCode" name="indicatorCode"
                       value="${indicator.indicatorCode}" readonly>
                <div class="help-text">指标编号创建后不可修改</div>
            </div>

            <div class极.form-group">
            <label for="indicatorName">
                <i class="fas fa-signature"></i> 指标名称 <span class="required">*</span>
            </label>
            <div class="input-icon">
                <i class="fas fa-signature"></i>
            </div>
            <input type="text" id="indicatorName" name="indicatorName"
                   value="${indicator.indicatorName}" required maxlength="100"
                   placeholder="输入指标名称">
    </div>

    <div class="form-group">
        <label for="firstIndicatorId">
            <i class="fas fa-layer-group"></i> 所属一级指标 <span class="required">*</span>
        </label>
        <div class="input-icon">
            <i class="fas fa-layer-group"></i>
        </div>
        <select id="firstIndicatorId" name="firstIndicatorId" required>
            <option value="">请选择一级指标</option>
            <c:forEach var="firstIndicator" items="${firstIndicators}">
                <option value="${firstIndicator.id}"
                    ${indicator.firstIndicatorId == firstIndicator.id ? 'selected' : ''}>
                        ${firstIndicator.indicatorCode} - ${firstIndicator.indicatorName}
                </option>
            </c:forEach>
        </select>
    </div>

    <div class="form-group">
        <label for="description">
            <i class="fas fa-align-left"></i> 指标描述
        </label>
        <div class="input-icon">
            <i class="fas fa-align-left"></i>
        </div>
        <textarea id="description" name="description" maxlength="500"
                  placeholder="输入指标的详细描述和评价标准">${indicator.description}</textarea>
        <div class="help-text">详细描述该指标的评价内容和标准（最多500字）</div>
    </div>

    <div class="form-row">
        <div class="form-group">
            <label for="weight">
                <i class="fas fa-weight-hanging"></i> 权重 (%)
            </label>
            <div class="input-icon">
                <i class="fas fa-weight-hanging"></i>
            </div>
            <input type="number" id="weight" name="weight"
                   value="${indicator.weight}" min="0" max="100" step="0.01"
                   placeholder="0.00">
            <div class="help-text">该指标在一级指标中的权重百分比</极
            </div>

            <div class="form-group">
                <label for="maxScore">
                    <i class="fas fa-star"></i> 满分
                </label>
                <div class="input-icon">
                    <i class="fas fa-star"></i>
                </div>
                <input type="number" id="maxScore" name="maxScore"
                       value="${indicator.maxScore}" min="0" max="100" step="0.01"
                       placeholder="100.00">
                <div class="help-text">该指标的满分分值</div>
            </div>
        </div>

        <div class="form-row">
            <div class="form-group">
                <label for="sortOrder">
                    <i class="fas fa-sort-amount-down"></i> 排序
                </label>
                <div class="input-icon">
                    <i class="fas fa-sort-amount-down"></i>
                </div>
                <input type="number" id="sortOrder" name="sortOrder"
                       value="${indicator.sortOrder}" min="0" max="999"
                       placeholder="0">
                <div class="help-text">数字越小排序越靠前</div>
            </div>

            <div class="form-group">
                <label for="status">
                    <i class="fas fa-toggle-on"></i> 状态
                </label>
                <div class="input-icon">
                    <i class="fas fa-toggle-on"></i>
                </div>
                <select id="status" name="status" class="form-control">
                    <option value="1" ${indicator.status == 1 ? 'selected' : ''}>启用</option>
                    <option value="0" ${indicator.status == 0 ? 'selected' : ''}>禁用</option>
                </select>
            </div>
        </div>

        <div class="btn-group">
            <a href="${pageContext.request.contextPath}/indicator/list" class="btn btn-secondary">
                <i class="fas fa-times"></i> 取消
            </a>
            <button type="submit" class="btn">
                <i class="fas fa-save"></i> 保存修改
            </button>
        </div>
        </form>
    </div>
</div>

<script>
    // 表单验证
    document.querySelector('form').addEventListener('submit', function(e) {
        const indicatorName = document.getElementById('indicatorName').value.trim();
        const firstIndicatorId = document.getElementById('firstIndicatorId').value;

        if (!indicatorName) {
            alert('请输入指标名称');
            e.preventDefault();
            return;
        }

        if (!firstIndicatorId) {
            alert('请选择所属一级指标');
            e.preventDefault();
            return;
        }
    });
</script>

<!-- Font Awesome 图标库 -->
<script src="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/js/all.min.js"></script>
</body>
</html>