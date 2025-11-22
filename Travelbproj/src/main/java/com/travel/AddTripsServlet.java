package com.travel;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/AddTripsServlet")
public class AddTripsServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        try {
            // Read button action
            String action = request.getParameter("action");
            if (action == null) action = "";

            // Read form fields
            String tripName = request.getParameter("trip_name");
            String destination = request.getParameter("destination");
            String daysStr = request.getParameter("days");

            String hotelStr = request.getParameter("hotel_cost");
            String foodStr = request.getParameter("food_cost");
            String travelStr = request.getParameter("travel_cost");
            String extraStr = request.getParameter("extra_cost");

            // Convert to numbers safely
            int days = Integer.parseInt(daysStr);
            double hotel = Double.parseDouble(hotelStr);
            double food = Double.parseDouble(foodStr);
            double travel = Double.parseDouble(travelStr);
            double extra = Double.parseDouble(extraStr);

            // Calculate total cost
            double totalCost = (hotel + food + travel + extra) * days;

            // Set attributes back to JSP for display
            request.setAttribute("trip_name", tripName);
            request.setAttribute("destination", destination);
            request.setAttribute("days", days);

            request.setAttribute("hotel_cost", hotel);
            request.setAttribute("food_cost", food);
            request.setAttribute("travel_cost", travel);
            request.setAttribute("extra_cost", extra);

            request.setAttribute("total_cost", totalCost);

            // --------------------
            // IF CALCULATE CLICKED
            // --------------------
            if (action.equals("Calculate")) {
                request.getRequestDispatcher("addtrips.jsp").forward(request, response);
                return;
            }

            // --------------------
            // IF SAVE CLICKED
            // --------------------
            if (action.equals("Save")) {

                try (Connection con = DBConnect.getCon();
                     PreparedStatement ps = con.prepareStatement(
                             "INSERT INTO trips (trip_name, destination, days, hotel_cost, food_cost, travel_cost, extra_cost, total_cost) VALUES (?,?,?,?,?,?,?,?)"
                     )) {

                    ps.setString(1, tripName);
                    ps.setString(2, destination);
                    ps.setInt(3, days);
                    ps.setDouble(4, hotel);
                    ps.setDouble(5, food);
                    ps.setDouble(6, travel);
                    ps.setDouble(7, extra);
                    ps.setDouble(8, totalCost);

                    ps.executeUpdate();
                }

                // Redirect after saving
                response.sendRedirect("viewtrips.jsp");
                return;
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("msg", "Error occurred while saving trip.");
            request.getRequestDispatcher("addtrips.jsp").forward(request, response);
        }
    }
}