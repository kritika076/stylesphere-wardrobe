<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Contact - StyleSphere</title>

<!-- Font Awesome -->
<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial, sans-serif;
}

html, body{
    height:100%;
    background:#F8F6FF;
}

body{
    display:flex;
    flex-direction:column;
}


/* =========================
   MAIN CONTAINER
========================= */

.contact-page{
    flex:1;
    padding:50px 7%;
}

/* =========================
   TOP SECTION
========================= */

.contact-top{
    text-align:center;
    margin-bottom:50px;
}

.contact-top h1{
    font-size:42px;
    color:#9370DB;;
    margin-bottom:15px;
}

.contact-top p{
    color:#666;
    font-size:16px;
    max-width:700px;
    margin:auto;
    line-height:1.7;
}

/* =========================
   MAIN GRID
========================= */

.contact-grid{
    display:grid;
    grid-template-columns:1fr 1fr;
    gap:35px;
}

@media(max-width:900px){
    .contact-grid{
        grid-template-columns:1fr;
    }
}

/* =========================
   LEFT SIDE INFO
========================= */

.contact-info{
    background:linear-gradient(135deg,#9370DB);
    border-radius:20px;
    padding:40px;
    color:white;
    position:relative;
    overflow:hidden;
}

.contact-info::before{
    content:"";
    position:absolute;
    width:250px;
    height:250px;
    background:rgba(255,255,255,0.08);
    border-radius:50%;
    top:-80px;
    right:-80px;
}

.contact-info h2{
    font-size:30px;
    margin-bottom:15px;
    position:relative;
    z-index:1;
}

.contact-info p{
    line-height:1.8;
    margin-bottom:30px;
    color:#f3e8ff;
    position:relative;
    z-index:1;
}

.info-box{
    display:flex;
    align-items:flex-start;
    gap:15px;
    margin-bottom:25px;
    position:relative;
    z-index:1;
}

.info-icon{
    width:50px;
    height:50px;
    background:rgba(255,255,255,0.15);
    border-radius:12px;
    display:flex;
    align-items:center;
    justify-content:center;
    font-size:20px;
}

.info-text strong{
    display:block;
    margin-bottom:5px;
    font-size:16px;
}

.info-text span{
    color:#ede9fe;
    font-size:14px;
}

/* =========================
   CONTACT FORM
========================= */

.contact-form{
    background:white;
    padding:40px;
    border-radius:20px;
    box-shadow:0 8px 25px rgba(0,0,0,0.08);
}

.contact-form h2{
    color:#9370DB;;
    margin-bottom:25px;
    font-size:28px;
}

.form-group{
    margin-bottom:20px;
}

.form-group label{
    display:block;
    margin-bottom:8px;
    color:#444;
    font-size:14px;
    font-weight:bold;
}

.form-group input,
.form-group textarea{
    width:100%;
    padding:14px;
    border:1px solid #ddd;
    border-radius:10px;
    outline:none;
    transition:0.3s;
    font-size:14px;
}

.form-group input:focus,
.form-group textarea:focus{
    border-color:#9370DB;;
    box-shadow:0 0 8px#9370DB;
}

.form-group textarea{
    resize:none;
}

.send-btn{
    width:100%;
    padding:14px;
    background:#9370DB;
    color:white;
    border:none;
    border-radius:10px;
    cursor:pointer;
    font-size:15px;
    transition:0.3s;
}

.send-btn:hover{
    background:#6d28d9;
    transform:translateY(-2px);
}

/* =========================
   SUCCESS MESSAGE
========================= */

.success-msg{
    background:#dcfce7;
    color:#166534;
    padding:14px;
    border-radius:10px;
    margin-bottom:25px;
    text-align:center;
}



</style>
</head>

<body>

<%@ include file="navbar.jsp"%>

<div class="contact-page">

    <div class="contact-top">
        <h1>Get In Touch</h1>
        <p>
            Have questions about your order, fashion suggestions,
            or just want to say hello? We'd love to hear from you.
        </p>
    </div>

    <% if ("sent".equals(request.getParameter("status"))) { %>
        <div class="success-msg">
            <i class="fa-solid fa-circle-check"></i>
            Thank you! Your message has been sent successfully.
        </div>
    <% } %>

    <div class="contact-grid">

        <!-- LEFT INFO -->
        <div class="contact-info">

            <h2>Contact Information</h2>

            <p>
                Reach out to StyleSphere anytime.
                Our team is always ready to help you with fashion,
                orders, or general inquiries.
            </p>

            <div class="info-box">
                <div class="info-icon">
                    <i class="fa-solid fa-envelope"></i>
                </div>

                <div class="info-text">
                    <strong>Email</strong>
                    <span>support@stylesphere.com</span>
                </div>
            </div>

            <div class="info-box">
                <div class="info-icon">
                    <i class="fa-solid fa-phone"></i>
                </div>

                <div class="info-text">
                    <strong>Phone</strong>
                    <span>+977-1-4XXXXXX</span>
                </div>
            </div>

            <div class="info-box">
                <div class="info-icon">
                    <i class="fa-solid fa-location-dot"></i>
                </div>

                <div class="info-text">
                    <strong>Location</strong>
                    <span>Kathmandu, Nepal</span>
                </div>
            </div>

            <div class="info-box">
                <div class="info-icon">
                    <i class="fa-solid fa-clock"></i>
                </div>

                <div class="info-text">
                    <strong>Working Hours</strong>
                    <span>Mon - Fri : 9am - 5pm</span>
                </div>
            </div>

        </div>

        <!-- RIGHT FORM -->
        <div class="contact-form">

            <h2>Send Message</h2>

            <form action="<%=request.getContextPath()%>/contact" method="post">

                <div class="form-group">
                    <label>Your Name</label>
                    <input type="text" name="name" required>
                </div>

                <div class="form-group">
                    <label>Email Address</label>
                    <input type="email" name="email" required>
                </div>

                <div class="form-group">
                    <label>Subject</label>
                    <input type="text" name="subject" required>
                </div>

                <div class="form-group">
                    <label>Your Message</label>
                    <textarea name="message" rows="6"></textarea>
                </div>

                <button type="submit" class="send-btn">
                    <i class="fa-solid fa-paper-plane"></i>
                    Send Message
                </button>

            </form>

        </div>

    </div>

</div>

<%@ include file="bottom.jsp" %>

</body>
</html>