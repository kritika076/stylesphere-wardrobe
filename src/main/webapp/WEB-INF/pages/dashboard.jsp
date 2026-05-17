<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="java.util.*"%>
<%
String category = (String) request.getAttribute("category");
String username = (String) session.getAttribute("userName");
if (username == null)
	username = "User";

@SuppressWarnings("unchecked")
List<Map<String, String>> products = (List<Map<String, String>>) request.getAttribute("products");
if (products == null)
	products = new ArrayList<>();
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Dashboard - StyleSphere</title>
<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
<style>
body {
	margin: 0;
	font-family: Arial, sans-serif;
	background: #F8F6FF;
}



.search-section {
	display: flex;
	justify-content: center;
	align-items: center;
	padding: 30px 20px;
}

.search-section form {
	display: flex;
	width: 100%;
	max-width: 500px;
	gap: 10px;
	background: white;
	padding: 10px;
	border-radius: 12px;
	box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
}

.search-section input {
	flex: 1;
	padding: 12px;
	border: 1px solid #ddd;
	border-radius: 8px;
}

.search-section button {
	padding: 12px 18px;
	background: #9370DB;
	color: white;
	border: none;
	border-radius: 8px;
	cursor: pointer;
}

.search-section button:hover {
	background: #7B68EE;
}

.hero {
	position: relative;
	text-align: center;
	padding: 80px 20px;
	background: url('<%=request.getContextPath()%>/images/bg.jpg') no-repeat
		center/cover;
	color: white;
}

.hero::before {
	content: "";
	position: absolute;
	top: 0;
	left: 0;
	right: 0;
	bottom: 0;
	background: rgba(0, 0, 0, 0.4);
}

.hero h2, .hero p {
	position: relative;
	z-index: 1;
}

.about{
    display:flex;
    align-items:center;
    justify-content:center;
    gap:40px;
    padding:60px 40px;
    background:#F3EEFF;
    flex-wrap:wrap;
}

.about-text{
    max-width:450px;
    display:flex;
    flex-direction:column;
    align-items:flex-start;
    gap:12px;
}

.about-text h2{
    color:#6A5ACD;
    font-size:32px;
}

.about-text p{
    color:#555;
    line-height:1.7;
    font-size:15px;
}

.about-image img{
    width:350px;
    border-radius:15px;
    box-shadow:0 4px 15px rgba(0,0,0,0.1);
}


.categories {
	display: flex;
	justify-content: center;
	gap: 25px;
	padding: 40px;
	flex-wrap: wrap;
}

/* ── CATEGORY BROWSE CARD (homepage links) ── */
.cat-card {
	width: 230px;
	background: white;
	border-radius: 15px;
	box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
	text-align: center;
	padding: 15px;
	transition: 0.3s;
	text-decoration: none;
	color: black;
}

.cat-card img {
	width: 100%;
	height: 200px;
	object-fit: cover;
	border-radius: 10px;
}

.cat-card:hover {
	transform: translateY(-5px);
}

/* ── PRODUCT CARD (category view with quick view) ── */
.product-card {
	width: 230px;
	background: white;
	border-radius: 15px;
	box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
	text-align: center;
	padding: 15px;
	transition: transform 0.2s, box-shadow 0.2s;
	position: relative;
	overflow: hidden;
	cursor: pointer;
}

.product-card:hover {
	transform: translateY(-5px);
	box-shadow: 0 8px 20px rgba(147, 112, 219, 0.2);
}

.product-card img {
	width: 100%;
	height: 200px;
	object-fit: cover;
	border-radius: 10px;
}

.product-card strong {
	display: block;
	margin: 10px 0 4px;
	font-size: 15px;
}

.product-card .meta {
	font-size: 13px;
	color: #888;
	margin: 2px 0;
}

.product-card .price {
	color: #7C3AED;
	font-weight: bold;
	font-size: 15px;
	margin: 6px 0;
}

