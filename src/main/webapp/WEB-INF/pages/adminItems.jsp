<!-- ========================= adminItems.jsp ========================= -->
<%@ page import="java.util.*" %>

<%
List<String[]> items=(List<String[]>)request.getAttribute("items");
List<String[]> categories=(List<String[]>)request.getAttribute("categories");

String pageName="items";
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Items</title>
</head>
<body>

<%@ include file="sidebar.jsp" %>

<div class="main">

    <div class="topbar">
        <h1>Items</h1>
        <p>Manage wardrobe items</p>
    </div>

    <div class="form-box">

        
			<a href="<%=request.getContextPath()%>/admin/add-item"
   class="btn add-btn"
   style="text-decoration:none; display:inline-block; margin-top:10px;">

   + Add Item

</a>

    </div>

    <div class="table-box">

        <table>

            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Color</th>
                <th>Price</th>
                <th>Category</th>
                <th>Action</th>
            </tr>

            <% for(String[] i:items){ %>

            <tr>

                <td><%=i[0]%></td>
                <td><%=i[1]%></td>
                <td><%=i[2]%></td>
                <td>Rs <%=i[3]%></td>
                <td><%=i[4]%></td>

                <td>

                   <form method="post"
action="<%=request.getContextPath()%>/admin/items">

                        <input type="hidden" name="action" value="deleteItem">
                        <input type="hidden" name="item_id" value="<%=i[0]%>">
                        <input type="hidden" name="page" value="items">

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