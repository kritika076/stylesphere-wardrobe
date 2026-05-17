<!-- ========================= adminOrders.jsp ========================= -->
<%@ page import="java.util.*" %>

<%
List<String[]> orders=(List<String[]>)request.getAttribute("orders");
String pageName="orders";
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Orders</title>

<style>

/* ONLY STATUS COLORS ADDED */

.status{
    padding:5px 10px;
    border-radius:20px;
    font-size:12px;
    font-weight:600;
    display:inline-block;
}

.processing{
    background:#e5e7eb;
    color:#374151;
}

.shipped{
    background:#fef3c7;
    color:#92400e;
}

.delivered{
    background:#dcfce7;
    color:#166534;
}

.cancelled{
    background:#fee2e2;
    color:#991b1b;
}

</style>

</head>
<body>

<%@ include file="sidebar.jsp" %>

<div class="main">

    <div class="topbar">
        <h1>Orders</h1>
        <p>Manage customer orders</p>
    </div>

    <div class="table-box">

        <table>

            <tr>
                <th>ID</th>
                <th>Customer</th>
                <th>Total</th>
                <th>Status</th>
                <th>Update</th>
            </tr>

            <% for(String[] o:orders){ %>

            <tr>

                <td>#<%=o[0]%></td>
                <td><%=o[1]%></td>
                <td>Rs <%=o[4]%></td>

                <!-- STATUS COLOR ADDED ONLY -->
                <td>

                <%
                String statusClass = "processing";

                if(o[7].equalsIgnoreCase("Shipped")){
                    statusClass = "shipped";
                }
                else if(o[7].equalsIgnoreCase("Delivered")){
                    statusClass = "delivered";
                }
                else if(o[7].equalsIgnoreCase("Cancelled")){
                    statusClass = "cancelled";
                }
                %>

                <span class="status <%=statusClass%>">
                    <%=o[7]%>
                </span>

                </td>

                <td>

                    <form method="post"
                    action="<%=request.getContextPath()%>/admin">

                        <input type="hidden"
                        name="action"
                        value="updateOrderStatus">

                        <input type="hidden"
                        name="order_id"
                        value="<%=o[0]%>">

                        <input type="hidden"
                        name="page"
                        value="orders">

                        <select name="status">

                            <option>Processing</option>
                            <option>Shipped</option>
                            <option>Delivered</option>
                            <option>Cancelled</option>

                        </select>

                        <button class="btn save-btn">
                            Save
                        </button>

                    </form>

                </td>

            </tr>

            <% } %>

        </table>

    </div>

</div>
<%@ include file="footer.jsp" %>
</body>
</html>