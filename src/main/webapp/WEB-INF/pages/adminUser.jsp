<!-- ========================= adminUser.jsp ========================= -->
<%@ page import="java.util.*" %>

<%
List<String[]> users=(List<String[]>)request.getAttribute("users");
String pageName="users";
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Users</title>
</head>
<body>

<%@ include file="sidebar.jsp" %>

<div class="main">

    <div class="topbar">
        <h1>Users</h1>
        <p>Manage users</p>
    </div>

    <div class="table-box">

        <table>

            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Email</th>
                <th>Role</th>
                <th>Action</th>
            </tr>

            <% for(String[] u:users){ %>

            <tr>

                <td><%=u[0]%></td>
                <td><%=u[1]%></td>
                <td><%=u[2]%></td>
                <td><%=u[3]%></td>

                <td>

                    <form method="post"
                    action="<%=request.getContextPath()%>/admin/users">

                        <input type="hidden" name="action" value="deleteUser">
                        <input type="hidden" name="user_id" value="<%=u[0]%>">
                        <input type="hidden" name="page" value="users">

                        <button class="btn delete-btn">
                            Delete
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