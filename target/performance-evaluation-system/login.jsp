<%--<%@ page contentType="text/html;charset=UTF-8" language="java" %>--%>
<%--<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>--%>
<%--<!DOCTYPE html>--%>
<%--<html lang="zh-CN">--%>
<%--<head>--%>
<%--    <meta charset="UTF-8">--%>
<%--    <meta name="viewport" content="width=device-width, initial-scale=1.0">--%>
<%--    <title>政府采购信息化项目绩效评价系统 - 登录</title>--%>
<%--    <style>--%>
<%--        * {--%>
<%--            margin: 0;--%>
<%--            padding: 0;--%>
<%--            box-sizing: border-box;--%>
<%--        }--%>
<%--        --%>
<%--        body {--%>
<%--            font-family: 'Microsoft YaHei', Arial, sans-serif;--%>
<%--            background-image: url("${pageContext.request.contextPath}/bg.png");--%>
<%--            background-size: cover;--%>
<%--            background-position: center;--%>
<%--            background-repeat: no-repeat;--%>
<%--            background-attachment: fixed;--%>
<%--            min-height: 100vh;--%>
<%--            display: flex;--%>
<%--            align-items: center;--%>
<%--            justify-content: center;--%>
<%--        }--%>
<%--        --%>
<%--        .login-container {--%>
<%--            background: rgba(255, 255, 255, 0.95);--%>
<%--            backdrop-filter: blur(10px);--%>
<%--            padding: 40px;--%>
<%--            border-radius: 10px;--%>
<%--            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.1);--%>
<%--            width: 100%;--%>
<%--            max-width: 400px;--%>
<%--            margin: 20px;--%>
<%--        }--%>
<%--        --%>
<%--        .login-header {--%>
<%--            text-align: center;--%>
<%--            margin-bottom: 30px;--%>
<%--        }--%>
<%--        --%>
<%--        .login-header h1 {--%>
<%--            color: #333;--%>
<%--            font-size: 24px;--%>
<%--            margin-bottom: 10px;--%>
<%--        }--%>
<%--        --%>
<%--        .login-header p {--%>
<%--            color: #666;--%>
<%--            font-size: 14px;--%>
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
<%--        .form-group input {--%>
<%--            width: 100%;--%>
<%--            padding: 12px;--%>
<%--            border: 1px solid #ddd;--%>
<%--            border-radius: 5px;--%>
<%--            font-size: 14px;--%>
<%--            transition: border-color 0.3s;--%>
<%--        }--%>
<%--        --%>
<%--        .form-group input:focus {--%>
<%--            outline: none;--%>
<%--            border-color: #1e40af;--%>
<%--            box-shadow: 0 0 0 2px rgba(135, 206, 235, 0.2);--%>
<%--        }--%>
<%--        --%>
<%--        .login-btn {--%>
<%--            width: 100%;--%>
<%--            padding: 12px;--%>
<%--            background: linear-gradient(135deg, #1e40af 0%, #1e3a8a 100%);--%>
<%--            color: white;--%>
<%--            border: none;--%>
<%--            border-radius: 5px;--%>
<%--            font-size: 16px;--%>
<%--            cursor: pointer;--%>
<%--            transition: transform 0.2s;--%>
<%--        }--%>
<%--        --%>
<%--        .login-btn:hover {--%>
<%--            transform: translateY(-2px);--%>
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
<%--        .demo-info {--%>
<%--            margin-top: 30px;--%>
<%--            padding: 15px;--%>
<%--            background: #f8f9fa;--%>
<%--            border-radius: 5px;--%>
<%--            font-size: 12px;--%>
<%--            color: #666;--%>
<%--        }--%>
<%--        --%>
<%--        .demo-info h4 {--%>
<%--            margin-bottom: 10px;--%>
<%--            color: #333;--%>
<%--        }--%>
<%--        --%>
<%--        .demo-account {--%>
<%--            margin-bottom: 5px;--%>
<%--        }--%>
<%--    </style>--%>
<%--</head>--%>
<%--<body>--%>
<%--    <div class="login-container">--%>
<%--        <div class="login-header">--%>
<%--            <h1>系统登录</h1>--%>
<%--            <p>政府采购信息化项目绩效评价系统</p>--%>
<%--        </div>--%>
<%--        --%>
<%--        <c:if test="${not empty error}">--%>
<%--            <div class="error-message">--%>
<%--                ${error}--%>
<%--            </div>--%>
<%--        </c:if>--%>
<%--        --%>
<%--        <form action="${pageContext.request.contextPath}/login" method="post">--%>
<%--            <div class="form-group">--%>
<%--                <label for="username">用户名</label>--%>
<%--                <input type="text" id="username" name="username" value="${username}" required>--%>
<%--            </div>--%>
<%--            --%>
<%--            <div class="form-group">--%>
<%--                <label for="password">密码</label>--%>
<%--                <input type="password" id="password" name="password" required>--%>
<%--            </div>--%>
<%--            --%>
<%--            <button type="submit" class="login-btn">登录</button>--%>
<%--        </form>--%>
<%--        --%>
<%--        <div class="demo-info">--%>
<%--            <h4>演示账号：</h4>--%>
<%--            <div class="demo-account"><strong>系统管理员：</strong> admin / 123456</div>--%>
<%--            <div class="demo-account"><strong>管理方用户：</strong> manager1 / 123456</div>--%>
<%--            <div class="demo-account"><strong>评价方用户：</strong> evaluator1 / 123456</div>--%>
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
    <title>政府采购信息化项目绩效评价系统 - 登录</title>
    <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Noto+Sans+SC:wght@400;500;700&display=swap">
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
            --shadow: 0 10px 20px rgba(222, 90, 0, 0.2);
            --border-radius: 10px;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Noto Sans SC', 'Microsoft YaHei', Arial, sans-serif;
            background-image: url("${pageContext.request.contextPath}/pg.png");
            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
            background-attachment: fixed;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            position: relative;
        }

        body::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: radial-gradient(circle, rgba(255,255,255,0.3) 0%, rgba(255,160,0,0.15) 100%);
            z-index: 1;
        }

        .login-container {
            background: rgba(255, 255, 255, 0.92);
            backdrop-filter: blur(12px);
            padding: 40px;
            border-radius: var(--border-radius);
            box-shadow: var(--shadow);
            width: 100%;
            max-width: 420px;
            margin: 20px;
            position: relative;
            z-index: 2;
            border-top: 4px solid var(--primary-orange);
            animation: fadeIn 0.6s cubic-bezier(0.22, 0.61, 0.36, 1) forwards;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .login-header {
            text-align: center;
            margin-bottom: 30px;
            position: relative;
            padding-bottom: 20px;
        }

        .login-header::after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 50%;
            transform: translateX(-50%);
            width: 80px;
            height: 4px;
            background: var(--gradient-orange);
            border-radius: 2px;
        }

        .login-header h1 {
            color: var(--dark-orange);
            font-size: 28px;
            margin-bottom: 8px;
            font-weight: 700;
        }

        .login-header p {
            color: #6b3509;
            font-size: 14px;
            letter-spacing: 0.5px;
        }

        .form-group {
            margin-bottom: 25px;
            position: relative;
        }

        .form-group label {
            display: block;
            margin-bottom: 8px;
            color: #6b3509;
            font-weight: 500;
            font-size: 15px;
            padding-left: 5px;
        }

        .form-group input {
            width: 100%;
            padding: 14px 15px;
            border: 1px solid #ffd0b0;
            border-radius: var(--border-radius);
            font-size: 15px;
            transition: all 0.3s ease;
            background: #fffbf8;
            color: #4a2e0d;
            letter-spacing: 0.5px;
        }

        .form-group input::placeholder {
            color: #d1b08d;
        }

        .form-group input:focus {
            outline: none;
            border-color: var(--light-orange);
            box-shadow: 0 0 0 3px rgba(255, 159, 0, 0.25);
            background: #fffdfb;
        }

        .login-btn {
            width: 100%;
            padding: 15px;
            background: var(--gradient-orange);
            color: white;
            border: none;
            border-radius: var(--border-radius);
            font-size: 17px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            letter-spacing: 1px;
            box-shadow: 0 5px 15px rgba(226, 95, 0, 0.35);
            margin-top: 10px;
            position: relative;
            overflow: hidden;
        }

        .login-btn::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: var(--gradient-light);
            opacity: 0;
            transition: opacity 0.4s ease;
        }

        .login-btn span {
            position: relative;
            z-index: 2;
        }

        .login-btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 20px rgba(226, 95, 0, 0.5);
        }

        .login-btn:hover::before {
            opacity: 1;
        }

        .login-btn:active {
            transform: translateY(1px);
            box-shadow: 0 3px 10px rgba(226, 95, 0, 0.4);
        }

        .error-message {
            background: #ffece5;
            color: var(--dark-red);
            padding: 12px;
            border-radius: 6px;
            margin-bottom: 25px;
            border: 1px solid var(--light-red);
            font-size: 14px;
            position: relative;
            padding-left: 38px;
        }

        .error-message::before {
            content: '!';
            position: absolute;
            left: 12px;
            top: 50%;
            transform: translateY(-50%);
            width: 24px;
            height: 24px;
            background: var(--light-red);
            color: white;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: bold;
        }

        .demo-info {
            margin-top: 30px;
            padding: 18px;
            background: var(--pale-orange);
            border-radius: var(--border-radius);
            font-size: 13px;
            color: #734116;
            border: 1px solid #ffd5b3;
        }

        .demo-info h4 {
            margin-bottom: 12px;
            color: var(--dark-orange);
            font-size: 15px;
            display: flex;
            align-items: center;
        }

        .demo-info h4::before {
            content: '';
            display: inline-block;
            width: 18px;
            height: 18px;
            background-color: var(--dark-orange);
            mask: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24'%3E%3Cpath fill='currentColor' d='M12 2C6.48 2 2 6.48 2 12s4.48 10 10 10s10-4.48 10-10S17.52 2 12 2zm1 15h-2v-6h2v6zm0-8h-2V7h2v2z'/%3E%3C/svg%3E");
            margin-right: 8px;
        }

        .demo-account {
            margin-bottom: 8px;
            display: flex;
        }

        .demo-account strong {
            flex: 0 0 100px;
            font-weight: 600;
            color: var(--dark-orange);
        }

        .login-footer {
            margin-top: 25px;
            text-align: center;
            font-size: 13px;
            color: #946439;
        }

        @media (max-width: 480px) {
            .login-container {
                padding: 30px 25px;
            }

            .login-header h1 {
                font-size: 24px;
            }
        }
    </style>
