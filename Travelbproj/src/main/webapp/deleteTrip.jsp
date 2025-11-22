<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String id = request.getParameter("id");
    String message = "";

    if (id != null && !id.isEmpty()) {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/travelapp3",
                    "root",
                    "1919"
            );

            PreparedStatement ps = con.prepareStatement("DELETE FROM trips WHERE id = ?");
            ps.setInt(1, Integer.parseInt(id));
            int rows = ps.executeUpdate();

            if (rows > 0) {
                message = "Trip deleted successfully!";
            } else {
                message = "Trip not found or already deleted.";
            }

            ps.close();
            con.close();

        } catch (Exception e) {
            message = "Error: " + e.getMessage();
        }
    } else {
        message = "Invalid trip ID.";
    }

    // Redirect back to list page after 2 seconds
    response.setHeader("Refresh", "2; URL=viewtrips.jsp");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Delete Trip</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            display: flex; 
            justify-content: center; 
            align-items: center; 
            height: 100vh;
            background: linear-gradient(135deg, #ff4d4f, #ff7875);
            color: white;
            text-align: center;
        }
        .message {
            background: rgba(0,0,0,0.5);
            padding: 30px 50px;
            border-radius: 15px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.3);
            font-size: 20px;
        }
    </style>
</head>
<body>
    <div class="message">
        <p><%= message %></p>
        <p>Redirecting back to trip list...</p>
    </div>
</body>
</html>
