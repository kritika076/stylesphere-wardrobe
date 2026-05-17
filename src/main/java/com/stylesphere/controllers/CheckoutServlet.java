package com.stylesphere.controllers;

import java.io.IOException;
import java.sql.*;
import java.time.LocalDate;
import java.util.Map;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import com.stylesphere.DBconfig.DBConfig;

@WebServlet("/checkout")
public class CheckoutServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // ✅ FIX: if redirected here with an error, go back to cart instead of
        //         showing the blank confirmation page
        String error = request.getParameter("error");
        if (error != null && !error.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/addItem?error=" + error);
            return;
        }

        request.getRequestDispatcher("/WEB-INF/pages/checkout.jsp")
               .forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws IOException, ServletException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        int userId = (Integer) session.getAttribute("userId");

        String total   = request.getParameter("total");
        String phone   = request.getParameter("phone");
        String address = request.getParameter("address");

        String redirect = request.getContextPath() + "/checkout?error=";

        // VALIDATION
        if (total == null || total.trim().isEmpty()) {
            response.sendRedirect(redirect + "Total+missing");
            return;
        }

        if (phone == null || !phone.matches("[0-9]{10}")) {
            response.sendRedirect(redirect + "Invalid+phone+number");
            return;
        }

        if (address == null || address.trim().length() < 5) {
            response.sendRedirect(redirect + "Invalid+address");
            return;
        }

        @SuppressWarnings("unchecked")
        Map<String, Integer> cart =
                (Map<String, Integer>) session.getAttribute("cart");

        @SuppressWarnings("unchecked")
        Map<String, Double> prices =
                (Map<String, Double>) session.getAttribute("prices");

        StringBuilder summary = new StringBuilder();

        if (cart != null && !cart.isEmpty()) {
            for (Map.Entry<String, Integer> entry : cart.entrySet()) {
                String item = entry.getKey();
                int    qty  = entry.getValue();
                double price = prices.getOrDefault(item, 0.0);

                summary.append(item)
                       .append(" x").append(qty)
                       .append(" (Rs ").append(String.format("%.0f", price)).append("), ");
            }
        }

        if (summary.length() > 2)
            summary.setLength(summary.length() - 2);

        LocalDate orderDate    = LocalDate.now();
        LocalDate deliveryDate = orderDate.plusDays(5);

        int orderId = 0;

        try (Connection conn = DBConfig.getConnection()) {

            PreparedStatement ps = conn.prepareStatement(
                "INSERT INTO orders(user_id, items_summary, total_price, order_date, delivery_date, status, phone, address) " +
                "VALUES (?,?,?,?,?,?,?,?)",
                Statement.RETURN_GENERATED_KEYS
            );

            ps.setInt(1, userId);
            ps.setString(2, summary.toString());
            ps.setDouble(3, Double.parseDouble(total.replace(",", "")));
            ps.setDate(4, Date.valueOf(orderDate));
            ps.setDate(5, Date.valueOf(deliveryDate));
            ps.setString(6, "Processing");
            ps.setString(7, phone);
            ps.setString(8, address);

            ps.executeUpdate();

            ResultSet keys = ps.getGeneratedKeys();
            if (keys.next()) orderId = keys.getInt(1);

        } catch (Exception e) {
            e.printStackTrace();
        }

        // Clear cart AFTER building summary
        session.removeAttribute("cart");
        session.removeAttribute("prices");

        // Pass data to confirmation page
        request.setAttribute("total",        total);
        request.setAttribute("orderId",      orderId);
        request.setAttribute("orderDate",    orderDate.toString());
        request.setAttribute("deliveryDate", deliveryDate.toString());
        request.setAttribute("summary",      summary.toString());

        request.getRequestDispatcher("/WEB-INF/pages/checkout.jsp")
               .forward(request, response);
    }
}