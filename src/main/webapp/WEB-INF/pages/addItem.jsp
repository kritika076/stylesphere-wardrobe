<%@ page import="java.util.*"%>
<%@ page contentType="text/html;charset=UTF-8"%>

<%
@SuppressWarnings("unchecked")
Map<String, Integer> cart = (Map<String, Integer>) session.getAttribute("cart");
if (cart == null)
	cart = new HashMap<>();

@SuppressWarnings("unchecked")
Map<String, Double> prices = (Map<String, Double>) session.getAttribute("prices");
if (prices == null)
	prices = new HashMap<>();

@SuppressWarnings("unchecked")
Map<String, String> cartImages = (Map<String, String>) session.getAttribute("cartImages");
if (cartImages == null)
	cartImages = new HashMap<>();

double grandTotal = 0;
for (String item : cart.keySet()) {
	grandTotal += prices.getOrDefault(item, 0.0) * cart.get(item);
}

String userName = (String) session.getAttribute("userName");
if (userName == null)
	userName = "User";
%>
<!DOCTYPE html>
<html>
<head>
<title>Cart - StyleSphere</title>
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
<style>
* {
	box-sizing: border-box;
}
html, body {
    min-height: 100vh;
    display: flex;
    flex-direction: column;
}

.page-wrap {
    flex: 1;
}
body {
	margin: 0;
	font-family: Arial, sans-serif;
	background: #F8F6FF;
}

.page-wrap {
	width: 90%;
	max-width: 1000px;
	margin: 30px auto;
}

/* ── CART BOX ── */
.cart-box {
	background: white;
	padding: 28px;
	border-radius: 16px;
	box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
	margin-bottom: 24px;
}

.cart-box h2 {
	margin: 0 0 20px;
	color: #2d2d2d;
	font-size: 22px;
}

/* ── EMPTY STATE ── */
.empty-cart {
	text-align: center;
	padding: 50px 20px;
	color: #aaa;
}

.empty-cart .icon {
	font-size: 56px;
	margin-bottom: 12px;
}

.empty-cart p {
	font-size: 16px;
	margin: 4px 0;
}

.empty-cart a {
	display: inline-block;
	margin-top: 18px;
	padding: 10px 28px;
	background: #9370DB;
	color: white;
	border-radius: 8px;
	text-decoration: none;
	font-size: 14px;
}

/* ── CART ITEM ROW ── */
.cart-item {
	display: flex;
	align-items: center;
	gap: 16px;
	padding: 14px 0;
	border-bottom: 1px solid #f0eeff;
}

.cart-item:last-child {
	border-bottom: none;
}

.item-img {
	width: 72px;
	height: 72px;
	border-radius: 10px;
	object-fit: cover;
	flex-shrink: 0;
	border: 1px solid #eee;
}

.item-img-placeholder {
	width: 72px;
	height: 72px;
	border-radius: 10px;
	background: #EDE7F6;
	display: flex;
	align-items: center;
	justify-content: center;
	font-size: 26px;
	flex-shrink: 0;
}

.item-info {
	flex: 1;
	min-width: 0;
}

.item-info .item-name {
	font-weight: bold;
	font-size: 15px;
	color: #2d2d2d;
	white-space: nowrap;
	overflow: hidden;
	text-overflow: ellipsis;
}

.item-info .item-meta {
	font-size: 13px;
	color: #888;
	margin-top: 3px;
}

.item-info .item-price {
	font-size: 14px;
	color: #7C3AED;
	font-weight: bold;
	margin-top: 4px;
}

/* qty controls */
.qty-controls {
	display: flex;
	align-items: center;
	gap: 6px;
	flex-shrink: 0;
}

.qty-btn {
	width: 30px;
	height: 30px;
	border-radius: 8px;
	background: #EDE7F6;
	color: #6A3DB8;
	border: none;
	font-size: 16px;
	cursor: pointer;
	display: flex;
	align-items: center;
	justify-content: center;
	font-weight: bold;
	transition: background 0.15s;
}

.qty-btn:hover {
	background: #9370DB;
	color: white;
}

.qty-num {
	font-size: 15px;
	font-weight: bold;
	min-width: 20px;
	text-align: center;
}

.remove-btn {
	background: none;
	border: none;
	color: #ccc;
	font-size: 18px;
	cursor: pointer;
	padding: 4px;
	flex-shrink: 0;
	transition: color 0.15s;
}

.remove-btn:hover {
	color: #e74c3c;
}

