package com.stylesphere.controllers;

import java.io.IOException;
import java.sql.*;
import java.util.*;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import com.stylesphere.DBconfig.DBConfig;

@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        

        String category = request.getParameter("category"); // tops / bottoms / shoes

        // ─────────────────────────────
        // LOAD PRODUCTS FROM DB
        // ─────────────────────────────
        List<Map<String, String>> products = new ArrayList<>();

        try {
            Connection conn = DBConfig.getConnection();

            PreparedStatement ps;
            if (category != null && !category.isEmpty()) {
                ps = conn.prepareStatement(
                    "SELECT id, item_name, category, color, price, image, description FROM products WHERE category = ?");
                ps.setString(1, category);
            } else {
                ps = conn.prepareStatement(
                    "SELECT id, item_name, category, color, price, image, description FROM products");
            }

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Map<String, String> p = new HashMap<>();
                p.put("id",          String.valueOf(rs.getInt("id")));
                p.put("item_name",   rs.getString("item_name"));
                p.put("category",    rs.getString("category"));
                p.put("color",       rs.getString("color"));
                p.put("price",       String.valueOf(rs.getDouble("price")));
                p.put("image",       rs.getString("image"));
                p.put("description", rs.getString("description"));
                products.add(p);
            }

            rs.close();
            ps.close();
            conn.close();

        } catch (Exception e) {
            System.err.println("Dashboard DB error: " + e.getMessage());
            e.printStackTrace();
        }

        request.setAttribute("products", products);
        request.setAttribute("category", category);
        request.getRequestDispatcher("/WEB-INF/pages/dashboard.jsp").forward(request, response);
    }
}