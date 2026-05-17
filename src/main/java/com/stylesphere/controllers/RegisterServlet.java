package com.stylesphere.controllers;

import java.io.IOException;
import java.security.MessageDigest;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import com.stylesphere.DBconfig.DBConfig;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("WEB-INF/pages/register.jsp")
               .forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name           = request.getParameter("name");
        String email          = request.getParameter("email");
        String password       = request.getParameter("password");
        String favoriteFlower = request.getParameter("favoriteFlower");

        // --- VALIDATION: name must not contain numbers ---
        if (name == null || name.trim().isEmpty() || name.matches(".*\\d.*")) {
            request.setAttribute("error", "Please enter a valid full name (no numbers allowed).");
            request.getRequestDispatcher("WEB-INF/pages/register.jsp").forward(request, response);
            return;
        }

        // --- VALIDATION: password length ---
        if (password == null || password.length() < 6) {
            request.setAttribute("error", "Password must be at least 6 characters long.");
            request.getRequestDispatcher("WEB-INF/pages/register.jsp").forward(request, response);
            return;
        }

        // --- VALIDATION: security question ---
        if (favoriteFlower == null || favoriteFlower.trim().isEmpty()) {
            request.setAttribute("error", "Please answer the security question.");
            request.getRequestDispatcher("WEB-INF/pages/register.jsp").forward(request, response);
            return;
        }

        try (Connection conn = DBConfig.getConnection()) {

            // --- CHECK DUPLICATE EMAIL ---
            PreparedStatement checkPs = conn.prepareStatement(
                "SELECT user_id FROM users WHERE email = ?"
            );
            checkPs.setString(1, email);
            ResultSet rs = checkPs.executeQuery();

            if (rs.next()) {
                request.setAttribute("error", "An account with this email already exists. Please login.");
                request.getRequestDispatcher("WEB-INF/pages/register.jsp").forward(request, response);
                return;
            }

            // --- HASH PASSWORD ---
            String hashedPassword = hashMD5(password);

            // --- INSERT USER with favorite_flower ---
            PreparedStatement ps = conn.prepareStatement(
                "INSERT INTO users(name, email, password, favorite_flower) VALUES (?, ?, ?, ?)"
            );
            ps.setString(1, name.trim());
            ps.setString(2, email.trim().toLowerCase());
            ps.setString(3, hashedPassword);
            ps.setString(4, favoriteFlower.trim().toLowerCase()); // store lowercase for easy comparison

            ps.executeUpdate();

            response.sendRedirect("login?registered=true");

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Something went wrong. Please try again.");
            request.getRequestDispatcher("WEB-INF/pages/register.jsp").forward(request, response);
        }
    }

    public static String hashMD5(String input) {
        try {
            MessageDigest md = MessageDigest.getInstance("MD5");
            byte[] bytes = md.digest(input.getBytes());
            StringBuilder sb = new StringBuilder();
            for (byte b : bytes) {
                sb.append(String.format("%02x", b));
            }
            return sb.toString();
        } catch (Exception e) {
            return input;
        }
    }
}