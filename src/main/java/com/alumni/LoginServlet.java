package com.alumni;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import org.mindrot.jbcrypt.BCrypt;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        String sql = "SELECT id, full_name, password_hash "
                   + "FROM users WHERE email = ? AND active = 1";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, email);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    String storedPassword = rs.getString("password_hash");

                    if (BCrypt.checkpw(password, storedPassword)) {

                        HttpSession session = request.getSession();
                        session.setAttribute("userId", rs.getLong("id"));
                        session.setAttribute("userName", rs.getString("full_name"));

                        response.sendRedirect("dashboard.jsp");
                        return;
                    }
                }
            }

            request.setAttribute("error", "Invalid email or password.");
            request.getRequestDispatcher("login.jsp")
                   .forward(request, response);

        } catch (Exception e) {

            throw new ServletException("Login failed.", e);
        }
    }
}