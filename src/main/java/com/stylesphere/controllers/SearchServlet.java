package com.stylesphere.controllers;

import java.io.IOException;
import java.sql.*;
import java.util.*;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import com.stylesphere.DBconfig.DBConfig;

@WebServlet("/search")
public class SearchServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String keyword = request.getParameter("q");
        if (keyword == null) keyword = "";
        keyword = keyword.trim();

        List<Map<String, String>> results = new ArrayList<>();

        try {
            Connection conn = DBConfig.getConnection();
            PreparedStatement ps;

            if (keyword.isEmpty()) {
                // No keyword → show all products
                ps = conn.prepareStatement(
                    "SELECT id, item_name, category, color, price, image, description " +
                    "FROM products ORDER BY id DESC");
            } else {
                // Keyword → filter by name, color, or category
                ps = conn.prepareStatement(
                    "SELECT id, item_name, category, color, price, image, description " +
                    "FROM products " +
                    "WHERE LOWER(item_name) LIKE ? OR LOWER(color) LIKE ? OR LOWER(category) LIKE ?");
                String like = "%" + keyword.toLowerCase() + "%";
                ps.setString(1, like);
                ps.setString(2, like);
                ps.setString(3, like);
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
                results.add(p);
            }

            rs.close();
            ps.close();
            conn.close();

        } catch (Exception e) {
            System.err.println("Search DB error: " + e.getMessage());
            e.printStackTrace();
        }

        request.setAttribute("results", results);
        request.setAttribute("keyword", keyword);
        request.getRequestDispatcher("/WEB-INF/pages/search.jsp").forward(request, response);
    }
}