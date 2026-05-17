<!-- ========================= adminDashboard.jsp ========================= -->
<%@ page import="java.util.*"%>
<%
List<String[]> recentOrders = (List<String[]>) request.getAttribute("recentOrders");
List<String[]> users = (List<String[]>) request.getAttribute("users");

int userCount = (Integer) request.getAttribute("userCount");
int itemCount = (Integer) request.getAttribute("itemCount");
int orderCount = (Integer) request.getAttribute("orderCount");
String totalRevenue = (String) request.getAttribute("totalRevenue");

String pageName = "dashboard";
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Dashboard</title>

<style>

/* ONLY STATUS COLORS ADDED */
.status {
	padding: 5px 10px;
	border-radius: 20px;
	font-size: 12px;
	font-weight: 600;
	display: inline-block;
}

.processing {
	background: #e5e7eb;
	color: #374151;
}

.shipped {
	background: #fef3c7;
	color: #92400e;
}

.delivered {
	background: #dcfce7;
	color: #166534;
}

.cancelled {
	background: #fee2e2;
	color: #991b1b;
}
</style>

</head>
<body>

	<%@ include file="sidebar.jsp"%>

	<div class="main">

		<div class="topbar">
			<h1>Dashboard</h1>
			<p>Welcome back admin</p>
		</div>

		<div class="cards">

			<div class="card">
				<h2><%=userCount%></h2>
				<p>Total Users</p>
			</div>

			<div class="card">
				<h2><%=itemCount%></h2>
				<p>Total Items</p>
			</div>

			<div class="card">
				<h2><%=orderCount%></h2>
				<p>Total Orders</p>
			</div>

			<div class="card">
				<h2>
					Rs
					<%=totalRevenue%></h2>
				<p>Total Revenue</p>
			</div>

		</div>

		<div class="table-box">

			<h3 style="margin-bottom: 20px;">Recent Orders</h3>

			<table>

				<tr>
					<th>ID</th>
					<th>Customer</th>
					<th>Amount</th>
					<th>Status</th>
				</tr>

				<%
				for (String[] o : recentOrders) {
				%>

				<tr>

					<td>#<%=o[0]%></td>
					<td><%=o[1]%></td>
					<td>Rs <%=o[2]%></td>

					<!-- STATUS COLOR ADDED ONLY -->
					<td>
						<%
						String statusClass = "processing";

						if (o[3].equalsIgnoreCase("Shipped")) {
							statusClass = "shipped";
						} else if (o[3].equalsIgnoreCase("Delivered")) {
							statusClass = "delivered";
						} else if (o[3].equalsIgnoreCase("Cancelled")) {
							statusClass = "cancelled";
						}
						%> <span class="status <%=statusClass%>"> <%=o[3]%>
					</span>

					</td>

				</tr>

				<%
				}
				%>

			</table>

		</div>

	</div>
<%@ include file="footer.jsp" %>
</body>
</html>