<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.text.DecimalFormat" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Add Trip | TravelBudge</title>

    <style>
        /* General Reset */
        body, html {
            margin: 0;
            padding: 0;
            height: 100vh;
            font-family: "Segoe UI", Roboto, Arial, sans-serif;
            background: linear-gradient(135deg, #6a11cb, #2575fc);
            display: flex;
            justify-content: center;
            align-items: start;
            padding-top: 40px;
            color: #fff;
        }

        /* Form Container */
        .form-box {
            width: 500px;
            background: rgba(255,255,255,0.12);
            padding: 40px 45px;
            border-radius: 18px;
            backdrop-filter: blur(10px);
            box-shadow: 0 8px 25px rgba(0,0,0,0.3);
            animation: fadeIn 0.9s ease-out;
        }

        /* Headings */
        h2 {
            text-align: center;
            font-size: 32px;
            margin-bottom: 25px;
            font-weight: 700;
        }

        /* Labels and Inputs */
        label {
            font-size: 16px;
            font-weight: 600;
        }

        input {
            width: 100%;
            padding: 12px;
            margin: 8px 0 20px;
            border-radius: 10px;
            border: none;
            outline: none;
            background: rgba(255,255,255,0.9);
            font-size: 15px;
        }

        input:focus {
            box-shadow: 0 0 8px rgba(255,255,255,0.7);
        }

        /* Buttons */
        .btn-row {
            display: flex;
            justify-content: space-between;
            margin-top: 15px;
        }

        button {
            width: 48%;
            padding: 12px;
            border-radius: 30px;
            border: none;
            background: #fff;
            color: #2575fc;
            font-size: 18px;
            font-weight: 600;
            cursor: pointer;
            transition: 0.3s ease;
            box-shadow: 0 4px 12px rgba(0,0,0,0.2);
        }

        button:hover {
            transform: translateY(-3px);
            background: #f2f2f2;
            box-shadow: 0 6px 18px rgba(0,0,0,0.3);
        }

        /* Total Cost Box */
        .total-box {
            margin-top: 10px;
            padding: 12px;
            background: rgba(255,255,255,0.2);
            border-radius: 12px;
            text-align: center;
            font-size: 20px;
            font-weight: 700;
        }

        /* Animations */
        @keyframes fadeIn {
            from { opacity: 0; transform: scale(0.95); }
            to { opacity: 1; transform: scale(1); }
        }

        /* Responsive */
        @media (max-width: 600px) {
            .form-box {
                width: 90%;
                padding: 30px 20px;
            }
            button {
                width: 100%;
                margin-bottom: 10px;
            }
            .btn-row {
                flex-direction: column;
            }
        }
    </style>
</head>

<body>
<div class="form-box">
    <h2>Add New Trip</h2>

    <form action="AddTripsServlet" method="post">
        <label>Trip Name</label>
        <input type="text" name="trip_name"
               value="<%= request.getAttribute("trip_name") != null ? request.getAttribute("trip_name") : "" %>"
               placeholder="Enter trip name" required>

        <label>Destination</label>
        <input type="text" name="destination"
               value="<%= request.getAttribute("destination") != null ? request.getAttribute("destination") : "" %>"
               placeholder="Enter destination" required>

        <label>Days</label>
        <input type="number" name="days" min="1"
               value="<%= request.getAttribute("days") != null ? request.getAttribute("days") : "" %>"
               placeholder="Number of days" required>

        <label>Hotel Cost Per Day</label>
        <input type="number" name="hotel_cost" min="0" step="0.01"
               value="<%= request.getAttribute("hotel_cost") != null ? request.getAttribute("hotel_cost") : "" %>"
               placeholder="Hotel cost per day" required>

        <label>Food Cost Per Day</label>
        <input type="number" name="food_cost" min="0" step="0.01"
               value="<%= request.getAttribute("food_cost") != null ? request.getAttribute("food_cost") : "" %>"
               placeholder="Food cost per day" required>

        <label>Travel Cost Per Day</label>
        <input type="number" name="travel_cost" min="0" step="0.01"
               value="<%= request.getAttribute("travel_cost") != null ? request.getAttribute("travel_cost") : "" %>"
               placeholder="Travel cost per day" required>

        <label>Extra Cost Per Day</label>
        <input type="number" name="extra_cost" min="0" step="0.01"
               value="<%= request.getAttribute("extra_cost") != null ? request.getAttribute("extra_cost") : "" %>"
               placeholder="Extra cost per day" required>

        <%  
            Object total_cost = request.getAttribute("total_cost");
            Object daysObj = request.getAttribute("days");
            if (total_cost != null && daysObj != null) {
                double total = Double.parseDouble(total_cost.toString());
                int daysCount = Integer.parseInt(daysObj.toString());
                double perDay = total / daysCount;
                DecimalFormat df = new DecimalFormat("0.00");
        %>
            <div class="total-box">
                Total Trip Cost: ₹ <%= df.format(total) %><br>
                Cost Per Day: ₹ <%= df.format(perDay) %>
            </div>
            <input type="hidden" name="total_cost" value="<%= total_cost %>">
        <% } %>

        <div class="btn-row">
            <button type="submit" name="action" value="Calculate">Calculate</button>
            <button type="submit" name="action" value="Save">Save Trip</button>
        </div>
    </form>
</div>
</body>
</html>
