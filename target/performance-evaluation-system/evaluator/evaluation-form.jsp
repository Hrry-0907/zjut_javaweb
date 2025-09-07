<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>项目评价 - 政府采购信息化项目绩效评价系统</title>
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
            max-width: 1000px;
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
        }
        
        .page-header h2 {
            color: #1e40af;
            margin: 0 0 10px 0;
            font-size: 24px;
            font-weight: bold;
        }
        
        .task-info {
            color: #6b7280;
            font-size: 14px;
        }
        
        .evaluation-form {
            background: white;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            overflow: hidden;
        }
        
        .form-section {
            border-bottom: 1px solid #e9ecef;
        }
        
        .form-section:last-child {
            border-bottom: none;
        }
        
        .section-header {
            background: #f8f9fa;
            padding: 15px 20px;
            border-bottom: 1px solid #e9ecef;
        }
        
        .section-header h3 {
            color: #1e40af;
            margin: 0;
            font-size: 18px;
        }
        
        .section-body {
            padding: 20px;
        }
        
        .indicator-group {
            margin-bottom: 25px;
        }
        
        .indicator-group:last-child {
            margin-bottom: 0;
        }
        
        .indicator-title {
            font-weight: bold;
            color: #374151;
            margin-bottom: 10px;
            font-size: 16px;
        }
        
        .indicator-desc {
            color: #6b7280;
            font-size: 14px;
            margin-bottom: 15px;
            line-height: 1.5;
        }
        
        .rating-group {
            display: flex;
            gap: 15px;
            margin-bottom: 15px;
            flex-wrap: wrap;
        }
        
        .rating-option {
            display: flex;
            align-items: center;
            gap: 5px;
        }
        
        .rating-option input[type="radio"] {
            margin: 0;
        }
        
        .rating-option label {
            color: #374151;
            cursor: pointer;
            font-size: 14px;
        }
        
        .comment-group {
            margin-top: 15px;
        }
        
        .comment-label {
            display: block;
            font-weight: bold;
            color: #374151;
            margin-bottom: 8px;
        }
        
        .comment-input {
            width: 100%;
            min-height: 80px;
            padding: 10px;
            border: 1px solid #d1d5db;
            border-radius: 5px;
            font-family: inherit;
            font-size: 14px;
            resize: vertical;
        }
        
        .comment-input:focus {
            outline: none;
            border-color: #1e40af;
            box-shadow: 0 0 0 3px rgba(30, 64, 175, 0.1);
        }
        
        .form-actions {
            padding: 20px;
            text-align: center;
            background: #f8f9fa;
        }
        
        .btn {
            background: linear-gradient(135deg, #1e40af 0%, #1e3a8a 100%);
            color: white;
            padding: 12px 24px;
            border: none;
            border-radius: 5px;
            text-decoration: none;
            display: inline-block;
            transition: transform 0.2s;
            cursor: pointer;
            margin: 0 10px;
            font-size: 16px;
        }
        
        .btn:hover {
            transform: translateY(-2px);
        }
        
        .btn-success {
            background: linear-gradient(135deg, #10b981 0%, #059669 100%);
        }
        
        .btn-secondary {
            background: linear-gradient(135deg, #6b7280 0%, #4b5563 100%);
        }
        
        .alert {
            padding: 15px;
            margin-bottom: 20px;
            border-radius: 5px;
        }
        
        .alert-error {
            background: #fee2e2;
            color: #991b1b;
            border: 1px solid #fca5a5;
        }
        
        .required {
            color: #dc2626;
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
            <a href="${pageContext.request.contextPath}/dashboard">首页</a> > 
            <a href="${pageContext.request.contextPath}/evaluator/tasks">评价任务</a> > 
            <a href="${pageContext.request.contextPath}/evaluator/task-detail?id=${task.id}">任务详情</a> > 
            项目评价
        </div>
        
        <div class="page-header">
            <h2>项目绩效评价</h2>
            <div class="task-info">
                任务名称：${task.taskName} | 项目ID：${task.projectId} | 
                开始时间：<fmt:formatDate value="${task.startTime}" pattern="yyyy-MM-dd HH:mm"/>
            </div>
        </div>
        
        <!-- 错误提示 -->
        <c:if test="${not empty error}">
            <div class="alert alert-error" style="background: #fef2f2; border: 1px solid #fecaca; color: #dc2626; padding: 12px; border-radius: 6px; margin-bottom: 20px;">
                <strong>错误：</strong>${error}
            </div>
        </c:if>
        
        <c:if test="${not empty param.error}">
            <div class="alert alert-error" style="background: #fef2f2; border: 1px solid #fecaca; color: #dc2626; padding: 12px; border-radius: 6px; margin-bottom: 20px;">
                <strong>错误：</strong>评价提交失败，请检查所有必填项是否已填写完整。
            </div>
        </c:if>
        
        <form action="${pageContext.request.contextPath}/evaluator/submit-evaluation" method="post" class="evaluation-form">
            <input type="hidden" name="taskId" value="${task.id}">
            
            <!-- 项目基本情况评价 -->
            <div class="form-section">
                <div class="section-header">
                    <h3>一、项目基本情况评价</h3>
                </div>
                <div class="section-body">
                    <div class="indicator-group">
                        <div class="indicator-title">1. 项目目标明确性 <span class="required">*</span></div>
                        <div class="indicator-desc">评价项目目标是否明确、具体、可衡量</div>
                        <div class="rating-group">
                            <div class="rating-option">
                                <input type="radio" id="goal_clarity_5" name="goal_clarity" value="5" required>
                                <label for="goal_clarity_5">优秀 (5分)</label>
                            </div>
                            <div class="rating-option">
                                <input type="radio" id="goal_clarity_4" name="goal_clarity" value="4">
                                <label for="goal_clarity_4">良好 (4分)</label>
                            </div>
                            <div class="rating-option">
                                <input type="radio" id="goal_clarity_3" name="goal_clarity" value="3">
                                <label for="goal_clarity_3">一般 (3分)</label>
                            </div>
                            <div class="rating-option">
                                <input type="radio" id="goal_clarity_2" name="goal_clarity" value="2">
                                <label for="goal_clarity_2">较差 (2分)</label>
                            </div>
                            <div class="rating-option">
                                <input type="radio" id="goal_clarity_1" name="goal_clarity" value="1">
                                <label for="goal_clarity_1">差 (1分)</label>
                            </div>
                        </div>
                        <div class="comment-group">
                            <label for="goal_clarity_comment" class="comment-label">评价说明：</label>
                            <textarea id="goal_clarity_comment" name="goal_clarity_comment" class="comment-input" 
                                      placeholder="请详细说明评价理由..."></textarea>
                        </div>
                    </div>
                    
                    <div class="indicator-group">
                        <div class="indicator-title">2. 项目需求分析充分性 <span class="required">*</span></div>
                        <div class="indicator-desc">评价项目前期需求调研和分析的充分程度</div>
                        <div class="rating-group">
                            <div class="rating-option">
                                <input type="radio" id="requirement_analysis_5" name="requirement_analysis" value="5" required>
                                <label for="requirement_analysis_5">优秀 (5分)</label>
                            </div>
                            <div class="rating-option">
                                <input type="radio" id="requirement_analysis_4" name="requirement_analysis" value="4">
                                <label for="requirement_analysis_4">良好 (4分)</label>
                            </div>
                            <div class="rating-option">
                                <input type="radio" id="requirement_analysis_3" name="requirement_analysis" value="3">
                                <label for="requirement_analysis_3">一般 (3分)</label>
                            </div>
                            <div class="rating-option">
                                <input type="radio" id="requirement_analysis_2" name="requirement_analysis" value="2">
                                <label for="requirement_analysis_2">较差 (2分)</label>
                            </div>
                            <div class="rating-option">
                                <input type="radio" id="requirement_analysis_1" name="requirement_analysis" value="1">
                                <label for="requirement_analysis_1">差 (1分)</label>
                            </div>
                        </div>
                        <div class="comment-group">
                            <label for="requirement_analysis_comment" class="comment-label">评价说明：</label>
                            <textarea id="requirement_analysis_comment" name="requirement_analysis_comment" class="comment-input" 
                                      placeholder="请详细说明评价理由..."></textarea>
                        </div>
                    </div>
                </div>
            </div>
            
            <!-- 项目实施过程评价 -->
            <div class="form-section">
                <div class="section-header">
                    <h3>二、项目实施过程评价</h3>
                </div>
                <div class="section-body">
                    <div class="indicator-group">
                        <div class="indicator-title">3. 项目管理规范性 <span class="required">*</span></div>
                        <div class="indicator-desc">评价项目管理制度、流程的规范程度</div>
                        <div class="rating-group">
                            <div class="rating-option">
                                <input type="radio" id="management_standard_5" name="management_standard" value="5" required>
                                <label for="management_standard_5">优秀 (5分)</label>
                            </div>
                            <div class="rating-option">
                                <input type="radio" id="management_standard_4" name="management_standard" value="4">
                                <label for="management_standard_4">良好 (4分)</label>
                            </div>
                            <div class="rating-option">
                                <input type="radio" id="management_standard_3" name="management_standard" value="3">
                                <label for="management_standard_3">一般 (3分)</label>
                            </div>
                            <div class="rating-option">
                                <input type="radio" id="management_standard_2" name="management_standard" value="2">
                                <label for="management_standard_2">较差 (2分)</label>
                            </div>
                            <div class="rating-option">
                                <input type="radio" id="management_standard_1" name="management_standard" value="1">
                                <label for="management_standard_1">差 (1分)</label>
                            </div>
                        </div>
                        <div class="comment-group">
                            <label for="management_standard_comment" class="comment-label">评价说明：</label>
                            <textarea id="management_standard_comment" name="management_standard_comment" class="comment-input" 
                                      placeholder="请详细说明评价理由..."></textarea>
                        </div>
                    </div>
                    
                    <div class="indicator-group">
                        <div class="indicator-title">4. 进度控制有效性 <span class="required">*</span></div>
                        <div class="indicator-desc">评价项目进度计划制定和执行控制的有效性</div>
                        <div class="rating-group">
                            <div class="rating-option">
                                <input type="radio" id="schedule_control_5" name="schedule_control" value="5" required>
                                <label for="schedule_control_5">优秀 (5分)</label>
                            </div>
                            <div class="rating-option">
                                <input type="radio" id="schedule_control_4" name="schedule_control" value="4">
                                <label for="schedule_control_4">良好 (4分)</label>
                            </div>
                            <div class="rating-option">
                                <input type="radio" id="schedule_control_3" name="schedule_control" value="3">
                                <label for="schedule_control_3">一般 (3分)</label>
                            </div>
                            <div class="rating-option">
                                <input type="radio" id="schedule_control_2" name="schedule_control" value="2">
                                <label for="schedule_control_2">较差 (2分)</label>
                            </div>
                            <div class="rating-option">
                                <input type="radio" id="schedule_control_1" name="schedule_control" value="1">
                                <label for="schedule_control_1">差 (1分)</label>
                            </div>
                        </div>
                        <div class="comment-group">
                            <label for="schedule_control_comment" class="comment-label">评价说明：</label>
                            <textarea id="schedule_control_comment" name="schedule_control_comment" class="comment-input" 
                                      placeholder="请详细说明评价理由..."></textarea>
                        </div>
                    </div>
                </div>
            </div>
            
            <!-- 综合评价 -->
            <div class="form-section">
                <div class="section-header">
                    <h3>三、综合评价</h3>
                </div>
                <div class="section-body">
                    <div class="indicator-group">
                        <div class="indicator-title">总体评价意见 <span class="required">*</span></div>
                        <div class="indicator-desc">请对项目进行总体评价，包括优点、不足和改进建议</div>
                        <div class="comment-group">
                            <textarea name="overall_comment" class="comment-input" required
                                      placeholder="请详细描述项目的整体表现、主要优点、存在问题和改进建议..." 
                                      style="min-height: 120px;"></textarea>
                        </div>
                    </div>
                    
                    <div class="indicator-group">
                        <div class="indicator-title">项目总体评分 <span class="required">*</span></div>
                        <div class="indicator-desc">基于以上各项评价，给出项目总体评分</div>
                        <div class="rating-group">
                            <div class="rating-option">
                                <input type="radio" id="overall_score_5" name="overall_score" value="5" required>
                                <label for="overall_score_5">优秀 (90-100分)</label>
                            </div>
                            <div class="rating-option">
                                <input type="radio" id="overall_score_4" name="overall_score" value="4">
                                <label for="overall_score_4">良好 (80-89分)</label>
                            </div>
                            <div class="rating-option">
                                <input type="radio" id="overall_score_3" name="overall_score" value="3">
                                <label for="overall_score_3">一般 (70-79分)</label>
                            </div>
                            <div class="rating-option">
                                <input type="radio" id="overall_score_2" name="overall_score" value="2">
                                <label for="overall_score_2">较差 (60-69分)</label>
                            </div>
                            <div class="rating-option">
                                <input type="radio" id="overall_score_1" name="overall_score" value="1">
                                <label for="overall_score_1">差 (60分以下)</label>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            
            <div class="form-actions">
                <button type="submit" class="btn btn-success">提交评价</button>
                <a href="${pageContext.request.contextPath}/evaluator/task-detail?id=${task.id}" class="btn btn-secondary">返回详情</a>
            </div>
        </form>
    </div>
    
    <script>
        // 表单验证
        document.querySelector('.evaluation-form').addEventListener('submit', function(e) {
            console.log('表单提交验证开始...');
            
            // 检查所有必填的单选按钮组
            const radioGroups = ['goal_clarity', 'requirement_analysis', 'management_standard', 'schedule_control', 'overall_score'];
            let isValid = true;
            let missingFields = [];
            
            radioGroups.forEach(groupName => {
                const radios = document.querySelectorAll('input[name="' + groupName + '"]');
                let hasChecked = false;
                
                radios.forEach(radio => {
                    if (radio.checked) {
                        hasChecked = true;
                    }
                });
                
                if (!hasChecked) {
                    isValid = false;
                    missingFields.push(groupName);
                    console.log('缺失必填项: ' + groupName);
                }
            });
            
            // 检查总体评价意见文本域
            const overallComment = document.querySelector('textarea[name="overall_comment"]');
            if (!overallComment || !overallComment.value.trim()) {
                isValid = false;
                missingFields.push('overall_comment');
                console.log('缺失总体评价意见');
            }
            
            if (!isValid) {
                e.preventDefault();
                alert('请完成以下必填项的填写：\n' + missingFields.map(field => {
                    switch(field) {
                        case 'goal_clarity': return '- 项目目标明确性';
                        case 'requirement_analysis': return '- 项目需求分析充分性';
                        case 'management_standard': return '- 项目管理规范性';
                        case 'schedule_control': return '- 进度控制有效性';
                        case 'overall_score': return '- 项目总体评分';
                        case 'overall_comment': return '- 总体评价意见';
                        default: return field;
                    }
                }).join('\n'));
                return false;
            }
            
            console.log('表单验证通过，准备提交...');
            
            // 确认提交
            if (!confirm('确认提交评价？提交后将无法修改。')) {
                e.preventDefault();
                return false;
            }
            
            console.log('用户确认提交');
        });
        
        // 实时计算总分
        function updateTotalScore() {
            const scoreFields = ['goal_clarity', 'requirement_analysis', 'management_standard', 'schedule_control', 'overall_score'];
            let total = 0;
            let count = 0;
            
            scoreFields.forEach(fieldName => {
                const radios = document.querySelectorAll('input[name="' + fieldName + '"]');
                radios.forEach(radio => {
                    if (radio.checked) {
                        total += parseInt(radio.value);
                        count++;
                    }
                });
            });
            
            if (count > 0) {
                const average = (total / count).toFixed(1);
                console.log('当前平均分: ' + average + ' (已填写 ' + count + '/5 项)');
            }
        }
        
        // 为所有单选按钮添加change事件监听器
        document.querySelectorAll('input[type="radio"]').forEach(radio => {
            radio.addEventListener('change', updateTotalScore);
        });
        
        // 添加页面离开确认
        let formChanged = false;
        document.querySelectorAll('input, textarea').forEach(element => {
            element.addEventListener('change', function() {
                formChanged = true;
            });
        });
        
        window.addEventListener('beforeunload', function(e) {
            if (formChanged) {
                e.preventDefault();
                e.returnValue = '您的评价尚未提交，确定要离开吗？';
                return e.returnValue;
            }
        });
        
        // 提交成功后清除离开确认
        document.querySelector('.evaluation-form').addEventListener('submit', function() {
            formChanged = false;
        });
    </script>
</body>
</html>