/* Quick-view bar slides up on hover */
.quick-view-bar {
	position: absolute;
	bottom: 0;
	left: 0;
	right: 0;
	background: rgba(147, 112, 219, 0.92);
	color: white;
	border: none;
	padding: 10px;
	font-size: 13px;
	cursor: pointer;
	letter-spacing: 0.5px;
	transform: translateY(100%);
	transition: transform 0.22s ease;
}

.product-card:hover .quick-view-bar {
	transform: translateY(0);
}

.btn{
    margin-top:10px;
    padding:10px 24px;
    background:#9370DB;
    color:white;
    border:none;
    border-radius:8px;
    text-decoration:none;
    display:inline-block;
    transition:0.3s;
}

.btn:hover{
    background:#7B68EE;
    transform:translateY(-2px);
}

h2 {
	text-align: center;
}

.features {
	display: flex;
	justify-content: center;
	gap: 30px;
	padding: 40px;
	background: #EDE7F6;
	flex-wrap: wrap;
}

.feature-box {
	background: white;
	padding: 20px;
	border-radius: 12px;
	width: 220px;
	text-align: center;
	box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
    color:#9370DB;
    margin-right:6px;
}



@media ( max-width : 768px) {
	.categories {
		flex-direction: column;
		align-items: center;
	}
}

/* ── MODAL ── */
.modal-overlay {
	display: none;
	position: fixed;
	inset: 0;
	background: rgba(0, 0, 0, 0.55);
	z-index: 1000;
	align-items: center;
	justify-content: center;
}

.modal-overlay.open {
	display: flex;
}

.modal {
	background: white;
	border-radius: 16px;
	width: 90%;
	max-width: 680px;
	box-shadow: 0 20px 60px rgba(0, 0, 0, 0.25);
	overflow: hidden;
	display: flex;
	animation: popIn 0.22s ease;
}

@
keyframes popIn {from { transform:scale(0.92);
	opacity: 0;
}

to {
	transform: scale(1);
	opacity: 1;
}

}
.modal-img-wrap {
	width: 280px;
	flex-shrink: 0;
	background: #F8F6FF;
	display: flex;
	align-items: center;
	justify-content: center;
	padding: 20px;
}

.modal-img-wrap img {
	width: 100%;
	max-height: 320px;
	object-fit: cover;
	border-radius: 12px;
}

.modal-body {
	flex: 1;
	padding: 28px 24px;
	display: flex;
	flex-direction: column;
	gap: 10px;
	position: relative;
}

.modal-close {
	position: absolute;
	top: 14px;
	right: 16px;
	background: none;
	border: none;
	font-size: 22px;
	cursor: pointer;
	color: #aaa;
	line-height: 1;
}

.modal-close:hover {
	color: #555;
}

.modal-category-badge {
	display: inline-block;
	background: #EDE7F6;
	color: #6A3DB8;
	font-size: 12px;
	padding: 3px 10px;
	border-radius: 20px;
	font-weight: bold;
	text-transform: capitalize;
	width: fit-content;
}

.modal-title {
	font-size: 22px;
	font-weight: bold;
	color: #2d2d2d;
	margin: 0;
}

.modal-price {
	font-size: 24px;
	font-weight: bold;
	color: #7C3AED;
}

.modal-detail-row {
	display: flex;
	align-items: center;
	gap: 8px;
	font-size: 14px;
	color: #666;
}

.modal-detail-row .dot {
	width: 16px;
	height: 16px;
	border-radius: 50%;
	border: 1px solid #ccc;
	display: inline-block;
	flex-shrink: 0;
}

.modal-divider {
	border: none;
	border-top: 1px solid #eee;
	margin: 4px 0;
}

.modal-add-btn {
	margin-top: auto;
	padding: 12px;
	background: #9370DB;
	color: white;
	border: none;
	border-radius: 10px;
	font-size: 15px;
	cursor: pointer;
	width: 100%;
	transition: background 0.2s;
}

.modal-add-btn:hover {
	background: #7B68EE;
}

