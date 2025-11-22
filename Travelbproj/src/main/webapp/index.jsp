<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Travelapp | Welcome</title>

    <style>
        body, html {
            margin: 0;
            padding: 0;
            height: 100vh;
            font-family: "Segoe UI", Roboto, Arial, sans-serif;
            background: linear-gradient(135deg, #ff9966, #ff5e62);
            display: flex;
            align-items: center;
            justify-content: center;
            color: #fff;
        }

        .card {
            background: rgba(255,255,255,0.12);
            padding: 50px 65px;
            border-radius: 20px;
            text-align: center;
            backdrop-filter: blur(10px);
            box-shadow: 0 8px 25px rgba(0,0,0,0.25);
            animation: fadeIn 0.9s ease-out;
        }

        h2 {
            font-size: 38px;
            margin-bottom: 25px;
            letter-spacing: 0.5px;
            font-weight: 700;
        }

        .btn {
            display: inline-block;
            text-decoration: none;
            padding: 12px 30px;
            margin: 10px;
            font-size: 20px;
            border-radius: 30px;
            background: #fff;
            color: #ff5e62;
            font-weight: 600;
            transition: all 0.3s ease;
            box-shadow: 0 4px 12px rgba(0,0,0,0.2);
        }

        .btn:hover {
            transform: translateY(-3px);
            background: #ffecec;
            box-shadow: 0 6px 18px rgba(0,0,0,0.3);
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

<div class="card">
    <h2>Welcome to Travelapp ✈️</h2>

    <a href="register.jsp" class="btn">Register</a>
    <a href="login.jsp" class="btn">Login</a>
</div>

</body>
</html>
