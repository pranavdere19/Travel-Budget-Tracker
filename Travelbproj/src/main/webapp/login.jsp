<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>TravelBudge | Login</title>

    <style>
        body, html {
            margin: 0;
            padding: 0;
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            font-family: "Segoe UI", Roboto, Arial, sans-serif;
            background: linear-gradient(135deg, #1e3c72, #2a5298);
        }

        .login-box {
            width: 380px;
            background: rgba(255,255,255,0.12);
            padding: 40px 50px;
            border-radius: 18px;
            backdrop-filter: blur(12px);
            box-shadow: 0 8px 28px rgba(0,0,0,0.3);
            color: #fff;
            animation: fadeIn 0.9s ease-out;
        }

        h2 {
            text-align: center;
            margin-bottom: 30px;
            font-size: 32px;
            font-weight: 700;
        }

        label {
            font-size: 16px;
            font-weight: 600;
        }

        input {
            width: 100%;
            padding: 12px;
            margin: 8px 0 20px;
            border: none;
            border-radius: 10px;
            font-size: 15px;
            outline: none;
            background: rgba(255,255,255,0.9);
        }

        button {
            width: 100%;
            padding: 12px;
            font-size: 18px;
            border: none;
            border-radius: 30px;
            background: #fff;
            color: #1e3c72;
            font-weight: 600;
            cursor: pointer;
            transition: 0.3s ease;
            box-shadow: 0 4px 12px rgba(0,0,0,0.25);
        }

        button:hover {
            transform: translateY(-3px);
            background: #f2f2f2;
            box-shadow: 0 6px 18px rgba(0,0,0,0.3);
        }

        .signup-link {
            text-align: center;
            margin-top: 18px;
            display: block;
            color: #fff;
            font-size: 15px;
        }

        .signup-link:hover {
            text-decoration: underline;
        }

        @keyframes fadeIn {
            from {
                opacity: 0;
                transform: scale(0.95);
            }
            to {
                opacity: 1;
                transform: scale(1);
            }
        }
    </style>
</head>

<body>

<div class="login-box">
    <h2>Login</h2>

    <form action="login" method="post">
        <label>Email</label>
        <input type="email" name="email" required>

        <label>Password</label>
        <input type="password" name="password" required>

        <button type="submit">Login</button>
    </form>

    <a href="register.jsp" class="signup-link">Don't have an account? Register</a>
</div>

</body>
</html>