@media ( max-width : 560px) {
	.modal {
		flex-direction: column;
	}
	.modal-img-wrap {
		width: auto;
		padding: 16px;
	}
}
</style>
</head>
<body>

	<%@ include file="navbar.jsp"%>

	<!-- ── QUICK VIEW MODAL ── -->
	<div class="modal-overlay" id="previewModal"
		onclick="closeModal(event)">
		<div class="modal" id="modalBox">
			<div class="modal-img-wrap">
				<img id="modalImg" src="" alt="">
			</div>
			<div class="modal-body">
				<button class="modal-close"
					onclick="document.getElementById('previewModal').classList.remove('open')">&times;</button>
				<span class="modal-category-badge" id="modalCategory"></span>
				<p class="modal-title" id="modalName"></p>
				<p class="modal-price" id="modalPrice"></p>
				<hr class="modal-divider">
				<div class="modal-detail-row">
					<span class="dot" id="modalColorDot"></span> <span id="modalColor"></span>
				</div>
				<div class="modal-detail-row" id="modalDescRow"
					style="display: none;">
					<span>📝</span> <span id="modalDesc"></span>
				</div>
				<hr class="modal-divider">
				<form id="modalForm" action="<%=request.getContextPath()%>/addItem"
					method="post">
					<input type="hidden" name="image" id="modalFormImage"> <input
						type="hidden" name="item_name" id="modalFormName"> <input
						type="hidden" name="color" id="modalFormColor"> <input
						type="hidden" name="price" id="modalFormPrice"> <input
						type="hidden" name="category_id" id="modalFormCategory">
					<button type="submit" class="modal-add-btn">🛒 Add to Cart</button>
				</form>
			</div>
		</div>
	</div>

	<!-- ── HERO ── -->
	<div class="hero">
		<h2>
			Welcome,
			<%=username%>
			💜
		</h2>
		<p>Discover your perfect style today</p>
	</div>

	<%
	if (category == null || category.isEmpty()) {
	%>

	<!-- ── HOME: search + category browse ── -->
	<div class="search-section">
		<form action="<%=request.getContextPath()%>/search" method="get">
			<input type="text" name="q"
				placeholder="Search by name, color, or category...">
			<button type="submit">Search</button>
		</form>
	</div>

	<div class="categories">
		<a href="dashboard?category=tops" class="cat-card"> <img
			src="<%=request.getContextPath()%>/images/manyT.jpg" alt="Tops">
			<h3>Tops</h3>
			<p>Blouses, corsets, off-shoulders &amp; more</p>
		</a> <a href="dashboard?category=bottoms" class="cat-card"> <img
			src="<%=request.getContextPath()%>/images/manyB.jpg" alt="Bottoms">
			<h3>Bottoms</h3>
			<p>Skirts, jeans, formal pants &amp; more</p>
		</a> <a href="dashboard?category=shoes" class="cat-card"> <img
			src="<%=request.getContextPath()%>/images/shoes.jpg" alt="Shoes">
			<h3>Shoes</h3>
			<p>Heels, sneakers, mary janes &amp; more</p>
		</a>
	</div>

	<div class="about">

		<div class="about-text">

			<h2>About StyleSphere 💜</h2>

			<p>StyleSphere is your go-to destination for trendy and
				comfortable fashion. From stylish tops to modern bottoms and premium
				shoes, we bring you the latest styles to upgrade your wardrobe
				effortlessly.</p>

			<p>Discover outfits that match your personality and express your
				confidence every day.</p>

			<a href="<%=request.getContextPath()%>/about" class="btn">
				Explore More </a>

		</div>

		<div class="about-image">
			<img src="<%=request.getContextPath()%>/images/summer.jpg"
				alt="Summer Fashion">
		</div>

	</div>

	<div class="features">

    <div class="feature-box">
        <h3>
            <i class="fa-solid fa-truck"></i>
            Free Delivery
        </h3>

        <p>On orders above Rs2000</p>
    </div>

    <div class="feature-box">
        <h3>
            <i class="fa-solid fa-credit-card"></i>
            Secure Payment
        </h3>

        <p>100% safe transactions</p>
    </div>

    <div class="feature-box">
        <h3>
            <i class="fa-solid fa-rotate-left"></i>
            Easy Returns
        </h3>

        <p>7-day return policy</p>
    </div>

</div>

	<%
	} else {
	String title = category.substring(0, 1).toUpperCase() + category.substring(1);
	%>

	<!-- ── CATEGORY PRODUCT GRID ── -->
	<h2><%=title%>
		Collection
	</h2>

	<div class="categories">
		<%
		if (products.isEmpty()) {
		%>
		<p style="text-align: center; color: #999;">No products found in
			this category.</p>
		<%
		} else {
		for (Map<String, String> p : products) {
			String itemName = p.get("item_name") != null ? p.get("item_name") : "";
			String color = p.get("color") != null ? p.get("color") : "";
			String pCat = p.get("category") != null ? p.get("category") : "";
			String price = p.get("price") != null ? p.get("price") : "0";
			String image = p.get("image") != null ? p.get("image") : "";
			String desc = p.get("description") != null ? p.get("description") : "";

			// Escape for JS strings
			String jsName = itemName.replace("\\", "\\\\").replace("'", "\\'");
			String jsColor = color.replace("\\", "\\\\").replace("'", "\\'");
			String jsCat = pCat.replace("\\", "\\\\").replace("'", "\\'");
			String jsDesc = desc.replace("\\", "\\\\").replace("'", "\\'");
			String jsImage = image.replace("\\", "\\\\").replace("'", "\\'");
		%>
		<div class="product-card"
			onclick="openPreview('<%=jsName%>','<%=jsColor%>','<%=jsCat%>','<%=price%>','<%=jsImage%>','<%=jsDesc%>')">

			<img src="<%=request.getContextPath()%>/images/<%=image%>"
				alt="<%=itemName%>"
				onerror="this.src='<%=request.getContextPath()%>/images/default.jpg'">

			<strong><%=itemName%></strong>
			<p class="meta"><%=color%></p>
			<p class="price">
				Rs
				<%=price%></p>

			<button class="quick-view-bar" type="button">&#128269; Quick
				View</button>
		</div>
		<%
		}
		}
		%>
	</div>

	<div style="text-align: center; padding: 20px;">
		<a href="dashboard" class="btn"
			style="width: auto; padding: 10px 28px;">&#8592; Back</a>
	</div>

	<%
	}
	%>

	<%@ include file="bottom.jsp" %>
	<script>
