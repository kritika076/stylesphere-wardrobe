<%@ page import="java.util.*" contentType="text/html;charset=UTF-8" %>
<%
List<Map<String, String>> orders = (List<Map<String, String>>) request.getAttribute("orders");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>My Orders - StyleSphere</title>
<style>

/* =========================
   BASE LAYOUT
========================= */
body {
    margin: 0;
    font-family: Arial, sans-serif;
    background: #F8F6FF;
}



.page-container {
    padding: 30px;
    text-align: center;
}

/* =========================
   ERROR MESSAGE
========================= */
.error-msg {
    color: #dc2626;
    background: #fee2e2;
    padding: 10px;
    border-radius: 8px;
    display: inline-block;
}

/* =========================
   NO ORDERS BOX
========================= */
.no-orders {
    background: white;
    padding: 40px;
    border-radius: 14px;
    display: inline-block;
    box-shadow: 0 4px 15px rgba(0,0,0,0.08);
    margin-top: 30px;
}

.no-orders h3 {
    margin: 10px 0;
    color: #333;
}

.no-orders p {
    color: #777;
}

/* =========================
   ORDER CARD
========================= */
.order-card {
    background: white;
    max-width: 700px;
    margin: 20px auto;
    padding: 20px;
    border-radius: 14px;
    box-shadow: 0 4px 14px rgba(0,0,0,0.08);
    text-align: left;
    transition: 0.3s;
}

.order-card:hover {
    transform: translateY(-3px);
}

/* =========================
   HEADER
========================= */
.order-header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 15px;
}

.order-id {
    font-weight: bold;
    color: #333;
    font-size: 16px;
}

/* =========================
   STATUS BADGES
========================= */
.order-status {
    padding: 5px 12px;
    border-radius: 20px;
    font-size: 12px;
    font-weight: bold;
    color: white;
}

.status-processing {
    background: #f59e0b;
}

.status-shipped {
    background: #3b82f6;
}

.status-delivered {
    background: #10b981;
}

/* =========================
   ITEMS SECTION
========================= */
.order-items-list {
    background: #f9f9ff;
    padding: 10px;
    border-radius: 8px;
    margin-bottom: 15px;
    color: #444;
}

/* =========================
   DATES
========================= */
.order-dates {
    display: flex;
    justify-content: space-between;
    margin-bottom: 15px;
    font-size: 14px;
}

.order-date-item {
    flex: 1;
}

/* =========================
   TOTAL
========================= */
.order-total-row {
    display: flex;
    justify-content: space-between;
    padding-top: 12px;
    border-top: 1px solid #eee;
    font-weight: bold;
    color: #7C3AED;
}

/* =========================
   BUTTON (SHOP NOW)
========================= */
.btn {
    background: #7C3AED;
    color: white;
    border: none;
    padding: 10px 20px;
    border-radius: 8px;
    text-decoration: none;
    display: inline-block;
    transition: 0.3s;
}

.btn:hover {
    background: #6d28d9;
}



</style>
</head>
<body>
<%@ include file="navbar.jsp" %>
<div class="page-container">

    <h2 style="color:#7C3AED;margin-bottom:24px;">My Orders</h2>

    <% if (request.getAttribute("error") != null) { %>
        <p class="error-msg"><%= request.getAttribute("error") %></p>
    <% } %>

    <% if (orders == null || orders.isEmpty()) { %>
        <div class="no-orders">
            <div style="font-size:64px;margin-bottom:16px;">&#128722;</div>
            <h3>No orders yet</h3>
            <p>You have not placed any orders. Start shopping!</p>
            <a href="<%=request.getContextPath()%>/dashboard" class="btn" style="width:auto;padding:10px 28px;margin-top:20px;display:inline-block;">Shop Now</a>
        </div>
    <% } else { %>
        <% for (Map<String, String> order : orders) {
            String status = order.get("status");
            String statusClass = "status-processing";
            if ("Shipped".equals(status))   statusClass = "status-shipped";
            if ("Delivered".equals(status)) statusClass = "status-delivered";
        %>
        <div class="order-card">
            <div class="order-header">
                <span class="order-id">Order #<%= order.get("orderId") %></span>
                <span class="order-status <%= statusClass %>"><%= status %></span>
            </div>

            <div class="order-items-list">
                <p><strong>Items:</strong> <%= order.get("items") %></p>
            </div>

            <div class="order-dates">
                <div class="order-date-item">
                    <strong>Order Date</strong>
                    <%= order.get("orderDate") %>
                </div>
                <div class="order-date-item">
                    <strong>Expected Delivery</strong>
                    <span style="color:#059669;font-weight:600;"><%= order.get("deliveryDate") %></span>
                </div>
            </div>

            <div class="order-total-row">
                <span>Total Paid</span>
                <span>Rs <%= order.get("total") %></span>
            </div>
        </div>
        <% } %>
    <% } %>

</div>
<%@ include file="bottom.jsp" %>
</body>
</html>
