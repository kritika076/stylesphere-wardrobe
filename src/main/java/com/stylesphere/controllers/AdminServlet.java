
package com.stylesphere.controllers;

import java.io.IOException;
import java.sql.*;
import java.util.*;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import com.stylesphere.DBconfig.DBConfig;

@WebServlet("/admin/*")
public class AdminServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

    	HttpSession session = request.getSession(false);

    	if (session == null || session.getAttribute("admin") == null) {

    	    response.sendRedirect(
    	        request.getContextPath() + "/login"
    	    );
    	    return;
    	}

        // ================= PAGE ROUTING =================

        String path = request.getPathInfo();

        String page;

        if (path == null || path.equals("/")) {
            page = "dashboard";
        } else {
            page = path.substring(1);
        }

        try (Connection conn = DBConfig.getConnection()) {

            // ================= COUNTS =================

            int userCount = getCount(conn, "users");
            int itemCount = getCount(conn, "wardrobe_items");
            int categoryCount = getCount(conn, "categories");
            int messageCount = getCount(conn, "contact_messages");

            int orderCount = 0;
            double totalRevenue = 0;

            try {

                PreparedStatement ps = conn.prepareStatement(
                        "SELECT COUNT(*), IFNULL(SUM(total_price),0) FROM orders"
                );

                ResultSet rs = ps.executeQuery();

                if (rs.next()) {

                    orderCount = rs.getInt(1);
                    totalRevenue = rs.getDouble(2);

                }

            } catch (Exception ignored) {}

            // ================= USERS =================

            List<String[]> users = new ArrayList<>();

            PreparedStatement pu = conn.prepareStatement(
                    "SELECT user_id, name, email, IFNULL(role,'user') " +
                    "FROM users ORDER BY user_id DESC"
            );

            ResultSet ru = pu.executeQuery();

            while (ru.next()) {

                users.add(new String[]{

                        ru.getString(1),
                        ru.getString(2),
                        ru.getString(3),
                        ru.getString(4)

                });

            }

            // ================= ITEMS =================

            List<String[]> items = new ArrayList<>();

            PreparedStatement pi = conn.prepareStatement(

                    "SELECT w.item_id, w.item_name, w.color, w.price, c.category_name " +
                    "FROM wardrobe_items w " +
                    "LEFT JOIN categories c ON w.category_id=c.category_id " +
                    "ORDER BY w.item_id DESC"

            );

            ResultSet ri = pi.executeQuery();

            while (ri.next()) {

                items.add(new String[]{

                        ri.getString(1),
                        ri.getString(2),
                        ri.getString(3),
                        ri.getString(4),
                        ri.getString(5)

                });

            }

            // ================= CATEGORIES =================

            List<String[]> categories = new ArrayList<>();

            PreparedStatement pc = conn.prepareStatement(
                    "SELECT category_id, category_name FROM categories"
            );

            ResultSet rc = pc.executeQuery();

            while (rc.next()) {

                categories.add(new String[]{

                        rc.getString(1),
                        rc.getString(2)

                });

            }

            // ================= ORDERS =================

            List<String[]> orders = new ArrayList<>();
            List<String[]> recentOrders = new ArrayList<>();

            try {

                PreparedStatement po = conn.prepareStatement(

                        "SELECT o.order_id, u.name, u.email, " +
                        "o.items_summary, o.total_price, " +
                        "o.order_date, o.delivery_date, o.status " +
                        "FROM orders o " +
                        "JOIN users u ON o.user_id=u.user_id " +
                        "ORDER BY o.order_id DESC"

                );

                ResultSet ro = po.executeQuery();

                while (ro.next()) {

                    String[] row = new String[]{

                            ro.getString(1),
                            ro.getString(2),
                            ro.getString(3),
                            ro.getString(4),
                            ro.getString(5),
                            ro.getString(6),
                            ro.getString(7),
                            ro.getString(8)

                    };

                    orders.add(row);

                    if (recentOrders.size() < 5) {

                        recentOrders.add(new String[]{

                                ro.getString(1),
                                ro.getString(2),
                                ro.getString(5),
                                ro.getString(8),
                                ro.getString(6)

                        });

                    }

                }

            } catch (Exception ignored) {}

            // ================= MESSAGES =================

            List<String[]> messages = new ArrayList<>();

            try {

                PreparedStatement pm = conn.prepareStatement(

                        "SELECT message_id, name, email, subject, message, sent_at " +
                        "FROM contact_messages ORDER BY message_id DESC"

                );

                ResultSet rm = pm.executeQuery();

                while (rm.next()) {

                    messages.add(new String[]{

                            rm.getString(1),
                            rm.getString(2),
                            rm.getString(3),
                            rm.getString(4),
                            rm.getString(5),
                            rm.getString(6)

                    });

                }

            } catch (Exception ignored) {}

            // ================= SET ATTRIBUTES =================

            request.setAttribute("userCount", userCount);
            request.setAttribute("itemCount", itemCount);
            request.setAttribute("categoryCount", categoryCount);
            request.setAttribute("orderCount", orderCount);
            request.setAttribute("messageCount", messageCount);

            request.setAttribute(
                    "totalRevenue",
                    String.format("%.0f", totalRevenue)
            );

            request.setAttribute("users", users);
            request.setAttribute("items", items);
            request.setAttribute("categories", categories);
            request.setAttribute("orders", orders);
            request.setAttribute("messages", messages);
            request.setAttribute("recentOrders", recentOrders);

        } catch (Exception e) {

            e.printStackTrace();

        }

        // ================= JSP ROUTING =================

        String jsp;

        switch (page) {

        case "dashboard":
            jsp = "/WEB-INF/pages/adminDashboard.jsp";
            break;

        case "users":
            jsp = "/WEB-INF/pages/adminUser.jsp";
            break;

        case "items":
            jsp = "/WEB-INF/pages/adminItems.jsp";
            break;

        case "categories":
            jsp = "/WEB-INF/pages/categories.jsp";
            break;

        case "orders":
            jsp = "/WEB-INF/pages/adminOrders.jsp";
            break;

        case "messages":
            jsp = "/WEB-INF/pages/adminMessage.jsp";
            break;

        case "add-item":
            jsp = "/WEB-INF/pages/adminAddItem.jsp";
            break;

        default:
            jsp = "/WEB-INF/pages/adminDashboard.jsp";
    }

        request.getRequestDispatcher(jsp).forward(request, response);

    }

    // ================= COUNT METHOD =================

    private int getCount(Connection conn, String table) {

        try {

            PreparedStatement ps = conn.prepareStatement(
                    "SELECT COUNT(*) FROM " + table
            );

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                return rs.getInt(1);
            }

        } catch (Exception e) {

            e.printStackTrace();

        }

        return 0;

    }

    // ================= POST =================

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("admin") == null) {

            response.sendRedirect(request.getContextPath() + "/login");
            return;

        }

        String action = request.getParameter("action");

        String page = request.getParameter("page");

        if (page == null) {
            page = "dashboard";
        }

        try (Connection conn = DBConfig.getConnection()) {

            switch (action) {

                // ================= ADD ITEM =================

                case "addItem":

                    PreparedStatement ps1 = conn.prepareStatement(

                            "INSERT INTO wardrobe_items" +
                            "(item_name,color,price,category_id,user_id) " +
                            "VALUES (?,?,?,?,1)"

                    );

                    ps1.setString(1, request.getParameter("item_name"));
                    ps1.setString(2, request.getParameter("color"));

                    ps1.setDouble(
                            3,
                            Double.parseDouble(request.getParameter("price"))
                    );

                    ps1.setInt(
                            4,
                            Integer.parseInt(request.getParameter("category_id"))
                    );

                    ps1.executeUpdate();

                    break;

                // ================= DELETE ITEM =================

                case "deleteItem":

                    PreparedStatement ps2 = conn.prepareStatement(
                            "DELETE FROM wardrobe_items WHERE item_id=?"
                    );

                    ps2.setInt(
                            1,
                            Integer.parseInt(request.getParameter("item_id"))
                    );

                    ps2.executeUpdate();

                    break;

                // ================= ADD CATEGORY =================

                case "addCategory":

                    PreparedStatement ps3 = conn.prepareStatement(
                            "INSERT INTO categories(category_name) VALUES (?)"
                    );

                    ps3.setString(
                            1,
                            request.getParameter("category_name")
                    );

                    ps3.executeUpdate();

                    break;

                // ================= DELETE CATEGORY =================

                case "deleteCategory":

                    PreparedStatement ps4 = conn.prepareStatement(
                            "DELETE FROM categories WHERE category_id=?"
                    );

                    ps4.setInt(
                            1,
                            Integer.parseInt(request.getParameter("category_id"))
                    );

                    ps4.executeUpdate();

                    break;

                // ================= DELETE USER =================

                case "deleteUser":

                    int userId = Integer.parseInt(
                            request.getParameter("user_id")
                    );

                    // delete user's orders first
                    PreparedStatement d1 = conn.prepareStatement(
                            "DELETE FROM orders WHERE user_id=?"
                    );

                    d1.setInt(1, userId);
                    d1.executeUpdate();

                    // delete wardrobe items
                    PreparedStatement d2 = conn.prepareStatement(
                            "DELETE FROM wardrobe_items WHERE user_id=?"
                    );

                    d2.setInt(1, userId);
                    d2.executeUpdate();

                    // finally delete user
                    PreparedStatement d3 = conn.prepareStatement(
                            "DELETE FROM users WHERE user_id=?"
                    );

                    d3.setInt(1, userId);
                    d3.executeUpdate();

                    break;

                // ================= UPDATE ORDER =================

                case "updateOrderStatus":

                    PreparedStatement ps6 = conn.prepareStatement(
                            "UPDATE orders SET status=? WHERE order_id=?"
                    );

                    ps6.setString(
                            1,
                            request.getParameter("status")
                    );

                    ps6.setInt(
                            2,
                            Integer.parseInt(request.getParameter("order_id"))
                    );

                    ps6.executeUpdate();

                    break;

                // ================= DELETE MESSAGE =================

                case "deleteMessage":

                    PreparedStatement ps7 = conn.prepareStatement(
                            "DELETE FROM contact_messages WHERE message_id=?"
                    );

                    ps7.setInt(
                            1,
                            Integer.parseInt(request.getParameter("message_id"))
                    );

                    ps7.executeUpdate();

                    break;

            }

        } catch (Exception e) {

            e.printStackTrace();

        }

        // ================= REDIRECT =================

        response.sendRedirect(
                request.getContextPath() + "/admin/" + page
        );

    }
}


