<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>About Us - StyleSphere</title>
<link rel="stylesheet"
    href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

<style>

/* =========================
   BASE
========================= */
body {
    margin: 0;
    font-family: Arial, sans-serif;
    background: #F8F6FF;
    display: flex;
    flex-direction: column;
}

/* =========================
   HERO
========================= */
.hero {
    background:#9370DB;
    color: white;
    text-align: center;
    padding: 80px 20px;
    margin-top: 20px;
}

.hero h1 {
    font-size: 42px;
    margin: 0;
}

.hero p {
    margin-top: 10px;
    font-size: 16px;
    opacity: 0.9;
}

.hero p i {
    margin: 0 4px;
}

/* =========================
   CONTAINER
========================= */
.container {
    max-width: 1100px;
    margin: auto;
    padding: 50px 20px;
}

/* =========================
   INTRO SECTION
========================= */
.intro {
    text-align: center;
    margin-bottom: 50px;
}

.intro h2 {
    color: #9370DB;
    font-size: 28px;
    margin-bottom: 10px;
}

.intro p {
    color: #555;
    font-size: 15px;
    line-height: 1.7;
}

/* =========================
   IMAGE SECTION
========================= */
.image-section {
    display: flex;
    gap: 30px;
    align-items: center;
    flex-wrap: wrap;
    margin-bottom: 50px;
}

.image-box {
    flex: 1;
    min-width: 300px;
}

.image-box img {
    width: 100%;
    max-height: 350px;
    object-fit: cover;
    border-radius: 14px;
    box-shadow: 0 4px 14px rgba(0,0,0,0.15);
}

.text-box {
    flex: 1;
    min-width: 300px;
}

.text-box h3 {
    color: #9370DB;
    font-size: 24px;
}

.text-box h3 i {
    margin-right: 8px;
}

.text-box p {
    color: #555;
    line-height: 1.7;
}

/* =========================
   FEATURES GRID
========================= */
.section-title {
    text-align: center;
    color: #9370DB;
    font-size: 24px;
    margin-bottom: 6px;
}

.section-title i {
    margin-right: 8px;
}

.grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
    gap: 20px;
    margin-top: 20px;
}

.card {
    background: white;
    padding: 24px 20px;
    border-radius: 14px;
    box-shadow: 0 4px 14px rgba(0,0,0,0.08);
    transition: 0.3s;
    text-align: center;
}

.card:hover {
    transform: translateY(-5px);
    box-shadow: 0 8px 24px rgba(147,112,219,0.18);
}

.card .card-icon {
    font-size: 32px;
    color: #9370DB;
    margin-bottom: 12px;
}

.card h4 {
    margin: 0 0 10px 0;
    color: #333;
    font-size: 16px;
}

.card p {
    color: #666;
    font-size: 14px;
    line-height: 1.5;
    margin: 0;
}

/* =========================
   TEAM SECTION
========================= */
.team {
    text-align: center;
    margin-top: 60px;
}

.team h2 {
    color: #9370DB;
    margin-bottom: 30px;
}

.team h2 i {
    margin-right: 8px;
}

.team-grid {
    display: flex;
    justify-content: center;
    gap: 20px;
    flex-wrap: wrap;
}

.member {
    background: white;
    padding: 28px 20px;
    border-radius: 14px;
    width: 200px;
    box-shadow: 0 4px 14px rgba(0,0,0,0.08);
    transition: 0.3s;
    text-align: center;
}

.member:hover {
    transform: translateY(-5px);
    box-shadow: 0 8px 24px rgba(147,112,219,0.18);
}

.member .member-icon {
    font-size: 44px;
    color: #9370DB;
    margin-bottom: 10px;
}

.member h4 {
    margin: 10px 0 5px;
    color: #333;
}

.member p {
    font-size: 13px;
    color: #666;
    margin: 0;
}



</style>
</head>

<body>

<%@ include file="navbar.jsp" %>

<!-- HERO -->
<div class="hero">
    <h1>About StyleSphere</h1>
    <p>
        <i class="fa-solid fa-shirt"></i>
        Where fashion meets smart wardrobe management
        <i class="fa-solid fa-wand-magic-sparkles"></i>
    </p>
</div>

<div class="container">

    <!-- INTRO -->
    <div class="intro">
        <h2>We Make Fashion Simple</h2>
        <p>
            StyleSphere is a modern wardrobe management platform that helps you organize your outfits,
            discover new styles, and manage your fashion life in one place. From clothing storage to smart search,
            everything is designed to make fashion easier and smarter.
        </p>
    </div>

    <!-- IMAGE + TEXT -->
    <div class="image-section">

        <div class="image-box">
            <img src="<%=request.getContextPath()%>/images/Top.jpg" alt="Fashion">
        </div>

        <div class="text-box">
            <h3>
                <i class="fa-solid fa-heart" style="color:#9370DB;"></i>
                Why StyleSphere?
            </h3>
            <p>
                We believe fashion should not be messy or confusing. StyleSphere helps you organize your wardrobe digitally,
                track your outfits, and shop smarter. It's built for people who love style but want simplicity.
            </p>
        </div>

    </div>

    <!-- FEATURES -->
    <h2 class="section-title">
        <i class="fa-solid fa-star"></i>
        What We Offer
    </h2>

    <div class="grid">

        <div class="card">
            <div class="card-icon"><i class="fa-solid fa-shirt"></i></div>
            <h4>Wardrobe System</h4>
            <p>Store and manage all your clothing items in one place.</p>
        </div>

        <div class="card">
            <div class="card-icon"><i class="fa-solid fa-magnifying-glass"></i></div>
            <h4>Smart Search</h4>
            <p>Find outfits instantly by color, category, or name.</p>
        </div>

        <div class="card">
            <div class="card-icon"><i class="fa-solid fa-cart-shopping"></i></div>
            <h4>Shopping System</h4>
            <p>Add items to cart and enjoy smooth checkout experience.</p>
        </div>

        <div class="card">
            <div class="card-icon"><i class="fa-solid fa-box-open"></i></div>
            <h4>Order Tracking</h4>
            <p>Track your orders from purchase to delivery.</p>
        </div>

    </div>

    <!-- TEAM -->
    <div class="team">

        <h2>
            <i class="fa-solid fa-users"></i>
            Meet the Idea Behind StyleSphere
        </h2>

        <div class="team-grid">

            <div class="member">
                <div class="member-icon"><i class="fa-solid fa-pen-ruler"></i></div>
                <h4>Designer Mind</h4>
                <p>Focus on clean UI & modern fashion experience</p>
            </div>

            <div class="member">
                <div class="member-icon"><i class="fa-solid fa-laptop-code"></i></div>
                <h4>Developer</h4>
                <p>Built using Java, JSP, Servlets & MySQL</p>
            </div>

            <div class="member">
                <div class="member-icon"><i class="fa-solid fa-bag-shopping"></i></div>
                <h4>Fashion System</h4>
                <p>Combines wardrobe + shopping into one platform</p>
            </div>

        </div>

    </div>

</div>

<%@ include file="bottom.jsp" %>

</body>
</html>
