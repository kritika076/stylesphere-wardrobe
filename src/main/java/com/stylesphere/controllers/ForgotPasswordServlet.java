package com.stylesphere.controllers;

import java.io.IOException;
import java.sql.*;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import com.stylesphere.DBconfig.DBConfig;

@WebServlet("/forgot-password")
public class ForgotPasswordServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("WEB-INF/pages/forgotPassword.jsp")
               .forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        // ── STEP 1: verify email exists ───────────────────────────────────
        if ("verify".equals(action)) {

            String email = request.getParameter("email");
            if (email != null) email = email.trim().toLowerCase();

            try (Connection conn = DBConfig.getConnection()) {

                PreparedStatement ps = conn.prepareStatement(
                    "SELECT user_id FROM users WHERE LOWER(TRIM(email)) = ?"
                );
                ps.setString(1, email);
                ResultSet rs = ps.executeQuery();

                if (rs.next()) {
                    // email found — go to security question step
                    request.setAttribute("email", email);
                    request.setAttribute("step",  "question");
                } else {
                    request.setAttribute("error", "No account found with that email address.");
                    request.setAttribute("step",  "verify");
                }

            } catch (Exception e) {
                e.printStackTrace();
                request.setAttribute("error", "Something went wrong. Please try again.");
                request.setAttribute("step",  "verify");
            }

            request.getRequestDispatcher("WEB-INF/pages/forgotPassword.jsp")
                   .forward(request, response);
        }

        // ── STEP 2: check security question answer ────────────────────────
        else if ("checkQuestion".equals(action)) {

            String email          = request.getParameter("email");
            String favoriteFlower = request.getParameter("favoriteFlower");

            if (email          != null) email          = email.trim().toLowerCase();
            if (favoriteFlower != null) favoriteFlower = favoriteFlower.trim().toLowerCase();

            try (Connection conn = DBConfig.getConnection()) {

                PreparedStatement ps = conn.prepareStatement(
                    "SELECT favorite_flower FROM users WHERE LOWER(TRIM(email)) = ?"
                );
                ps.setString(1, email);
                ResultSet rs = ps.executeQuery();

                if (rs.next()) {
                    String stored = rs.getString("favorite_flower");
                    if (stored != null) stored = stored.trim().toLowerCase();

                    if (stored != null && stored.equals(favoriteFlower)) {
                        // correct answer — go to reset step
                        request.setAttribute("email", email);
                        request.setAttribute("step",  "reset");
                    } else {
                        request.setAttribute("error", "Incorrect answer. Please try again.");
                        request.setAttribute("email", email);
                        request.setAttribute("step",  "question");
                    }
                } else {
                    request.setAttribute("error", "Account not found.");
                    request.setAttribute("step",  "verify");
                }

            } catch (Exception e) {
                e.printStackTrace();
                request.setAttribute("error", "Something went wrong. Please try again.");
                request.setAttribute("email", email);
                request.setAttribute("step",  "question");
            }

            request.getRequestDispatcher("WEB-INF/pages/forgotPassword.jsp")
                   .forward(request, response);
        }

        // ── STEP 3: save new password ─────────────────────────────────────
        else if ("reset".equals(action)) {

            String email     = request.getParameter("email");
            String newPw     = request.getParameter("newPassword");
            String confirmPw = request.getParameter("confirmPassword");

            if (email != null) email = email.trim().toLowerCase();

            if (newPw == null || newPw.length() < 6) {
                request.setAttribute("error", "Password must be at least 6 characters.");
                request.setAttribute("step",  "reset");
                request.setAttribute("email", email);
                request.getRequestDispatcher("WEB-INF/pages/forgotPassword.jsp")
                       .forward(request, response);
                return;
            }

            if (!newPw.equals(confirmPw)) {
                request.setAttribute("error", "Passwords do not match. Please try again.");
                request.setAttribute("step",  "reset");
                request.setAttribute("email", email);
                request.getRequestDispatcher("WEB-INF/pages/forgotPassword.jsp")
                       .forward(request, response);
                return;
            }

            try (Connection conn = DBConfig.getConnection()) {

                String hashed = LoginServlet.hashMD5(newPw);

                PreparedStatement ps = conn.prepareStatement(
                    "UPDATE users SET password = ? WHERE LOWER(TRIM(email)) = ?"
                );
                ps.setString(1, hashed);
                ps.setString(2, email);
                ps.executeUpdate();

                // Clear lockout so user can login immediately
                HttpSession session = request.getSession(false);
                LoginServlet.clearLockout(session, email);

                response.sendRedirect("login?reset=true");

            } catch (Exception e) {
                e.printStackTrace();
                request.setAttribute("error", "Something went wrong. Please try again.");
                request.setAttribute("step",  "reset");
                request.setAttribute("email", email);
                request.getRequestDispatcher("WEB-INF/pages/forgotPassword.jsp")
                       .forward(request, response);
            }
        }
    }
}