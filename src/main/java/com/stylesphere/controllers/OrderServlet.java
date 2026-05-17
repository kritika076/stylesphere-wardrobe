package com.stylesphere.controllers;

import java.io.IOException;
import java.sql.*;
import java.util.*;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import com.stylesphere.DBconfig.DBConfig;

/**
 * OrderServlet - shows all orders for the logged-in user
 */
@WebServlet("/orders")
public class OrderServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login");
            return;
        }

        int userId = (Integer) session.getAttribute("userId");

        List<Map<String, String>> orders = new ArrayList<>();

        try (Connection conn = DBConfig.getConnection()) {
            PreparedStatement ps = conn.prepareStatement(
                "SELECT order_id, items_summary, total_price, order_date, delivery_date, status " +
                "FROM orders WHERE user_id = ? ORDER BY created_at DESC"
            );
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Map<String, String> order = new LinkedHashMap<>();
                order.put("orderId",      String.valueOf(rs.getInt("order_id")));
                order.put("items",        rs.getString("items_summary"));
                order.put("total",        rs.getString("total_price"));
                order.put("orderDate",    rs.getString("order_date"));
                order.put("deliveryDate", rs.getString("delivery_date"));
                order.put("status",       rs.getString("status"));
                orders.add(order);
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Could not load orders.");
        }

        request.setAttribute("orders", orders);
        request.getRequestDispatcher("WEB-INF/pages/orders.jsp").forward(request, response);
    }
}