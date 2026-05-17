<!-- ========================= adminMessage.jsp ========================= -->
<%@ page import="java.util.*" %>

<%
List<String[]> messages=(List<String[]>)request.getAttribute("messages");
String pageName="messages";
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Messages</title>
</head>
<body>

<%@ include file="sidebar.jsp" %>

<div class="main">

    <div class="topbar">
        <h1>Messages</h1>
        <p>Customer contact messages</p>
    </div>

    <% for(String[] m:messages){ %>

    <div class="message">

        <h3><%=m[1]%></h3>

        <span>
            <%=m[2]%>
        </span>

        <p>
            <strong><%=m[3]%></strong>
        </p>

        <p>
            <%=m[4]%>
        </p>

        <form method="post"
        action="<%=request.getContextPath()%>/admin"
        style="margin-top:15px;">

            <input type="hidden"
            name="action"
            value="deleteMessage">

            <input type="hidden"
            name="message_id"
            value="<%=m[0]%>">

            <input type="hidden"
            name="page"
            value="messages">

            <button class="btn delete-btn">
                Delete
            </button>

        </form>

    </div>

    <% } %>

</div>
<%@ include file="footer.jsp" %>
</body>
</html>