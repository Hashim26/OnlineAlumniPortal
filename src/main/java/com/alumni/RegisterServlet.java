
package com.alumni;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import org.mindrot.jbcrypt.BCrypt;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        String sql = "INSERT INTO users "
                   + "(full_name, email, password_hash) "
                   + "VALUES (?, ?, ?)";

        try {
            String hashedPassword = BCrypt.hashpw(
                password,
                BCrypt.gensalt()
            );

            try (Connection con = DBConnection.getConnection();
                 PreparedStatement ps = con.prepareStatement(sql)) {

                ps.setString(1, name);
                ps.setString(2, email);
                ps.setString(3, hashedPassword);

                ps.executeUpdate();

                response.sendRedirect("login.jsp?registered=success");
            }

        } catch (SQLException e) {

            request.setAttribute(
                "error",
                "Registration failed. Email may already exist."
            );

            request.getRequestDispatcher("register.jsp")
                   .forward(request, response);
        }
    }
}

