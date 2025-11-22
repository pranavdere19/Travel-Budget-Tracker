<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Welcome | TravelApp</title>

    <style>
        /* Reset default margin */
        body, html {
            margin: 0;
            padding: 0;
            font-family: "Segoe UI", Roboto, Arial, sans-serif;
            background: linear-gradient(135deg, #4facfe, #00f2fe);
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #fff;
        }

        .container {
            text-align: center;
            background: rgba(255, 255, 255, 0.15);
            padding: 40px 60px;
            border-radius: 18px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.2);
            backdrop-filter: blur(8px);
            animation: fadeIn 0.9s ease-out;
        }

        h1 {
            font-size: 42px;
            margin-bottom: 20px;
            letter-spacing: 1px;
            font-weight: bold;
        }

        p {
            margin: 15px 0;
        }

        a.button {
            text-decoration: none;
            padding: 12px 30px;
            font-size: 18px;
            border-radius: 30px;
            background-color: #ffffff;
            color: #007bff;
            font-weight: 600;
            box-shadow: 0 4px 12px rgba(0,0,0,0.2);
            transition: 0.3s ease;
            display: inline-block;
        }

        a.button:hover {
            background-color: #e8e8e8;
            transform: translateY(-3px);
            box-shadow: 0 6px 16px rgba(0,0,0,0.25);
        }

        /* Animation */
        @keyframes fadeIn {
            from {
                opacity: 0;
                transform: scale(0.96);
            }
            to {
                opacity: 1;
                transform: scale(1);
            }
        }
    </style>
</head>

<body>

<div class="container">
    <h1>Welcome to TravelApp ✈️</h1>

    <p>
        <a href="viewtrips.jsp" class="button">View Trips</a>
    </p>

    <p>
        <a href="addtrips.jsp" class="button">Add New Trip</a>
    </p>
</div>

</body>
</html>
