package com.travel;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

@WebServlet("/deleteTrip")
public class DeleteTripServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String id = request.getParameter("id");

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
                ps.executeUpdate();

                ps.close();
                con.close();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }

        // Redirect back to the trips list after deletion
        response.sendRedirect("listTrips.jsp");
    }
}
