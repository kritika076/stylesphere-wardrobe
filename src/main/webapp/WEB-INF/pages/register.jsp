<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>Register - StyleSphere</title>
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
            <h2>Join StyleSphere 💜</h2>

            <% if (request.getAttribute("error") != null) { %>
                <p class="error-msg"><%= request.getAttribute("error") %></p>
            <% } %>

            <form action="register" method="post">
                <input type="text"     name="name"           placeholder="Full Name"                    required>
                <input type="email"    name="email"          placeholder="Email"                        required>
                <input type="password" name="password"       placeholder="Password (min 6 chars)"       required>

                <!-- Security question for password reset -->
                <p style="font-size:12px; color:#888; margin: 8px 0 4px;">
                    Security Question (used to reset your password)
                </p>
                <input type="text"     name="favoriteFlower" placeholder="What is your favorite flower?" required>

                <button type="submit">Register</button>
            </form>

            <p>Already have an account? <a href="login">Login</a></p>
        </div>
    </div>

</div>

</body>
</html>
