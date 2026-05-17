<%@ page import="java.util.Map" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>Login - StyleSphere</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css">
</head>
<body>

<div class="main-container">

    <!-- LEFT IMAGE -->
    <div class="image-section">
        <img src="<%= request.getContextPath() %>/images/login.jpg" alt="fashion">
    </div>

    <!-- RIGHT FORM -->
    <div class="form-section">
        <div class="container">
            <h2>StyleSphere 💜</h2>

            <%-- Success: account just registered --%>
            <% if ("true".equals(request.getParameter("registered"))) { %>
                <p class="success-msg">✅ Account created! Please login.</p>
            <% } %>

            <%-- Success: password just reset --%>
            <% if ("true".equals(request.getParameter("reset"))) { %>
                <p class="success-msg">✅ Password reset! Please login with your new password.</p>
            <% } %>

            <%-- Error message from servlet --%>
            <% if (request.getAttribute("error") != null) { %>
                <p class="error-msg">⚠️ <%= request.getAttribute("error") %></p>
            <% } %>

            <form action="login" method="post">
                <input type="email"    name="email"    placeholder="Email"    required>
                <input type="password" name="password" placeholder="Password" required>
                <button type="submit">Login</button>
            </form>

            <p style="margin-top:10px;"><a href="forgot-password">Forgot Password?</a></p>
            <p>Don't have an account? <a href="register">Register</a></p>
        </div>
    </div>

</div>

</body>
</html>
