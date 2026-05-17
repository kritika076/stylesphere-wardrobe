<%@ page contentType="text/html;charset=UTF-8" %>
<link rel="stylesheet"
    href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial,sans-serif;
}

body{
    background:#f5f5f5;
}

/* SIDEBAR */

.sidebar{
    width:240px;
    height:100vh;
    background:#6d28d9;
    position:fixed;
    left:0;
    top:0;
    border-right:1px solid #e5e5e5;
    padding:20px 14px;
}

.logo{
    margin-bottom:35px;
    padding-left:8px;
}

.logo h2{
    color:white;
    font-size:24px;
}

.logo p{
    color:#c4b5fd;
    font-size:12px;
    margin-top:4px;
}

.sidebar a{
    display:flex;
    align-items:center;
    gap:12px;
    text-decoration:none;
    color:white;
    padding:13px 14px;
    border-radius:10px;
    margin-bottom:8px;
    transition:0.2s;
    font-size:15px;
}

.sidebar a:hover{
    background:#f3f0ff;
    color:#6d28d9;
}

.sidebar a.active{
    background:#5b21b6;
    color:white;
}

.icon{
    width:20px;
    text-align:center;
    font-size:16px;
}

.logout{
    position:absolute;
    bottom:20px;
    width:calc(100% - 28px);
}

.logout:hover{
    background:#dc2626 !important;
    color:white !important;
}

/* MAIN */

.main{
    margin-left:240px;
    padding:30px;
}

/* TOPBAR */

.topbar{
    margin-bottom:30px;
}

.topbar h1{
    font-size:28px;
    color:#222;
}

.topbar p{
    margin-top:5px;
    color:gray;
}

/* TABLE */

.table-box{
    background:white;
    border-radius:14px;
    padding:20px;
    border:1px solid #ececec;
    overflow-x:auto;
}

table{
    width:100%;
    border-collapse:collapse;
}

table th{
    background:#fafafa;
    padding:14px;
    text-align:left;
    font-size:14px;
}

table td{
    padding:14px;
    border-top:1px solid #f0f0f0;
    font-size:14px;
}

/* BUTTONS */

.btn{
    border:none;
    padding:8px 14px;
    border-radius:8px;
    cursor:pointer;
    font-size:13px;
}

.add-btn{
    background:#6d28d9;
    color:white;
}

.delete-btn{
    background:#dc2626;
    color:white;
}

.save-btn{
    background:#16a34a;
    color:white;
}

/* FORM */

.form-box{
    background:white;
    border-radius:14px;
    padding:20px;
    border:1px solid #ececec;
    margin-bottom:25px;
}

.form-box form{
    display:flex;
    gap:10px;
    flex-wrap:wrap;
}

.form-box input,
.form-box select{
    padding:10px;
    border:1px solid #ddd;
    border-radius:8px;
    min-width:180px;
}

.form-box input:focus,
.form-box select:focus{
    outline:none;
    border-color:#6d28d9;
}

/* DASHBOARD CARDS */

.cards{
    display:grid;
    grid-template-columns:repeat(4,1fr);
    gap:20px;
    margin-bottom:30px;
}

.card{
    background:white;
    border-radius:14px;
    padding:22px;
    border:1px solid #ececec;
}

.card h2{
    color:#6d28d9;
    margin-bottom:8px;
}

.card p{
    color:gray;
    font-size:14px;
}

/* MESSAGE */

.message{
    background:white;
    border-radius:14px;
    padding:20px;
    border:1px solid #ececec;
    margin-bottom:20px;
}

.message h3{
    margin-bottom:6px;
}

.message span{
    color:gray;
    font-size:13px;
}

.message p{
    margin-top:14px;
    line-height:1.6;
    color:#444;
}

</style>

<div class="sidebar">

    <div class="logo">
        <h2>StyleSphere</h2>
        <p>Admin Panel</p>
    </div>

    <a href="<%=request.getContextPath()%>/admin/dashboard"
        class="<%=page.equals("dashboard") ? "active" : ""%>">
        <span class="icon"><i class="fa-solid fa-gauge"></i></span>
        Dashboard
    </a>

    <a href="<%=request.getContextPath()%>/admin/users"
        class="<%=page.equals("users") ? "active" : ""%>">
        <span class="icon"><i class="fa-solid fa-users"></i></span>
        Users
    </a>

    <a href="<%=request.getContextPath()%>/admin/items"
        class="<%=page.equals("items") ? "active" : ""%>">
        <span class="icon"><i class="fa-solid fa-shirt"></i></span>
        Items
    </a>

    <a href="<%=request.getContextPath()%>/admin/categories"
        class="<%=page.equals("categories") ? "active" : ""%>">
        <span class="icon"><i class="fa-solid fa-tags"></i></span>
        Categories
    </a>

    <a href="<%=request.getContextPath()%>/admin/orders"
        class="<%=page.equals("orders") ? "active" : ""%>">
        <span class="icon"><i class="fa-solid fa-box-open"></i></span>
        Orders
    </a>

    <a href="<%=request.getContextPath()%>/admin/messages"
        class="<%=page.equals("messages") ? "active" : ""%>">
        <span class="icon"><i class="fa-solid fa-envelope"></i></span>
        Messages
    </a>

    <a href="<%=request.getContextPath()%>/logout" class="logout">
        <span class="icon"><i class="fa-solid fa-right-from-bracket"></i></span>
        Logout
    </a>

</div>
