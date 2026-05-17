<%@ page contentType="text/html;charset=UTF-8" %>
<%
String step  = (String) request.getAttribute("step");
String email = (String) request.getAttribute("email");
if (step  == null) step  = "verify";
if (email == null) email = "";
%>
<!DOCTYPE html>
<html>
<head>
    <title>Forgot Password - StyleSphere</title>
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

            <h2>Reset Password 🔑</h2>

            <% if (request.getAttribute("error") != null) { %>
                <p class="error-msg"><%= request.getAttribute("error") %></p>
            <% } %>

            <!-- STEP 1: Enter Email -->
            <% if ("verify".equals(step)) { %>

                <p style="font-size:13px; color:#666; margin-bottom:12px;">
                    Enter the email address linked to your account.
                </p>

                <form action="forgot-password" method="post">
                    <input type="hidden" name="action" value="verify">
                    <input type="email" name="email" placeholder="Your Email Address" required>
                    <button type="submit">Find My Account</button>
                </form>

                <p style="margin-top:12px;">
                    <a href="login">Back to Login</a>
                </p>

            <!-- STEP 2: Answer Security Question -->
            <% } else if ("question".equals(step)) { %>

                <p style="font-size:13px; color:#666; margin-bottom:12px;">
                    Account found for <strong><%= email %></strong>.<br>
                    Please answer your security question.
                </p>

                <form action="forgot-password" method="post">
                    <input type="hidden" name="action" value="checkQuestion">
                    <input type="hidden" name="email"  value="<%= email %>">
                    <input type="text" name="favoriteFlower"
                           placeholder="What is your favorite flower?" required>
                    <button type="submit">Verify Answer</button>
                </form>

                <p style="margin-top:12px;">
                    <a href="login">Back to Login</a>
                </p>

            <!-- STEP 3: Set New Password -->
            <% } else if ("reset".equals(step)) { %>

                <p style="font-size:13px; color:#666; margin-bottom:12px;">
                    Identity verified for <strong><%= email %></strong>.<br>
                    Please enter your new password.
                </p>

                <form action="forgot-password" method="post">
                    <input type="hidden" name="action" value="reset">
                    <input type="hidden" name="email"  value="<%= email %>">
                    <input type="password" name="newPassword"
                           placeholder="New Password (min 6 chars)" required>
                    <input type="password" name="confirmPassword"
                           placeholder="Confirm New Password" required>
                    <button type="submit">Reset Password</button>
                </form>

                <p style="margin-top:12px;">
                    <a href="login">Back to Login</a>
                </p>

            <% } %>

        </div>
    </div>

</div>

</body>
</html>
