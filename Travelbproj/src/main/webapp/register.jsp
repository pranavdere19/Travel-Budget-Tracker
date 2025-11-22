<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Register - Smart Inventory System</title>
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <!-- Font Awesome for icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.6.0/css/all.min.css">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Inter', sans-serif;
        }

        body {
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            background: linear-gradient(135deg, #6a11cb 0%, #2575fc 100%);
        }

        .container {
            background: rgba(255, 255, 255, 0.12);
            backdrop-filter: blur(20px);
            border-radius: 16px;
            padding: 50px 40px;
            width: 100%;
            max-width: 400px;
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.2);
            color: #fff;
            animation: fadeIn 1s ease-in-out;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .container h2 {
            text-align: center;
            margin-bottom: 30px;
            font-size: 2rem;
            font-weight: 700;
            letter-spacing: 1px;
        }

        .form-group {
            margin-bottom: 20px;
            position: relative;
        }

        .form-group label {
            display: block;
            margin-bottom: 6px;
            font-weight: 500;
            color: #e0e0e0;
        }

        .form-group input {
            width: 100%;
            padding: 12px 16px;
            border: none;
            border-radius: 12px;
            background: rgba(255, 255, 255, 0.2);
            color: #fff;
            font-size: 16px;
            transition: all 0.3s ease;
        }

        .form-group input:focus {
            background: rgba(255, 255, 255, 0.3);
            outline: none;
            box-shadow: 0 0 8px rgba(255, 255, 255, 0.5);
        }

        button {
            width: 100%;
            padding: 14px;
            background: linear-gradient(90deg, #ff6a00, #ee0979);
            border: none;
            border-radius: 12px;
            color: #fff;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        button:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 20px rgba(255, 106, 0, 0.5);
        }

        .footer {
            text-align: center;
            margin-top: 20px;
            font-size: 14px;
            color: #ddd;
        }

        .footer a {
            color: #ffb347;
            text-decoration: none;
            transition: all 0.3s ease;
        }

        .footer a:hover {
            text-decoration: underline;
            color: #fff;
        }

        /* Icon inside input */
        .form-group i {
            position: absolute;
            left: 12px;
            top: 50%;
            transform: translateY(-50%);
            color: #fff;
            opacity: 0.7;
        }

        .form-group input[type="text"], 
        .form-group input[type="email"], 
        .form-group input[type="password"] {
            padding-left: 40px;
        }

        @media (max-width: 480px) {
            .container {
                padding: 40px 20px;
            }
        }
    </style>
</head>
<body>

<div class="container">
    <h2>Create Account</h2>
    <form action="register" method="post">
        <div class="form-group">
            <i class="fa fa-user"></i>
            <label for="name">Name</label>
            <input type="text" name="name" id="name" placeholder="John Doe" required>
        </div>

        <div class="form-group">
            <i class="fa fa-envelope"></i>
            <label for="email">Email</label>
            <input type="email" name="email" id="email" placeholder="john@example.com" required>
        </div>

        <div class="form-group">
            <i class="fa fa-lock"></i>
            <label for="password">Password</label>
            <input type="password" name="password" id="password" placeholder="Enter a secure password" required>
        </div>

        <button type="submit">Register</button>
    </form>

    <div class="footer">
        Already have an account? <a href="login.jsp">Login here</a>
    </div>
</div>

</body>
</html>
