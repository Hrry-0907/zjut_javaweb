<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>项目详情 - 政府采购信息化项目绩效评价系统</title>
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
            max-width: 900px;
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

        .project-header {
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            margin-bottom: 20px;
            text-align: center;
        }

        .project-header h2 {
            color: #333;
            margin-bottom: 10px;
            font-size: 24px;
        }

        .project-code {
            color: #666;
            font-size: 16px;
            margin-bottom: 15px;
        }

        .project-type-badge {
            padding: 6px 12px;
            border-radius: 6px;
            font-size: 14px;
            font-weight: 500;
            display: inline-block;
        }

        .type-system {
            background: #e3f2fd;
            color: #1976d2;
        }

        .type-application {
            background: #f3e5f5;
            color: #7b1fa2;
        }

        .type-infrastructure {
            background: #e8f5e8;
            color: #388e3c;
        }

        .type-other {
            background: #fff3e0;
            color: #f57c00;
        }

        .project-details {
            background: white;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            overflow: hidden;
        }

        .detail-section {
            padding: 25px 30px;
            border-bottom: 1px solid #eee;
        }

        .detail-section:last-child {
            border-bottom: none;
        }

        .section-title {
            color: #333;
            font-size: 18px;
            font-weight: 600;
            margin-bottom: 15px;
            display: flex;
            align-items: center;
        }

        .section-title::before {
            content: '';
            width: 4px;
            height: 20px;
            background: linear-gradient(135deg, #87ceeb 0%, #4682b4 100%);
            margin-right: 10px;
            border-radius: 2px;
        }

        .detail-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
        }

        .detail-item {
            display: flex;
            flex-direction: column;
        }

        .detail-label {
            color: #666;
            font-size: 14px;
            margin-bottom: 5px;
            font-weight: 500;
        }

        .detail-value {
            color: #333;
            font-size: 16px;
            word-break: break-word;
        }

        .detail-value.empty {
            color: #999;
            font-style: italic;
        }

        .status-active {
            color: #28a745;
            font-weight: bold;
        }

        .status-inactive {
            color: #dc3545;
            font-weight: bold;
        }

        .budget-amount {
            font-weight: 600;
            color: #2e7d32;
            font-size: 18px;
        }

        .description-text {
            line-height: 1.6;
            color: #555;
            background: #f8f9fa;
            padding: 15px;
            border-radius: 5px;
            border-left: 4px solid #87ceeb;
        }

        .btn {
            background: linear-gradient(135deg, #87ceeb 0%, #4682b4 100%);
            color: white;
            padding: 10px 20px;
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

        .meta-info {
            background: #f8f9fa;
            padding: 15px;
            border-radius: 5px;
            margin-top: 20px;
        }

        .meta-info .detail-grid {
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 15px;
        }

        .meta-info .detail-label {
            font-size: 12px;
            color: #888;
        }

        .meta-info .detail-value {
            font-size: 14px;
            color: #666;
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
            <a href="${pageContext.request.contextPath}/project/list">项目管理</a> > 项目详情
        </div>

        <div class="project-header">
            <h2>${project.projectName}</h2>
            <div class="project-code">项目编号：${project.projectCode}</div>
            <c:choose>
                <c:when test="${project.projectType == '系统开发'}">
                    <span class="project-type-badge type-system">系统开发</span>
                </c:when>
                <c:when test="${project.projectType == '应用软件'}">
                    <span class="project-type-badge type-application">应用软件</span>
                </c:when>
                <c:when test="${project.projectType == '基础设施'}">
                    <span class="project-type-badge type-infrastructure">基础设施</span>
                </c:when>
                <c:otherwise>
                    <span class="project-type-badge type-other">${project.projectType}</span>
                </c:otherwise>
            </c:choose>
        </div>

        <div class="project-details">
            <!-- 基本信息 -->
            <div class="detail-section">
                <div class="section-title">基本信息</div>
                <div class="detail-grid">
                    <div class="detail-item">
                        <div class="detail-label">所属部门</div>
                        <div class="detail-value ${project.departmentName == null ? 'empty' : ''}">
                            ${project.departmentName != null ? project.departmentName : '未指定'}
                        </div>
                    </div>
                    <div class="detail-item">
                        <div class="detail-label">项目状态</div>
                        <div class="detail-value">
                            <c:choose>
                                <c:when test="${project.status == 1}">
                                    <span class="status-active">进行中</span>
                                </c:when>
                                <c:when test="${project.status == 2}">
                                    <span class="status-active">已完成</span>
                                </c:when>
                                <c:when test="${project.status == 3}">
                                    <span class="status-inactive">已暂停</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="status-inactive">未知</span>
                                </c:otherwise>
                            </c:choose>
                        </div>
                    </div>
                    <div class="detail-item">
                        <div class="detail-label">预算金额</div>
                        <div class="detail-value">
                            <c:if test="${project.budget != null}">
                                <span class="budget-amount">
                                    <fmt:formatNumber value="${project.budget}" pattern="#,##0.00"/>万元
                                </span>
                            </c:if>
                            <c:if test="${project.budget == null}">
                                <span class="empty">未设定</span>
                            </c:if>
                        </div>
                    </div>
                </div>
            </div>

            <!-- 项目时间 -->
            <div class="detail-section">
                <div class="section-title">项目时间</div>
                <div class="detail-grid">
                    <div class="detail-item">
                        <div class="detail-label">开始日期</div>
                        <div class="detail-value ${project.startDate == null ? 'empty' : ''}">
                            ${project.startDate != null ? project.startDate : '未设定'}
                        </div>
                    </div>
                    <div class="detail-item">
                        <div class="detail-label">结束日期</div>
                        <div class="detail-value ${project.endDate == null ? 'empty' : ''}">
                            ${project.endDate != null ? project.endDate : '未设定'}
                        </div>
                    </div>
                </div>
            </div>

            <!-- 项目负责人 -->
            <div class="detail-section">
                <div class="section-title">项目负责人</div>
                <div class="detail-grid">
                    <div class="detail-item">
                        <div class="detail-label">项目经理</div>
                        <div class="detail-value ${project.projectManager == null ? 'empty' : ''}">
                            ${project.projectManager != null ? project.projectManager : '未指定'}
                        </div>
                    </div>
                    <div class="detail-item">
                        <div class="detail-label">联系电话</div>
                        <div class="detail-value ${project.managerPhone == null ? 'empty' : ''}">
                            ${project.managerPhone != null ? project.managerPhone : '未填写'}
                        </div>
                    </div>
                </div>
            </div>

            <!-- 项目描述 -->
            <c:if test="${not empty project.description}">
                <div class="detail-section">
                    <div class="section-title">项目描述</div>
                    <div class="description-text">
                        ${project.description}
                    </div>
                </div>
            </c:if>

            <!-- 元数据信息 -->
            <div class="detail-section">
                <div class="section-title">系统信息</div>
                <div class="meta-info">
                    <div class="detail-grid">
                        <div class="detail-item">
                            <div class="detail-label">创建时间</div>
                            <div class="detail-value">
                                <fmt:formatDate value="${project.createTime}" pattern="yyyy-MM-dd HH:mm:ss"/>
                            </div>
                        </div>
                        <div class="detail-item">
                            <div class="detail-label">最后更新</div>
                            <div class="detail-value">
                                <c:if test="${project.updateTime != null}">
                                    <fmt:formatDate value="${project.updateTime}" pattern="yyyy-MM-dd HH:mm:ss"/>
                                </c:if>
                                <c:if test="${project.updateTime == null}">
                                    <fmt:formatDate value="${project.createTime}" pattern="yyyy-MM-dd HH:mm:ss"/>
                                </c:if>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="btn-group">
            <a href="${pageContext.request.contextPath}/project/edit?id=${project.id}" class="btn">编辑项目</a>
            <a href="${pageContext.request.contextPath}/project/list" class="btn btn-secondary">返回列表</a>
        </div>
    </div>
</body>
</html>
