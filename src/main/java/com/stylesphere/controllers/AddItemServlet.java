package com.stylesphere.controllers;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.HashMap;
import java.util.Map;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import com.stylesphere.DBconfig.DBConfig;

@WebServlet("/addItem")
public class AddItemServlet extends HttpServlet {

    // ─────────────────────────────────────────────────────────
    // GET → show cart page (login required)
    // ─────────────────────────────────────────────────────────
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login");
            return;
        }
        request.getRequestDispatcher("/WEB-INF/pages/addItem.jsp")
               .forward(request, response);
    }

    // ─────────────────────────────────────────────────────────
    // POST → add item (save pending to session if not logged in)
    // ─────────────────────────────────────────────────────────
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        String userEmail    = (String) session.getAttribute("user");

        String itemName  = request.getParameter("item_name");
        String color     = request.getParameter("color");
        String priceStr  = request.getParameter("price");
        String catParam  = request.getParameter("category_id");
        String image     = request.getParameter("image");
        if (image == null) image = "default.jpg";

        int resolvedCatId = resolveCategoryId(catParam);

        // ── NOT LOGGED IN → save pending, redirect to login ───────────────
        if (userEmail == null) {
            session.setAttribute("pending_item_name",    itemName);
            session.setAttribute("pending_category_id",  String.valueOf(resolvedCatId));
            session.setAttribute("pending_color",        color);
            session.setAttribute("pending_price",        priceStr);
            session.setAttribute("pending_image",        image);
            session.setAttribute("redirect_after_login", "addItem");
            response.sendRedirect("login");
            return;
        }

        // ── LOGGED IN → process item ──────────────────────────────────────
        processItem(session, userEmail, itemName, color, priceStr, resolvedCatId, image);
        response.sendRedirect("addItem");
    }

    // ─────────────────────────────────────────────────────────
    // processItem — called by doPost and LoginServlet
    // ─────────────────────────────────────────────────────────
    public static void processItem(HttpSession session,
                                   String userEmail,
                                   String itemName,
                                   String color,
                                   String priceStr,
                                   int categoryId,
                                   String image) {

        if (image == null || image.isEmpty()) image = "default.jpg";

        double priceValue = 3000;
        try { priceValue = Double.parseDouble(priceStr); } catch (Exception ignored) {}

        int userId = 0;

        // ── DB: get user_id + insert into wardrobe_items ──────────────────
        try {
            Connection conn = DBConfig.getConnection();

            // Get user_id
            PreparedStatement psUser = conn.prepareStatement(
                "SELECT user_id FROM users WHERE email = ?");
            psUser.setString(1, userEmail);
            ResultSet rs = psUser.executeQuery();
            if (rs.next()) userId = rs.getInt("user_id");
            rs.close();
            psUser.close();

            // Insert into wardrobe_items
            PreparedStatement psW = conn.prepareStatement(
                "INSERT INTO wardrobe_items(user_id, item_name, category_id, color, price) " +
                "VALUES (?, ?, ?, ?, ?)");
            psW.setInt(1,    userId);
            psW.setString(2, itemName);
            psW.setInt(3,    categoryId);
            psW.setString(4, color);
            psW.setDouble(5, priceValue);
            psW.executeUpdate();
            psW.close();
            conn.close();

        } catch (Exception e) {
            System.err.println("DB insert failed: " + e.getMessage());
            e.printStackTrace();
        }

        // ── SESSION CART ──────────────────────────────────────────────────
        @SuppressWarnings("unchecked")
        Map<String, Integer> cart =
            (Map<String, Integer>) session.getAttribute("cart");
        if (cart == null) cart = new HashMap<>();

        @SuppressWarnings("unchecked")
        Map<String, Double> prices =
            (Map<String, Double>) session.getAttribute("prices");
        if (prices == null) prices = new HashMap<>();

        @SuppressWarnings("unchecked")
        Map<String, String> cartImages =
            (Map<String, String>) session.getAttribute("cartImages");
        if (cartImages == null) cartImages = new HashMap<>();

        String key = itemName + " (" + color + ") - RS" + priceValue;
        cart.put(key,       cart.getOrDefault(key, 0) + 1);
        prices.put(key,     priceValue);
        cartImages.put(key, image);

        session.setAttribute("cart",       cart);
        session.setAttribute("prices",     prices);
        session.setAttribute("cartImages", cartImages);
    }

    // ─────────────────────────────────────────────────────────
    // loadCartFromDB — called by LoginServlet after login
    // ─────────────────────────────────────────────────────────
    public static void loadCartFromDB(HttpSession session, int userId) {
        Map<String, Integer> cart       = new HashMap<>();
        Map<String, Double>  prices     = new HashMap<>();
        Map<String, String>  cartImages = new HashMap<>();

        try {
            Connection conn = DBConfig.getConnection();
            PreparedStatement ps = conn.prepareStatement(
                "SELECT item_name, color, price FROM wardrobe_items WHERE user_id = ?");
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                String key = rs.getString("item_name") +
                             " (" + rs.getString("color") + ") - RS" +
                             rs.getDouble("price");
                cart.put(key,       cart.getOrDefault(key, 0) + 1);
                prices.put(key,     rs.getDouble("price"));
                cartImages.put(key, "default.jpg");
            }
            rs.close();
            ps.close();
            conn.close();
        } catch (Exception e) {
            System.err.println("Cart load failed: " + e.getMessage());
        }

        session.setAttribute("cart",       cart);
        session.setAttribute("prices",     prices);
        session.setAttribute("cartImages", cartImages);
    }

    // ─────────────────────────────────────────────────────────
    // resolveCategoryId
    // ─────────────────────────────────────────────────────────
    public static int resolveCategoryId(String cat) {
        if (cat == null) return 6;
        switch (cat.toLowerCase().trim()) {
            case "tops":    case "top":    case "6": return 6;
            case "bottoms": case "bottom": case "2": return 2;
            case "shoes":   case "shoe":   case "3": return 3;
            default: return 6;
        }
    }
}