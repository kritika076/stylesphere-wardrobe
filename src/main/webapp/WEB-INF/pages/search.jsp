<%@ page import="java.util.*" contentType="text/html;charset=UTF-8"%>
<%
@SuppressWarnings("unchecked")
List<Map<String, String>> results = (List<Map<String, String>>) request.getAttribute("results");
String keyword = (String) request.getAttribute("keyword");
if (keyword == null)
	keyword = "";
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Search - StyleSphere</title>
<style>
html, body {
	height: 100%;
}

body {
	margin: 0;
	font-family: Arial, sans-serif;
	background: #F8F6FF;
	display: flex;
	flex-direction: column;
}

.main-content {
	flex: 1;
}



.page-container {
	padding: 30px;
	text-align: center;
}

.search-bar-form {
	display: flex;
	justify-content: center;
	gap: 10px;
	max-width: 500px;
	margin: 20px auto;
	background: white;
	padding: 10px;
	border-radius: 12px;
	box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
}

.search-bar-form input {
	flex: 1;
	padding: 12px;
	border: 1px solid #ddd;
	border-radius: 8px;
}

.search-bar-form button {
	padding: 12px 16px;
	border: none;
	border-radius: 8px;
	background: #9370DB;
	color: white;
	cursor: pointer;
}

.search-bar-form button:hover {
	background: #7B68EE;
}

.clear-btn {
	background: #ccc !important;
	color: black !important;
}

.results-grid {
	display: flex;
	justify-content: center;
	flex-wrap: wrap;
	gap: 20px;
}

/* ── RESULT CARD ── */
.result-card {
	width: 220px;
	background: white;
	border-radius: 12px;
	padding: 15px;
	text-align: center;
	box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
	transition: transform 0.2s, box-shadow 0.2s;
	position: relative;
	overflow: hidden;
	cursor: pointer;
}

.result-card:hover {
	transform: translateY(-4px);
	box-shadow: 0 8px 20px rgba(147, 112, 219, 0.2);
}

.result-card img {
	width: 100%;
	height: 180px;
	object-fit: cover;
	border-radius: 10px;
}

.result-card h4 {
	margin: 10px 0 4px;
	font-size: 15px;
}

.result-card .meta {
	font-size: 13px;
	color: #888;
	margin: 2px 0;
}

.price {
	color: #7C3AED;
	font-weight: bold;
	font-size: 15px;
	margin: 6px 0;
}

/* Quick-view button that slides up on hover */
.quick-view-btn {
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

.result-card:hover .quick-view-btn {
	transform: translateY(0);
}

.no-results {
	background: white;
	padding: 20px;
	border-radius: 12px;
	display: inline-block;
}



/* ── MODAL OVERLAY ── */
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

/* Left: big image */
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

/* Right: details */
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

	<!-- PREVIEW MODAL -->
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
					<input type="hidden" name="item_name" id="modalFormName"> 
					<input
						type="hidden" name="image" id="modalFormImage"> <input
						type="hidden" name="color" id="modalFormColor"> <input
						type="hidden" name="price" id="modalFormPrice"> <input
						type="hidden" name="category_id" id="modalFormCategory">
					<button type="submit" class="modal-add-btn">🛒 Add to Cart</button>
				</form>
			</div>
		</div>
	</div>

	<div class="main-content">
		<div class="page-container">

			<h2 style="color: #7C3AED;">Search Items</h2>

			<form action="<%=request.getContextPath()%>/search" method="get"
				class="search-bar-form">
				<input type="text" name="q" value="<%=keyword%>"
					placeholder="Search by name, color, or category...">
				<button type="submit">Search</button>
				<a href="<%=request.getContextPath()%>/search">
					<button type="button" class="clear-btn">Clear</button>
				</a>
			</form>

			<%
			if (results == null || results.isEmpty()) {
			%>
			<div class="no-results">
				<p>
					<%
					if (!keyword.isEmpty()) {
					%>
					No items found for "<%=keyword%>" 😢
					<%
					} else {
					%>
					No products available yet 😢
					<%
					}
					%>
				</p>
			</div>
			<%
			} else {
			%>

			<p style="color: #666; margin-bottom: 20px;">
				<%
				if (keyword.isEmpty()) {
				%>
				Showing all products (<strong><%=results.size()%></strong>)
				<%
				} else {
				%>
				Results for "<strong><%=keyword%></strong>" (<%=results.size()%>)
				<%
				}
				%>
			</p>

			<div class="results-grid">
				<%
				for (Map<String, String> p : results) {
					String itemName = p.get("item_name") != null ? p.get("item_name") : "";
					String color = p.get("color") != null ? p.get("color") : "";
					String category = p.get("category") != null ? p.get("category") : "";
					String price = p.get("price") != null ? p.get("price") : "0";
					String image = p.get("image") != null ? p.get("image") : "";
					String desc = p.get("description") != null ? p.get("description") : "";

					// Escape for JS strings
					String jsName = itemName.replace("\\", "\\\\").replace("'", "\\'");
					String jsColor = color.replace("\\", "\\\\").replace("'", "\\'");
					String jsCategory = category.replace("\\", "\\\\").replace("'", "\\'");
					String jsDesc = desc.replace("\\", "\\\\").replace("'", "\\'");
					String jsImage = image.replace("\\", "\\\\").replace("'", "\\'");
				%>
				<div class="result-card"
					onclick="openPreview('<%=jsName%>','<%=jsColor%>','<%=jsCategory%>','<%=price%>','<%=jsImage%>','<%=jsDesc%>')">

					<img src="<%=request.getContextPath()%>/images/<%=image%>"
						alt="<%=itemName%>"
						onerror="this.src='<%=request.getContextPath()%>/images/default.jpg'">

					<h4><%=itemName%></h4>
					<p class="meta"><%=color%></p>
					<p class="meta" style="text-transform: capitalize;"><%=category%></p>
					<div class="price">
						Rs
						<%=price%></div>

					<button class="quick-view-btn" type="button">&#128269;
						Quick View</button>
				</div>
				<%
				}
				%>
			</div>

			<%
			}
			%>

		</div>
	</div>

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