<%
String navUser = (String) session.getAttribute("userName");
boolean isLoggedIn = session.getAttribute("user") != null;
if (navUser == null) navUser = "User";
%>

<!DOCTYPE html>
<html>
<head>

<!-- Font Awesome Icons -->
<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial, sans-serif;
}

.navbar {
	display: flex;
	justify-content: space-between;
	align-items: center;
	padding: 15px 40px;
	background: #9370DB;
	color: white;
	
}

.navbar a {
	color: white;
	margin-left: 20px;
	text-decoration: none;
}


.logo{
    color:white;
    font-size:28px;
    font-weight:bold;
    letter-spacing:1px;
}

.logo span{
    color:white;
}

.nav-links a:hover{
    color:#f3e8ff;
    transform:translateY(-1px);
}

.profile-btn{
    background:white;
    color:#6d28d9 !important;
    padding:10px 16px;
    border-radius:30px;
    transition:0.3s;
}

.profile-btn:hover{
    background:#ede9fe;
}

.login-btn{
    background:white;
    color:#6d28d9 !important;
    padding:10px 16px;
    border-radius:30px;
}

.login-btn:hover{
    background:#ede9fe;
}

.logout-btn{
    background:#ef4444;
    padding:10px 16px;
    border-radius:30px;
}

.logout-btn:hover{
    background:#dc2626;
    color:white !important;
}


}
</style>
</head>

<body>

<div class="navbar">

    <div class="logo">
        Style<span>Sphere</span>
    </div>

    <div class="nav-links">

        <a href="<%=request.getContextPath()%>/dashboard">
            <i class="fa-solid fa-house"></i> Home
        </a>

        <a href="<%=request.getContextPath()%>/search">
            <i class="fa-solid fa-magnifying-glass"></i> Search
        </a>

        <a href="<%=request.getContextPath()%>/addItem">
            <i class="fa-solid fa-cart-shopping"></i> Cart
        </a>

        <a href="<%=request.getContextPath()%>/orders">
            <i class="fa-solid fa-box"></i> My Orders
        </a>

        <a href="<%=request.getContextPath()%>/about">
            <i class="fa-solid fa-circle-info"></i> About
        </a>

        <a href="<%=request.getContextPath()%>/contact">
            <i class="fa-solid fa-envelope"></i> Contact
        </a>

        <% if(isLoggedIn){ %>

            <a href="<%=request.getContextPath()%>/profile"
               class="profile-btn"
               title="<%= navUser %>">

               <i class="fa-solid fa-user"></i>
               <%= navUser %>
            </a>

            <a href="<%=request.getContextPath()%>/logout"
               class="logout-btn">

               <i class="fa-solid fa-right-from-bracket"></i>
               Logout
            </a>

        <% } else { %>

            <a href="<%=request.getContextPath()%>/login"
               class="login-btn">

               <i class="fa-solid fa-right-to-bracket"></i>
               Login
            </a>

        <% } %>

    </div>
</div>

</body>
</html>