.item-total {
	font-size: 15px;
	font-weight: bold;
	color: #2d2d2d;
	min-width: 80px;
	text-align: right;
	flex-shrink: 0;
}

/* ── TOTAL BAR ── */
.total-bar {
	display: flex;
	justify-content: space-between;
	align-items: center;
	padding: 18px 0 0;
	margin-top: 8px;
	border-top: 2px solid #EDE7F6;
}

.total-label {
	font-size: 16px;
	color: #666;
}

.total-amount {
	font-size: 24px;
	font-weight: bold;
	color: #7C3AED;
}

.checkout-btn {
	display: block;
	width: 100%;
	margin-top: 16px;
	padding: 14px;
	background: #9370DB;
	color: white;
	border: none;
	border-radius: 10px;
	font-size: 16px;
	cursor: pointer;
	transition: background 0.2s;
}

.checkout-btn:hover {
	background: #7B68EE;
}

/* ── CHECKOUT PANEL ── */
.checkout-panel {
	display: none;
	background: white;
	padding: 28px;
	border-radius: 16px;
	box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
	margin-bottom: 24px;
}

.checkout-panel.open {
	display: block;
}

.checkout-panel h2 {
	margin: 0 0 20px;
	color: #2d2d2d;
	font-size: 20px;
}

/* Steps indicator */
.steps {
	display: flex;
	gap: 0;
	margin-bottom: 28px;
	border-radius: 10px;
	overflow: hidden;
	border: 1px solid #EDE7F6;
}

.step {
	flex: 1;
	padding: 10px;
	text-align: center;
	font-size: 13px;
	background: #F8F6FF;
	color: #aaa;
	cursor: default;
	border-right: 1px solid #EDE7F6;
}

.step:last-child {
	border-right: none;
}

.step.active {
	background: #9370DB;
	color: white;
	font-weight: bold;
}

.step.done {
	background: #EDE7F6;
	color: #6A3DB8;
}

/* Form fields */
.field-group {
	display: flex;
	flex-wrap: wrap;
	gap: 14px;
	margin-bottom: 14px;
}

.field {
	flex: 1;
	min-width: 200px;
	display: flex;
	flex-direction: column;
	gap: 5px;
}

.field label {
	font-size: 13px;
	color: #666;
	font-weight: bold;
}

.field input, .field select, .field textarea {
	padding: 10px 12px;
	border: 1px solid #ddd;
	border-radius: 8px;
	font-size: 14px;
	width: 100%;
	outline: none;
	transition: border 0.15s;
}

.field input:focus, .field select:focus, .field textarea:focus {
	border-color: #9370DB;
}

.field textarea {
	resize: vertical;
	min-height: 70px;
}

/* Payment options */
.payment-options {
	display: flex;
	gap: 14px;
	flex-wrap: wrap;
	margin-bottom: 14px;
}

.pay-opt {
	flex: 1;
	min-width: 140px;
	border: 2px solid #eee;
	border-radius: 10px;
	padding: 14px;
	cursor: pointer;
	text-align: center;
	transition: border 0.15s, background 0.15s;
}

.pay-opt:hover {
	border-color: #9370DB;
}

.pay-opt.selected {
	border-color: #9370DB;
	background: #F3EEFF;
}

.pay-opt .pay-icon {
	font-size: 28px;
	margin-bottom: 6px;
	color: #7C3AED;
}

.pay-opt .pay-label {
	font-size: 13px;
	font-weight: bold;
	color: #444;
}

.pay-opt input[type=radio] {
	display: none;
}

/* Order summary in checkout */
.order-summary {
	background: #F8F6FF;
	border-radius: 10px;
	padding: 16px;
	margin-bottom: 18px;
}

.order-summary h3 {
	margin: 0 0 12px;
	font-size: 15px;
	color: #555;
}

.summary-row {
	display: flex;
	justify-content: space-between;
	font-size: 14px;
	color: #666;
	padding: 4px 0;
}

.summary-row.total-row {
	font-size: 16px;
	font-weight: bold;
	color: #7C3AED;
	border-top: 1px solid #ddd;
	margin-top: 8px;
	padding-top: 10px;
}

.nav-btns {
	display: flex;
	gap: 10px;
	margin-top: 6px;
}

.btn-back {
	flex: 1;
	padding: 12px;
	background: #f0eeff;
	color: #6A3DB8;
	border: none;
	border-radius: 10px;
	font-size: 15px;
	cursor: pointer;
}

