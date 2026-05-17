<!-- ========================= categories.jsp ========================= -->
<%@ page import="java.util.*" %>

<%
List<String[]> categories=(List<String[]>)request.getAttribute("categories");
String pageName="categories";
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Categories</title>
</head>
<body>

<%@ include file="sidebar.jsp" %>

<div class="main">

    <div class="topbar">
        <h1>Categories</h1>
        <p>Manage categories</p>
    </div>

    <div class="form-box">

        <form method="post"
        action="<%=request.getContextPath()%>/admin">

            <input type="hidden" name="action" value="addCategory">
            <input type="hidden" name="page" value="categories">

            <input type="text"
            name="category_name"
            placeholder="Category Name"
            required>

            <button class="btn add-btn">
                Add Category
            </button>

        </form>

    </div>

    <div class="table-box">

        <table>

            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Action</th>
            </tr>

            <% for(String[] c:categories){ %>

            <tr>

                <td><%=c[0]%></td>
                <td><%=c[1]%></td>

                <td>

                    <form method="post"
                    action="<%=request.getContextPath()%>/admin">

                        <input type="hidden" name="action" value="deleteCategory">
                        <input type="hidden" name="category_id" value="<%=c[0]%>">
                        <input type="hidden" name="page" value="categories">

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