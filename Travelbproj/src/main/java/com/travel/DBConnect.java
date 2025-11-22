package com.travel;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnect {

    public static Connection getCon() {
        Connection con = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/travelapp3",
                "root",
                "1919"
            );

        } catch (Exception e) {
            System.out.println("DB Error: " + e);
            e.printStackTrace();
        }

        return con;
    }
}