.btn-next {
	flex: 2;
	padding: 12px;
	background: #9370DB;
	color: white;
	border: none;
	border-radius: 10px;
	font-size: 15px;
	cursor: pointer;
	transition: background 0.2s;
}

.btn-next:hover {
	background: #7B68EE;
}

.btn-confirm {
	width: 100%;
	padding: 14px;
	background: #27ae60;
	color: white;
	border: none;
	border-radius: 10px;
	font-size: 16px;
	cursor: pointer;
	margin-top: 6px;
	transition: background 0.2s;
}

.btn-confirm:hover {
	background: #219a52;
}


</style>
</head>
<body>

	<%@ include file="navbar.jsp"%>

	<div class="page-wrap">

		<!-- ── CART ── -->
		<div class="cart-box">
			<h2>Your Cart 🛒</h2>

			<%
			if (cart.isEmpty()) {
			%>
			<div class="empty-cart">
				<div class="icon">🛍️</div>
				<p>Your cart is empty</p>
				<p style="font-size: 14px;">Add some items from the catalogue</p>
				<a href="<%=request.getContextPath()%>/dashboard">Browse Items</a>
			</div>
			<%
			} else {
			for (String item : cart.keySet()) {
				int qty = cart.get(item);
				double price = prices.getOrDefault(item, 0.0);
				double itTotal = price * qty;
				String imgFile = cartImages.getOrDefault(item, "");
			%>
			<div class="cart-item">

				<!-- Image -->
				<%
				if (imgFile != null && !imgFile.isEmpty()) {
				%>
				<img class="item-img"
					src="<%=request.getContextPath()%>/images/<%=imgFile%>"
					alt="<%=item%>"
					onerror="this.style.display='none';this.nextElementSibling.style.display='flex';">
				<div class="item-img-placeholder" style="display: none;">👗</div>
				<%
				} else {
				%>
				<div class="item-img-placeholder">👗</div>
				<%
				}
				%>

				<!-- Info -->
				<div class="item-info">
					<div class="item-name"><%=item.split(" \\(")[0]%></div>
					<%
					String displayColor = "";
					try {
						displayColor = item.substring(item.indexOf("(") + 1, item.indexOf(")"));
					} catch (Exception ignored) {
					}
					%>
					<div class="item-meta">Color: <%=displayColor%></div>
					<div class="item-price">Rs <%=String.format("%.0f", price)%> each</div>
				</div>

				<!-- Qty controls -->
				<div class="qty-controls">
					<form action="<%=request.getContextPath()%>/update-item"
						method="post" style="display: contents;">
						<input type="hidden" name="item" value="<%=item%>">
						<button type="submit" name="action" value="decrease"
							class="qty-btn">−</button>
						<span class="qty-num"><%=qty%></span>
						<button type="submit" name="action" value="increase"
							class="qty-btn">+</button>
					</form>
				</div>

				<!-- Item total -->
				<div class="item-total">Rs <%=String.format("%.0f", itTotal)%></div>

				<!-- Remove -->
				<form action="<%=request.getContextPath()%>/update-item"
					method="post" style="display: contents;">
					<input type="hidden" name="item" value="<%=item%>">
					<button type="submit" name="action" value="remove"
						class="remove-btn" title="Remove">✕</button>
				</form>

			</div>
			<%
			}
			%>

			<div class="total-bar">
				<span class="total-label">Grand Total</span>
				<span class="total-amount">Rs <%=String.format("%.0f", grandTotal)%></span>
			</div>

			<button class="checkout-btn" onclick="openCheckout()">Proceed to Checkout →</button>

			<%
			}
			%>
		</div>

		<!-- ── CHECKOUT PANEL ── -->
		<div class="checkout-panel" id="checkoutPanel">
			<h2>Checkout</h2>

			<!-- Steps -->
			<div class="steps">
				<div class="step active" id="step1Indicator">1. Delivery Details</div>
				<div class="step" id="step2Indicator">2. Payment</div>
				<div class="step" id="step3Indicator">3. Confirm</div>
			</div>

			<form action="<%=request.getContextPath()%>/checkout" method="post"
				id="checkoutForm" onsubmit="return validateForm()">

				<!-- ✅ FIX: sends grand total to the servlet -->
				<input type="hidden" name="total" value="<%=String.format("%.0f", grandTotal)%>">

				<!-- STEP 1: Delivery Details -->
				<div id="step1">

					<div class="field-group">
						<div class="field">
							<label>Name</label>
							<input type="text" id="name" name="full_name"
								placeholder="<%=userName%>" required>
						</div>
						<div class="field">
							<label>Phone Number</label>
							<input type="tel" id="phone" name="phone"
								placeholder="98XXXXXXXX" maxlength="10" required>
						</div>
					</div>

					<div class="field-group">
						<div class="field">
							<label>Delivery Address</label>
							<textarea id="address" name="address"
								placeholder="Street, City, District..." required></textarea>
						</div>
					</div>

					<div class="nav-btns">
						<button type="button" class="btn-back" onclick="closeCheckout()">← Back to Cart</button>
						<button type="button" class="btn-next" onclick="validateStep1()">Next: Payment →</button>
					</div>

				</div>

				<!-- STEP 2: Payment Method (COD only) -->
				<div id="step2" style="display: none;">

					<p style="color: #666; font-size: 14px; margin-bottom: 14px;">
						Payment Method
					</p>

					<div class="payment-options">
						<label class="pay-opt selected" style="pointer-events: none;">
							<div class="pay-icon">
								<i class="fa-solid fa-truck"></i>
							</div>
							<div class="pay-label">Cash on Delivery</div>
						</label>
					</div>

					<input type="hidden" name="payment_method" value="cod">

					<div class="nav-btns">
						<button type="button" class="btn-back" onclick="goToStep(1)">← Back</button>
						<button type="button" class="btn-next" onclick="goToStep(3)">Next: Review →</button>
					</div>

				</div>

				<!-- STEP 3: Confirm -->
				<div id="step3" style="display: none;">
					<div class="order-summary">
						<h3>Order Summary</h3>
						<%
						for (String item : cart.keySet()) {
							int qty = cart.get(item);
							double price = prices.getOrDefault(item, 0.0);
							String nm = item.split(" \\(")[0];
						%>
						<div class="summary-row">
							<span><%=nm%> × <%=qty%></span>
							<span>Rs <%=String.format("%.0f", price * qty)%></span>
						</div>
						<%
						}
						%>
						<div class="summary-row total-row">
							<span>Total</span>
							<span>Rs <%=String.format("%.0f", grandTotal)%></span>
						</div>
					</div>

					<p style="font-size: 13px; color: #888; margin-bottom: 14px;">
						✅ By confirming you agree to our delivery terms. Your order will
						be processed shortly.
					</p>

					<div class="nav-btns">
						<button type="button" class="btn-back" onclick="goToStep(2)">← Back</button>
					</div>
					<button type="submit" class="btn-confirm">✅ Confirm Order</button>
				</div>

			</form>
		</div>

	</div>

	<%@ include file="bottom.jsp" %>

	<script>
		function openCheckout() {
			document.getElementById('checkoutPanel').classList.add('open');
			document.getElementById('checkoutPanel').scrollIntoView({ behavior: 'smooth' });
		}

		function closeCheckout() {
			document.getElementById('checkoutPanel').classList.remove('open');
			window.scrollTo({ top: 0, behavior: 'smooth' });
		}

		function goToStep(n) {
			[1, 2, 3].forEach(function(i) {
				document.getElementById('step' + i).style.display = (i === n) ? 'block' : 'none';
				document.getElementById('step' + i + 'Indicator').className =
					'step' + (i === n ? ' active' : (i < n ? ' done' : ''));
			});
		}

		function validateStep1() {
			var name    = document.getElementById("name").value.trim();
			var phone   = document.getElementById("phone").value.trim();
			var address = document.getElementById("address").value.trim();

			if (name.length < 2) {
				alert("Please enter your  name");
				return;
			}
			if (!/^98\d{8}$/.test(phone)) {
				alert("Enter valid Nepal phone number");
				return;
			}
			if (address.length < 5) {
				alert("Please enter a valid address");
				return;
			}
			goToStep(2);
		}

		function validateForm() {
			var name    = document.getElementById("name").value.trim();
			var phone   = document.getElementById("phone").value.trim();
			var address = document.getElementById("address").value.trim();

			if (name.length < 2) {
				alert("Please enter your name");
				return false;
			}
			if (!/^98\d{8}$/.test(phone)) {
				alert("Enter valid Nepal phone number");
				return false;
			}
			if (address.length < 5) {
				alert("Please enter a valid address");
				return false;
			}
			return true;
		}
	</script>

</body>
</html>
