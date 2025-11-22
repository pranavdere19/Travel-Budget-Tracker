package com.travel;

import java.io.*;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.sql.*;
import java.util.*;

@WebServlet("/ViewTripServlet")
public class ViewTripServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        ArrayList<String[]> trips = new ArrayList<>();

        try {
            Connection con = DBConnect.getCon();

            PreparedStatement ps = con.prepareStatement("SELECT * FROM trips");
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                trips.add(new String[]{
                    rs.getString("trip_name"),
                    rs.getString("destination"),
                    rs.getString("days"),
                    rs.getString("total_cost")
                });
            }

            req.setAttribute("trips", trips);
            RequestDispatcher rd = req.getRequestDispatcher("viewtrips.jsp");
            rd.forward(req, resp);

        } catch (Exception e) {
            resp.getWriter().println("Error: " + e);
        }
    }
}