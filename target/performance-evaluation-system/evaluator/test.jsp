<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>测试页面</title>
</head>
<body>
    <h1>评价员控制台测试页面</h1>
    <p>如果您看到这个页面，说明路径是正确的。</p>
    <p>用户：${sessionScope.currentUser.realName}</p>
    <p>待评价任务：${pendingTasks}</p>
    <p>进行中任务：${inProgressTasks}</p>
    <p>已完成任务：${completedTasks}</p>
    <p>完成率：${completionRate}%</p>
</body>
</html> 