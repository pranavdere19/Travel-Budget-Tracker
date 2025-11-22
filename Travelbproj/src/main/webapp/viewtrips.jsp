<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>All Trips | TravelBudge</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700&display=swap" rel="stylesheet">
    <style>
        /* Reset & fonts */
        * { margin:0; padding:0; box-sizing:border-box; }
        body, html {
            font-family: 'Inter', Arial, sans-serif;
            min-height: 100vh;
            /* Pink-starting gradient background */
            background: linear-gradient(-45deg, #ff9a9e, #fad0c4, #a1c4fd, #c2e9fb);
            background-size: 400% 400%;
            animation: gradientBG 15s ease infinite;
            color: #333;
            padding: 30px;
        }

        @keyframes gradientBG {
            0% {background-position:0% 50%;}
            50% {background-position:100% 50%;}
            100% {background-position:0% 50%;}
        }

        h2 { text-align:center; font-size:36px; margin-bottom:25px; font-weight:bold; color:#333; }

        .top-buttons { text-align:center; margin-bottom:25px; }

        .btn {
            padding: 10px 25px;
            background: #fff;
            color: #ff4d79;
            text-decoration: none;
            border-radius: 30px;
            font-size: 18px;
            font-weight: 600;
            margin: 0 10px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.2);
            transition: all 0.3s ease;
        }

        .btn:hover { transform: translateY(-3px) scale(1.05); background: #ffe6ec; }

        .btn-delete {
            background: #ff4d4f;
            color: #fff;
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 14px;
        }

        .btn-delete:hover { background: #ff7875; transform: scale(1.1); }

        table {
            width: 90%;
            margin: auto;
            border-collapse: collapse;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 8px 25px rgba(0,0,0,0.25);
            animation: fadeIn 1s ease forwards;
        }

        th {
            background: #ff6f91;
            padding: 14px;
            font-size: 18px;
            font-weight: 700;
            text-align:left;
            color: #fff;
        }

        td { padding: 12px 14px; font-size:17px; color:#333; }

        /* Gradient row backgrounds for clarity */
        tr:nth-child(odd) td { background: #ffd6e0; }
        tr:nth-child(even) td { background: #ffe6f0; }

        /* Hover effect */
        tr:hover td { background: #ffb6c1; transform: scale(1.02); transition: all 0.3s ease; }

        @keyframes fadeIn {
            0% { opacity: 0; transform: translateY(20px);}
            100% { opacity: 1; transform: translateY(0);}
        }
    </style>
</head>
<body>

<h2>All Trips</h2>

<div class="top-buttons">
    <a href="addtrips.jsp" class="btn">➕ Add New Trip</a>
    <a href="welcome.jsp" class="btn">🏠 Home</a>
</div>

<table>
    <tr>
        <th>Trip Name</th>
        <th>Destination</th>
        <th>Days</th>
        <th>Total Cost</th>
        <th>Actions</th>
    </tr>

<%
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        try (Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/travelapp3",
                "root",
                "1919");
             PreparedStatement ps = con.prepareStatement("SELECT id, trip_name, destination, days, total_cost FROM trips");
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
%>
    <tr>
        <td><%= rs.getString("trip_name") %></td>
        <td><%= rs.getString("destination") %></td>
        <td><%= rs.getInt("days") %></td>
        <td>₹ <%= rs.getDouble("total_cost") %></td>
        <td>
            <a href="deleteTrip.jsp?id=<%= rs.getInt("id") %>" 
               class="btn-delete" 
               onclick="return confirm('Are you sure you want to delete this trip?');">
               🗑️ Delete
            </a>
        </td>
    </tr>
<%
            }
        }
    } catch (Exception e) {
%>
    <tr>
        <td colspan="5" style="text-align:center; color:#ff4d79;">
            Error loading trips: <%= e.getMessage() %>
        </td>
    </tr>
<%
    }
%>
</table>

</body>
</html>
