<link rel="stylesheet"
    href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

<style>
.site-footer {
    background: #9370DB;
    color: white;
    padding: 40px 60px 20px;
    margin-top: 60px;
}

.footer-top {
    display: flex;
    justify-content: space-between;
    flex-wrap: wrap;
    gap: 30px;
    padding-bottom: 30px;
    border-bottom: 1px solid rgba(255,255,255,0.2);
}

.footer-brand h2 {
    font-size: 22px;
    margin: 0 0 6px;
}

.footer-brand p {
    font-size: 13px;
    opacity: 0.8;
    max-width: 220px;
    line-height: 1.6;
}

.footer-links h4,
.footer-contact h4 {
    font-size: 14px;
    margin: 0 0 14px;
    text-transform: uppercase;
    letter-spacing: 0.5px;
    opacity: 0.7;
}

.footer-links a {
    display: block;
    color: white;
    text-decoration: none;
    font-size: 13px;
    margin-bottom: 8px;
    opacity: 0.85;
    transition: opacity 0.2s;
}

.footer-links a:hover {
    opacity: 1;
}

.footer-contact p {
    font-size: 13px;
    opacity: 0.85;
    margin-bottom: 8px;
}

.footer-contact i {
    margin-right: 8px;
    width: 14px;
}

.footer-bottom {
    display: flex;
    justify-content: space-between;
    align-items: center;
    flex-wrap: wrap;
    gap: 10px;
    padding-top: 20px;
    font-size: 13px;
    opacity: 0.8;
}



.footer-bottom  {
    color: white;
    font-size: 16px;
    opacity: 0.8;
    transition: opacity 0.2s;
}

.footer-bottom :hover {
    opacity: 1;
}

.footer-brand-name {
    color: #c4b5fd;
    font-weight: bold;
}
</style>

<footer class="site-footer">

    <div class="footer-top">

        <!-- Brand -->
        <div class="footer-brand">
            <h2><i class="fa-solid fa-shirt" style="margin-right:8px;"></i>StyleSphere</h2>
            <p>Your go-to destination for trendy and comfortable fashion, delivered to your door.</p>
        </div>

        <!-- Quick Links -->
        <div class="footer-links">
            <h4>Quick Links</h4>
            <a href="<%=request.getContextPath()%>/dashboard">
                <i class="fa-solid fa-house" style="margin-right:6px;"></i>Home
            </a>
            <a href="<%=request.getContextPath()%>/cart">
                <i class="fa-solid fa-cart-shopping" style="margin-right:6px;"></i>Cart
            </a>
            <a href="<%=request.getContextPath()%>/orders">
                <i class="fa-solid fa-box-open" style="margin-right:6px;"></i>My Orders
            </a>
            <a href="<%=request.getContextPath()%>/about">
                <i class="fa-solid fa-circle-info" style="margin-right:6px;"></i>About Us
            </a>
        </div>

        <!-- Contact -->
        <div class="footer-contact">
            <h4>Contact</h4>
            <p><i class="fa-solid fa-envelope"></i>support@stylesphere.com</p>
            <p><i class="fa-solid fa-phone"></i>+977 98XXXXXXXX</p>
            <p><i class="fa-solid fa-location-dot"></i>Kathmandu, Nepal</p>
        </div>

    </div>

    <div class="footer-bottom">
        <p>© 2026 <span class="footer-brand-name">StyleSphere</span>. All rights reserved.</p>
        
    </div>

</footer>
