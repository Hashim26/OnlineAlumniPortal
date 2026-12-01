
package com.alumni;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {

    private static final String URL =
        System.getenv().getOrDefault(
            "ALUMNI_DB_URL",
            "jdbc:mysql://localhost:3306/alumni_portal"
        );

    private static final String USER =
        System.getenv("ALUMNI_DB_USER");

    private static final String PASSWORD =
        System.getenv("ALUMNI_DB_PASSWORD");

    public static Connection getConnection()
            throws SQLException {

        if (USER == null || PASSWORD == null) {
            throw new SQLException(
                "Database credentials are not configured."
            );
        }

        return DriverManager.getConnection(
            URL, USER, PASSWORD
        );
    }

    public static void main(String[] args) {

        try (Connection con = getConnection()) {
            System.out.println(
                "Database Connected Successfully!"
            );

        } catch (SQLException e) {
            System.out.println(
                "Database Connection Failed!"
            );
            e.printStackTrace();
        }
    }
}
