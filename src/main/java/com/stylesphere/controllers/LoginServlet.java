package com.stylesphere.controllers;

import java.io.IOException;
import java.security.MessageDigest;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.HashMap;
import java.util.Map;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import com.stylesphere.DBconfig.DBConfig;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private static final int  MAX_ATTEMPTS = 3;
    private static final long LOCKOUT_MS   = 60 * 1000;

    // ─────────────────────────────────────────────────────────
    // GET → show login page
    // ─────────────────────────────────────────────────────────
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session != null) {
            if ("true".equals(session.getAttribute("admin"))) {
                response.sendRedirect("admin");
                return;
            }
            if (session.getAttribute("user") != null) {
                String pendingName = (String) session.getAttribute("pending_item_name");
                response.sendRedirect(pendingName != null ? "addItem" : "dashboard");
                return;
            }
        }

        request.getRequestDispatcher("WEB-INF/pages/login.jsp").forward(request, response);
    }

    // ─────────────────────────────────────────────────────────
    // POST → authenticate
    // ─────────────────────────────────────────────────────────
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email    = request.getParameter("email");
        String password = request.getParameter("password");
        if (email    != null) email    = email.trim().toLowerCase();
        if (password != null) password = password.trim();

        HttpSession session = request.getSession();

        // ── ADMIN ─────────────────────────────────────────────────────────
        if ("admin@stylesphere.com".equals(email) && "admin123".equals(password)) {
            session.setAttribute("admin", "true");
            response.sendRedirect("admin");
            return;
        }

        // ── ATTEMPT / LOCKOUT MAPS ────────────────────────────────────────
        @SuppressWarnings("unchecked")
        Map<String, Integer> attemptMap =
            (Map<String, Integer>) session.getAttribute("loginAttemptMap");
        if (attemptMap == null) {
            attemptMap = new HashMap<>();
            session.setAttribute("loginAttemptMap", attemptMap);
        }

        @SuppressWarnings("unchecked")
        Map<String, Long> lockoutTimeMap =
            (Map<String, Long>) session.getAttribute("lockoutTimeMap");
        if (lockoutTimeMap == null) {
            lockoutTimeMap = new HashMap<>();
            session.setAttribute("lockoutTimeMap", lockoutTimeMap);
        }

        int  attempts    = attemptMap.getOrDefault(email, 0);
        long lockedSince = lockoutTimeMap.getOrDefault(email, 0L);
        long now         = System.currentTimeMillis();

        // ── CHECK / CLEAR EXPIRED LOCKOUT ─────────────────────────────────
        if (attempts >= MAX_ATTEMPTS && lockedSince > 0) {
            long elapsed   = now - lockedSince;
            long remaining = LOCKOUT_MS - elapsed;
            if (elapsed >= LOCKOUT_MS) {
                attemptMap.remove(email);
                lockoutTimeMap.remove(email);
                session.setAttribute("loginAttemptMap", attemptMap);
                session.setAttribute("lockoutTimeMap",  lockoutTimeMap);
                attempts = 0;
            } else {
                long secondsLeft = (remaining / 1000) + 1;
                request.setAttribute("error",
                    "🔒 Account locked. Try again in " + secondsLeft + " second(s), or use Forgot Password.");
                request.getRequestDispatcher("WEB-INF/pages/login.jsp").forward(request, response);
                return;
            }
        }

        // ── DB AUTH ───────────────────────────────────────────────────────
        String hashedPassword = hashMD5(password);

        try (Connection conn = DBConfig.getConnection()) {

            PreparedStatement ps = conn.prepareStatement(
                "SELECT user_id, name FROM users WHERE LOWER(TRIM(email)) = ? AND password = ?");
            ps.setString(1, email);
            ps.setString(2, hashedPassword);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                // ✅ SUCCESS
                attemptMap.remove(email);
                lockoutTimeMap.remove(email);
                session.setAttribute("loginAttemptMap", attemptMap);
                session.setAttribute("lockoutTimeMap",  lockoutTimeMap);

                int    userId   = rs.getInt("user_id");
                String userName = rs.getString("name");

                session.setAttribute("user",     email);
                session.setAttribute("userName", userName);
                session.setAttribute("userId",   userId);

                // ── LOAD SAVED CART FROM DB ───────────────────────────────
                if (session.getAttribute("cart") == null) {
                    AddItemServlet.loadCartFromDB(session, userId);
                }

                // ── READ PENDING ITEM ─────────────────────────────────────
                String pendingName     = (String) session.getAttribute("pending_item_name");
                String pendingCategory = (String) session.getAttribute("pending_category_id");
                String pendingColor    = (String) session.getAttribute("pending_color");
                String pendingPrice    = (String) session.getAttribute("pending_price");
                String pendingImage    = (String) session.getAttribute("pending_image");
                String redirectBack    = (String) session.getAttribute("redirect_after_login");

                boolean itemAdded = false;

                if (pendingName != null && !pendingName.isEmpty()) {
                    try {
                        int catId = AddItemServlet.resolveCategoryId(pendingCategory);
                        AddItemServlet.processItem(
                            session, email,
                            pendingName, pendingColor, pendingPrice,
                            catId, pendingImage);
                        itemAdded = true;
                    } catch (Exception ex) {
                        ex.printStackTrace();
                    }

                    session.removeAttribute("pending_item_name");
                    session.removeAttribute("pending_category_id");
                    session.removeAttribute("pending_color");
                    session.removeAttribute("pending_price");
                    session.removeAttribute("pending_image");
                    session.removeAttribute("redirect_after_login");
                }

                // ── REDIRECT ──────────────────────────────────────────────
                if (itemAdded) {
                    response.sendRedirect("addItem");
                } else if (redirectBack != null && !redirectBack.isEmpty()) {
                    response.sendRedirect(redirectBack);
                } else {
                    response.sendRedirect("dashboard");
                }

            } else {
                // ❌ WRONG CREDENTIALS
                attempts++;
                attemptMap.put(email, attempts);
                session.setAttribute("loginAttemptMap", attemptMap);

                int attemptsLeft = MAX_ATTEMPTS - attempts;
                if (attemptsLeft <= 0) {
                    lockoutTimeMap.put(email, now);
                    session.setAttribute("lockoutTimeMap", lockoutTimeMap);
                    request.setAttribute("error",
                        "🔒 Account locked for 1 minute after 3 failed attempts. Or use Forgot Password.");
                } else {
                    request.setAttribute("error",
                        "Invalid email or password. " + attemptsLeft + " attempt(s) remaining.");
                }
                request.getRequestDispatcher("WEB-INF/pages/login.jsp").forward(request, response);
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Something went wrong. Please try again.");
            request.getRequestDispatcher("WEB-INF/pages/login.jsp").forward(request, response);
        }
    }

    public static void clearLockout(HttpSession session, String email) {
        if (session == null || email == null) return;
        @SuppressWarnings("unchecked")
        Map<String, Integer> attemptMap =
            (Map<String, Integer>) session.getAttribute("loginAttemptMap");
        @SuppressWarnings("unchecked")
        Map<String, Long> lockoutTimeMap =
            (Map<String, Long>) session.getAttribute("lockoutTimeMap");
        if (attemptMap     != null) attemptMap.remove(email.trim().toLowerCase());
        if (lockoutTimeMap != null) lockoutTimeMap.remove(email.trim().toLowerCase());
        session.setAttribute("loginAttemptMap", attemptMap);
        session.setAttribute("lockoutTimeMap",  lockoutTimeMap);
    }

    public static String hashMD5(String input) {
        try {
            MessageDigest md = MessageDigest.getInstance("MD5");
            byte[] bytes = md.digest(input.getBytes());
            StringBuilder sb = new StringBuilder();
            for (byte b : bytes) sb.append(String.format("%02x", b));
            return sb.toString();
        } catch (Exception e) {
            return input;
        }
    }
}