</head>
<body>
<div class="login-container">
    <div class="login-header">
        <h1>系统登录</h1>
        <p>政府采购信息化项目绩效评价系统</p>
    </div>

    <c:if test="${not empty error}">
        <div class="error-message">
                ${error}
        </div>
    </c:if>

    <form action="${pageContext.request.contextPath}/login" method="post">
        <div class="form-group">
            <label for="username">用户名</label>
            <input type="text" id="username" name="username" value="${username}" required placeholder="请输入用户名">
        </div>

        <div class="form-group">
            <label for="password">密码</label>
            <input type="password" id="password" name="password" required placeholder="请输入密码">
        </div>

        <button type="submit" class="login-btn"><span>登 录</span></button>
    </form>

    <div class="demo-info">
        <h4>演示账号：</h4>
        <div class="demo-account"><strong>系统管理员：</strong> admin / 123456</div>
        <div class="demo-account"><strong>管理方用户：</strong> manager1 / 123456</div>
        <div class="demo-account"><strong>评价方用户：</strong> evaluator1 / 123456</div>
    </div>

    <div class="login-footer">
        &copy; 2025 政府采购信息化项目绩效评价系统
    </div>
</div>

<script>
    // 简单的表单动效增强
    document.addEventListener('DOMContentLoaded', function() {
        const inputs = document.querySelectorAll('input');
        inputs.forEach(input => {
            input.addEventListener('focus', function() {
                this.parentElement.style.transform = 'translateY(-2px)';
            });

            input.addEventListener('blur', function() {
                this.parentElement.style.transform = 'translateY(0)';
            });
        });

        // 按钮波纹效果
        const loginBtn = document.querySelector('.login-btn');
        if(loginBtn) {
            loginBtn.addEventListener('click', function(e) {
                const x = e.clientX - e.target.getBoundingClientRect().left;
                const y = e.clientY - e.target.getBoundingClientRect().top;

                const ripple = document.createElement('span');
                ripple.className = 'ripple';
                ripple.style.left = `${x}px`;
                ripple.style.top = `${y}px`;

                this.appendChild(ripple);

                setTimeout(() => {
                    ripple.remove();
                }, 600);
            });
        }
    });
</script>
</body>
</html>