var ctx = '<%=request.getContextPath()%>';

		function openPreview(name, color, category, price, image, desc) {
			var imgEl = document.getElementById('modalImg');
			imgEl.src = ctx + '/images/' + image;
			imgEl.onerror = function() {
				this.src = ctx + '/images/default.jpg';
			};
			imgEl.alt = name;

			document.getElementById('modalName').textContent = name;
			document.getElementById('modalPrice').textContent = 'Rs '
					+ parseFloat(price).toLocaleString();
			document.getElementById('modalCategory').textContent = category;
			document.getElementById('modalColor').textContent = color;
			document.getElementById('modalColorDot').style.background = color
					.toLowerCase();

			var descRow = document.getElementById('modalDescRow');
			var descEl = document.getElementById('modalDesc');
			if (desc && desc.trim() !== '') {
				descEl.textContent = desc;
				descRow.style.display = 'flex';
			} else {
				descRow.style.display = 'none';
			}

			document.getElementById('modalFormName').value = name;
			document.getElementById('modalFormImage').value = image;
			document.getElementById('modalFormColor').value = color;
			document.getElementById('modalFormPrice').value = price;
			document.getElementById('modalFormCategory').value = category;

			document.getElementById('previewModal').classList.add('open');
		}

		function closeModal(e) {
			if (e.target === document.getElementById('previewModal')) {
				document.getElementById('previewModal').classList
						.remove('open');
			}
		}

		document.addEventListener('keydown', function(e) {
			if (e.key === 'Escape') {
				document.getElementById('previewModal').classList
						.remove('open');
			}
		});
	</script>

</body>
</html>