<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>My Profile - StyleSphere</title>
<style>

/* =========================
   BASE LAYOUT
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
    padding: 40px;
    max-width: 900px;
    margin: auto;
}

/* =========================
   PROFILE HEADER
========================= */
.profile-header {
    display: flex;
    align-items: center;
    gap: 20px;
    background: white;
    padding: 20px;
    border-radius: 14px;
    box-shadow: 0 4px 14px rgba(0,0,0,0.08);
    margin-bottom: 25px;
}

.profile-avatar {
    font-size: 60px;
    background: #f3f0ff;
    padding: 15px;
    border-radius: 50%;
    color:#9370DB;
}

.profile-header h2 {
    margin: 0;
    color: #333;
}

.profile-header p {
    margin: 5px 0 0 0;
    color: #666;
}

/* =========================
   SUCCESS & ERROR
========================= */
.success-msg {
    background: #dcfce7;
    color: #166534;
    padding: 10px;
    border-radius: 8px;
    margin-bottom: 15px;
    display: inline-block;
}

.error-msg {
    background: #fee2e2;
    color: #991b1b;
    padding: 10px;
    border-radius: 8px;
    margin-bottom: 15px;
    display: inline-block;
}

/* =========================
   PROFILE CARDS
========================= */
.profile-card {
    background: white;
    padding: 25px;
    border-radius: 14px;
    box-shadow: 0 4px 14px rgba(0,0,0,0.08);
    margin-bottom: 20px;
}

.profile-card h3 {
    margin-bottom: 15px;
    color:#9370DB;
}

/* =========================
   INPUT FIELDS
========================= */
.profile-card input {
    width: 100%;
    padding: 12px;
    margin-bottom: 12px;
    border: 1px solid #ddd;
    border-radius: 8px;
    font-size: 14px;
    outline: none;
    transition: 0.3s;
}

.profile-card input:focus {
    border-color:#9370DB;
    box-shadow: 0 0 5px#9370DB;
}

/* =========================
   BUTTONS
========================= */
.profile-card button {
    width: 100%;
    padding: 12px;
    background: #9370DB;
    color: white;
    border: none;
    border-radius: 8px;
    cursor: pointer;
    transition: 0.3s;
    font-size: 15px;
}

.profile-card button:hover {
    background: #6d28d9;
}

/* =========================
   GENERAL BUTTON (VIEW ORDERS)
========================= */
.btn {
    background: #9370DB;
    color: white;
    padding: 10px 20px;
    border-radius: 8px;
    text-decoration: none;
    display: inline-block;
    transition: 0.3s;
}

.btn:hover {
    background: #6d28d9;
}




</style>
</head>
<body>
<%@ include file="navbar.jsp" %>
<div class="page-container">

    <div class="profile-header">
        <div class="profile-avatar">&#128100;</div>
        <div>
            <h2><%= request.getAttribute("profileName") != null ? request.getAttribute("profileName") : "User" %></h2>
            <p><%= request.getAttribute("profileEmail") != null ? request.getAttribute("profileEmail") : "" %></p>
        </div>
    </div>

    <% if (request.getAttribute("success") != null) { %>
        <p class="success-msg">&#10003; <%= request.getAttribute("success") %></p>
    <% } %>
    <% if (request.getAttribute("error") != null) { %>
        <p class="error-msg">&#9888; <%= request.getAttribute("error") %></p>
    <% } %>

    <div class="profile-card">
        <h3>Update Name</h3>
        <form action="<%=request.getContextPath()%>/profile" method="post">
            <input type="hidden" name="action" value="updateName">
            <input type="text" name="name" value="<%= request.getAttribute("profileName") != null ? request.getAttribute("profileName") : "" %>" placeholder="Full Name" required>
            <button type="submit">Update Name</button>
        </form>
    </div>

    <div class="profile-card">
        <h3>Change Password</h3>
        <form action="<%=request.getContextPath()%>/profile" method="post">
            <input type="hidden" name="action" value="updatePassword">
            <input type="password" name="currentPassword" placeholder="Current Password" required>
            <input type="password" name="newPassword"     placeholder="New Password (min 6 chars)" required>
            <input type="password" name="confirmPassword" placeholder="Confirm New Password" required>
            <button type="submit">Change Password</button>
        </form>
    </div>

    <div style="margin-top:16px;">
        <a href="<%=request.getContextPath()%>/orders" class="btn" style="width:auto;padding:10px 24px;">View My Orders</a>
    </div>

</div>
<%@ include file="bottom.jsp" %>
</body>
</html>
