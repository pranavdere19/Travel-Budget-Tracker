<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Trip Cost Calculation</title>
</head>
<body>

<h2>Calculation Result</h2>

<p><b>Trip Name:</b> ${tripname}</p>
<p><b>Destination:</b> ${destination}</p>
<p><b>Days:</b> ${days}</p>
<p><b>Total Per Day Cost:</b> ₹${totalPerDay}</p>
<p><b>Total Trip Cost:</b> ₹${totalCost}</p>

<hr>

<form action="AddTripsServlet" method="post">

    <!-- Send original values -->
    <input type="hidden" name="tripname" value="${tripname}">
    <input type="hidden" name="destination" value="${destination}">
    <input type="hidden" name="days" value="${days}">

    <!-- These 4 fields must stay same to avoid NumberFormatException -->
    <input type="hidden" name="hotel" value="0">
    <input type="hidden" name="food" value="0">
    <input type="hidden" name="travel" value="0">
    <input type="hidden" name="extra" value="0">

    <!-- final cost passed to servlet -->
    <input type="hidden" name="finalCost" value="${totalCost}">

    <button type="submit" name="action" value="Save">Save Trip</button>
</form>

<form action="addtrips.jsp">
    <button type="submit">Back</button>
</form>

</body>
</html>