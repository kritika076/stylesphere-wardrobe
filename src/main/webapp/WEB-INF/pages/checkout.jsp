<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Order Confirmed - StyleSphere</title>

<style>
html, body {
    min-height: 100vh;
    display: flex;
    flex-direction: column;
}

.page-container {
    flex: 1;
}

/* =========================
   BASE
========================= */
body {
    margin: 0;
    font-family: Arial, sans-serif;
    background: #F8F6FF;
}



/* =========================
   PAGE CONTAINER
========================= */
.page-container {
    padding: 50px 20px;
    display: flex;
    justify-content: center;
}

/* =========================
   CHECKOUT BOX
========================= */
.checkout-box {
    background: white;
    max-width: 600px;
    width: 100%;
    padding: 30px;
    border-radius: 16px;
    box-shadow: 0 6px 18px rgba(0,0,0,0.1);
    text-align: center;
}

/* TITLE */
.checkout-box h2 {
    color: #6A3DB8;
    margin-bottom: 10px;
}

/* INFO BOX */
.info-box {
    background: #F5F0FF;
    border-radius: 12px;
    padding: 20px;
    margin: 20px 0;
    text-align: left;
}

/* TOTAL */
.checkout-total {
    font-size: 22px;
    font-weight: bold;
    color: #6A3DB8;
    margin-top: 15px;
}

/* BUTTONS */
.btn {
    background:  #6A3DB8;
    color: white;
    text-decoration: none;
    padding: 12px;
    border-radius: 8px;
    display: inline-block;
    transition: 0.3s;
    text-align: center;
}

.btn:hover {
    background: #6d28d9;
}

/* SECOND BUTTON */
.btn-secondary {
    background:  #6A3DB8;
}

.btn-secondary:hover {
    background: #5b21b6;
}



</style>

</head>

<body>

<%@ include file="navbar.jsp" %>

<div class="page-container">

    <div class="checkout-box">

        
        <h2>Order Confirmed!</h2>

        <p style="color:#666;margin-bottom:20px;">
            Thank you for your purchase. Your order has been placed successfully.
        </p>

        <!-- INFO BOX -->
        <div class="info-box">

            <p style="font-size:13px;color:#666;margin-bottom:6px;">Order ID</p>
            <p style="font-weight:700;color:#7C3AED;font-size:16px;">
                #<%= request.getAttribute("orderId") != null ? request.getAttribute("orderId") : "-" %>
            </p>

            <p style="font-size:13px;color:#666;margin-top:15px;margin-bottom:6px;">Items</p>
            <p style="font-size:13px;color:#444;">
                <%= request.getAttribute("summary") != null ? request.getAttribute("summary") : "No items found" %>
            </p>

            <div style="display:flex;gap:30px;margin-top:16px;flex-wrap:wrap;">

                <div>
                    <p style="font-size:12px;color:#888;">Order Date</p>
                    <p style="font-weight:600;color:#333;">
                        <%= request.getAttribute("orderDate") != null ? request.getAttribute("orderDate") : "-" %>
                    </p>
                </div>

                <div>
                    <p style="font-size:12px;color:#888;">Expected Delivery</p>
                    <p style="font-weight:600;color:#10B981;">
                        <%= request.getAttribute("deliveryDate") != null ? request.getAttribute("deliveryDate") : "-" %>
                    </p>
                </div>

            </div>

        </div>

        <!-- TOTAL -->
        <div class="checkout-total">
            Rs <%= request.getAttribute("total") != null ? request.getAttribute("total") : "0" %>
        </div>

        <!-- BUTTONS -->
        <div style="display:flex;gap:12px;margin-top:20px;">

            <a href="<%=request.getContextPath()%>/orders"
               class="btn"
               style="flex:1;">
               Track My Order
            </a>

            <a href="<%=request.getContextPath()%>/dashboard"
               class="btn btn-secondary"
               style="flex:1;">
               Continue Shopping
            </a>

        </div>

    </div>

</div>

<%@ include file="bottom.jsp" %>

</body>
</html>