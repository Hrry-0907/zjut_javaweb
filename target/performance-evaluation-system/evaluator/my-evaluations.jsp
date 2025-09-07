<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>我的评价记录 - 政府采购信息化项目绩效评价系统</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Microsoft YaHei', Arial, sans-serif;
            background-color: #f5f7fa;
        }
        
        .header {
            background: linear-gradient(135deg, #1e3a8a 0%, #1e40af 100%);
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
            max-width: 1200px;
            margin: 20px auto;
            padding: 0 20px;
        }
        
        .breadcrumb {
            margin-bottom: 20px;
            color: #6b7280;
        }
        
        .breadcrumb a {
            color: #1e40af;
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
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        
        .page-header h2 {
            color: #1e40af;
            margin: 0;
            font-size: 24px;
            font-weight: bold;
        }
        
        .content-card {
            background: white;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            overflow: hidden;
        }
        
        .table {
            width: 100%;
            border-collapse: collapse;
        }
        
        .table th,
        .table td {
            padding: 12px;
            text-align: left;
            border-bottom: 1px solid #eee;
        }
        
        .table th {
            background: #f8f9fa;
            font-weight: 600;
            color: #333;
        }
        
        .table tr:hover {
            background: #f8f9fa;
        }
        
        .level-badge {
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: bold;
        }
        
        .level-excellent {
            background: #d1fae5;
            color: #065f46;
        }
        
        .level-good {
            background: #dbeafe;
            color: #1e40af;
        }
        
        .level-average {
            background: #fef3c7;
            color: #92400e;
        }
        
        .level-poor {
            background: #fee2e2;
            color: #991b1b;
        }
        
        .btn {
            background: linear-gradient(135deg, #1e40af 0%, #1e3a8a 100%);
            color: white;
            padding: 8px 16px;
            border: none;
            border-radius: 5px;
            text-decoration: none;
            display: inline-block;
            transition: transform 0.2s;
            cursor: pointer;
            font-size: 14px;
            margin: 0 2px;
        }
        
        .btn:hover {
            transform: translateY(-2px);
        }
        
        .btn-small {
            padding: 5px 10px;
            font-size: 12px;
        }
        
        .empty-state {
            text-align: center;
            padding: 60px 20px;
            color: #6b7280;
        }
        
        .empty-state i {
            font-size: 48px;
            margin-bottom: 20px;
            color: #d1d5db;
        }
        
        .empty-state h3 {
            margin-bottom: 10px;
            color: #374151;
        }
        
        .stats-cards {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
            margin-bottom: 20px;
        }
        
        .stat-card {
            background: white;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            text-align: center;
        }
        
        .stat-number {
            font-size: 32px;
            font-weight: bold;
            color: #1e40af;
            margin-bottom: 5px;
        }
        
        .stat-label {
            color: #6b7280;
            font-size: 14px;
        }
        
        .task-name-link {
            color: #1e40af;
            text-decoration: none;
            font-weight: 500;
        }
        
        .task-name-link:hover {
            text-decoration: underline;
        }
        
        .score-display {
            font-weight: bold;
            color: #1e40af;
        }
    </style>
</head>
<body>
    <div class="header">
        <h1>政府采购信息化项目绩效评价系统</h1>
        <div class="user-info">
            <span>欢迎，${sessionScope.currentUser.realName}（评价方用户）</span>
            <a href="${pageContext.request.contextPath}/login?action=logout" class="logout-btn">退出登录</a>
        </div>
    </div>
    
    <div class="container">
        <div class="breadcrumb">
            <a href="${pageContext.request.contextPath}/dashboard">首页</a> > 我的评价记录
        </div>
        
        <div class="page-header">
            <h2>我的评价记录</h2>
        </div>
        
        <!-- 错误提示 -->
        <c:if test="${not empty error}">
            <div class="alert alert-error" style="background: #fef2f2; border: 1px solid #fecaca; color: #dc2626; padding: 12px; border-radius: 6px; margin-bottom: 20px;">
                <strong>错误：</strong>${error}
            </div>
        </c:if>
        
        <!-- 统计卡片 -->
        <div class="stats-cards">
            <div class="stat-card">
                <div class="stat-number">${myRecords.size()}</div>
                <div class="stat-label">已完成评价</div>
            </div>
            <div class="stat-card">
                <div class="stat-number">
                    <c:set var="thisMonth" value="0"/>
                    <c:forEach var="record" items="${myRecords}">
                        <fmt:formatDate value="${record.createTime}" pattern="yyyy-MM" var="recordMonth"/>
                        <jsp:useBean id="now" class="java.util.Date"/>
                        <fmt:formatDate value="${now}" pattern="yyyy-MM" var="currentMonth"/>
                        <c:if test="${recordMonth == currentMonth}">
                            <c:set var="thisMonth" value="${thisMonth + 1}"/>
                        </c:if>
                    </c:forEach>
                    ${thisMonth}
                </div>
                <div class="stat-label">本月完成</div>
            </div>
            <div class="stat-card">
                <div class="stat-number">
                    <c:choose>
                        <c:when test="${myRecords.size() > 0}">
                            <c:set var="totalScore" value="0"/>
                            <c:forEach var="record" items="${myRecords}">
                                <c:set var="totalScore" value="${totalScore + record.totalScore}"/>
                            </c:forEach>
                            <fmt:formatNumber value="${totalScore / myRecords.size()}" pattern="#.#"/>
                        </c:when>
                        <c:otherwise>0</c:otherwise>
                    </c:choose>
                </div>
                <div class="stat-label">平均得分</div>
            </div>
            <div class="stat-card">
                <div class="stat-number">
                    <c:set var="excellentCount" value="0"/>
                    <c:forEach var="record" items="${myRecords}">
                        <c:if test="${record.evaluationLevel == '优秀'}">
                            <c:set var="excellentCount" value="${excellentCount + 1}"/>
                        </c:if>
                    </c:forEach>
                    ${excellentCount}
                </div>
                <div class="stat-label">优秀评价</div>
            </div>
        </div>
        
        <div class="content-card">
            <c:choose>
                <c:when test="${empty myRecords}">
                    <div class="empty-state">
                        <i>📋</i>
                        <h3>暂无评价记录</h3>
                        <p>您还没有完成任何评价任务</p>
                        <a href="${pageContext.request.contextPath}/evaluator/tasks" class="btn" style="margin-top: 20px;">
                            查看待评价任务
                        </a>
                    </div>
                </c:when>
                <c:otherwise>
                    <table class="table">
                        <thead>
                            <tr>
                                <th>任务ID</th>
                                <th>项目ID</th>
                                <th>总分</th>
                                <th>评价等级</th>
                                <th>评价时间</th>
                                <th>操作</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="record" items="${myRecords}">
                                <tr>
                                    <td>
                                        <a href="${pageContext.request.contextPath}/evaluator/task-detail?id=${record.taskId}" 
                                           class="task-name-link">任务 #${record.taskId}</a>
                                    </td>
                                    <td>项目 #${record.taskId}</td>
                                    <td>
                                        <span class="score-display">
                                            <fmt:formatNumber value="${record.totalScore}" pattern="#.##"/>分
                                        </span>
                                    </td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${record.evaluationLevel == '优秀'}">
                                                <span class="level-badge level-excellent">优秀</span>
                                            </c:when>
                                            <c:when test="${record.evaluationLevel == '良好'}">
                                                <span class="level-badge level-good">良好</span>
                                            </c:when>
                                            <c:when test="${record.evaluationLevel == '一般'}">
                                                <span class="level-badge level-average">一般</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="level-badge level-poor">${record.evaluationLevel}</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>
                                        <fmt:formatDate value="${record.createTime}" pattern="yyyy-MM-dd HH:mm"/>
                                    </td>
                                    <td>
                                        <button class="btn btn-small" onclick="showEvaluationDetail(${record.id})">
                                            查看详情
                                        </button>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
    
    <!-- 评价详情模态框 -->
    <div id="evaluationModal" style="display: none; position: fixed; top: 0; left: 0; width: 100%; height: 100%; background: rgba(0,0,0,0.5); z-index: 1000;">
        <div style="position: absolute; top: 50%; left: 50%; transform: translate(-50%, -50%); background: white; border-radius: 10px; padding: 30px; max-width: 600px; width: 90%; max-height: 80%; overflow-y: auto;">
            <h3 style="color: #1e40af; margin-bottom: 20px;">评价详情</h3>
            <div id="evaluationContent">
                <!-- 评价详情内容将通过JavaScript动态加载 -->
            </div>
            <div style="text-align: center; margin-top: 20px;">
                <button class="btn" onclick="closeEvaluationModal()">关闭</button>
            </div>
        </div>
    </div>
    
    <script>
        function showEvaluationDetail(recordId) {
            // 这里可以通过AJAX加载评价详情
            // 暂时显示一个简单的提示
            document.getElementById('evaluationContent').innerHTML = 
                '<p>评价记录ID: ' + recordId + '</p>' +
                '<p>详细的评价内容将在后续版本中实现。</p>';
            document.getElementById('evaluationModal').style.display = 'block';
        }
        
        function closeEvaluationModal() {
            document.getElementById('evaluationModal').style.display = 'none';
        }
        
        // 点击模态框外部关闭
        document.getElementById('evaluationModal').addEventListener('click', function(e) {
            if (e.target === this) {
                closeEvaluationModal();
            }
        });
    </script>
</body>
</html> 