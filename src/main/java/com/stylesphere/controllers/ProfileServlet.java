package com.stylesphere.controllers;

import java.io.IOException;
import java.sql.*;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import com.stylesphere.DBconfig.DBConfig;

/**
 * ProfileServlet - view and update name or password
 */
@WebServlet("/profile")
public class ProfileServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login");
            return;
        }

        String email = (String) session.getAttribute("user");

        try (Connection conn = DBConfig.getConnection()) {
            PreparedStatement ps = conn.prepareStatement(
                "SELECT name, email FROM users WHERE email = ?"
            );
            ps.setString(1, email);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                request.setAttribute("profileName",  rs.getString("name"));
                request.setAttribute("profileEmail", rs.getString("email"));
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Could not load profile.");
        }

        request.getRequestDispatcher("WEB-INF/pages/profile.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login");
            return;
        }

        String email  = (String) session.getAttribute("user");
        String action = request.getParameter("action");

        try (Connection conn = DBConfig.getConnection()) {

            if ("updateName".equals(action)) {
                String newName = request.getParameter("name");
                if (newName == null || newName.trim().isEmpty() || newName.matches(".*\\d.*")) {
                    request.setAttribute("error", "Invalid name. No numbers allowed.");
                } else {
                    PreparedStatement ps = conn.prepareStatement(
                        "UPDATE users SET name = ? WHERE email = ?"
                    );
                    ps.setString(1, newName.trim());
                    ps.setString(2, email);
                    ps.executeUpdate();
                    session.setAttribute("userName", newName.trim());
                    request.setAttribute("success", "Name updated successfully.");
                }

            } else if ("updatePassword".equals(action)) {
                String currentPw = request.getParameter("currentPassword");
                String newPw     = request.getParameter("newPassword");
                String confirmPw = request.getParameter("confirmPassword");

                // Validate new password
                if (newPw == null || newPw.length() < 6) {
                    request.setAttribute("error", "New password must be at least 6 characters.");
                    doGet(request, response);
                    return;
                }

                // Passwords must match
                if (!newPw.equals(confirmPw)) {
                    request.setAttribute("error", "New passwords do not match.");
                    doGet(request, response);
                    return;
                }

                // New password must be DIFFERENT from current
                if (newPw.equals(currentPw)) {
                    request.setAttribute("error", "New password must be different from your current password.");
                    doGet(request, response);
                    return;
                }

                // Verify current password
                String hashedCurrent = LoginServlet.hashMD5(currentPw);
                PreparedStatement check = conn.prepareStatement(
                    "SELECT user_id FROM users WHERE email = ? AND password = ?"
                );
                check.setString(1, email);
                check.setString(2, hashedCurrent);
                ResultSet rs = check.executeQuery();

                if (!rs.next()) {
                    request.setAttribute("error", "Current password is incorrect.");
                    doGet(request, response);
                    return;
                }

                // Save new password
                String hashedNew = LoginServlet.hashMD5(newPw);
                PreparedStatement update = conn.prepareStatement(
                    "UPDATE users SET password = ? WHERE email = ?"
                );
                update.setString(1, hashedNew);
                update.setString(2, email);
                update.executeUpdate();
                request.setAttribute("success", "Password changed successfully.");
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Something went wrong. Please try again.");
        }

        doGet(request, response);
    }
}