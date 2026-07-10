<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Checkout - FreshMart</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="/assets/css/style.css">
</head>
<body>
    <jsp:include page="/WEB-INF/views/partials/header.jsp" />
    <main>
        <div class="page-header">
            <h1>Secure Checkout</h1>
            <a href="/cart" style="color:var(--text-muted); text-decoration:none;">← Back to Cart</a>
        </div>
        
        <c:if test="${not empty error}">
            <div class="alert alert-error">${error}</div>
        </c:if>

        <div class="checkout-layout">
            <!-- Checkout Form -->
            <form action="/checkout" method="POST" class="checkout-form">
                <div class="form-section">
                    <h3>Shipping Details</h3>
                    <div class="form-group">
                        <label for="address">Street Address</label>
                        <input type="text" id="address" name="address" class="form-control" required placeholder="123 Main St">
                    </div>
                    <div class="form-row">
                        <div class="form-group">
                            <label for="city">City</label>
                            <input type="text" id="city" name="city" class="form-control" required placeholder="City name">
                        </div>
                        <div class="form-group">
                            <label for="zip">Zip / Postal Code</label>
                            <input type="text" id="zip" name="zip" class="form-control" required placeholder="12345">
                        </div>
                    </div>
                </div>

                <div class="form-section">
                    <h3>Payment Method</h3>
                    <div style="padding:15px; background:rgba(10,15,30,0.6); border:1px solid var(--border-color); border-radius:10px; margin-bottom:1rem; cursor:pointer;" onclick="document.getElementById('cod_radio').click()">
                        <label style="display:flex; align-items:center; gap:10px; cursor:pointer;">
                            <input type="radio" name="payment" id="cod_radio" value="cod" checked onchange="togglePayment('cod')">
                            <span style="font-weight:600;">Cash on Delivery (COD)</span>
                        </label>
                        <p style="color:var(--text-muted); font-size:0.85rem; margin-top:8px; margin-left:25px;">
                            Pay securely with cash when your order arrives.
                        </p>
                    </div>

                    <div style="padding:15px; background:rgba(10,15,30,0.6); border:1px solid var(--border-color); border-radius:10px; margin-bottom:1rem; cursor:pointer;" onclick="document.getElementById('card_radio').click()">
                        <label style="display:flex; align-items:center; gap:10px; cursor:pointer;">
                            <input type="radio" name="payment" id="card_radio" value="card" onchange="togglePayment('card')">
                            <span style="font-weight:600;">Credit / Debit Card</span>
                        </label>
                        <div id="card_details" style="display:none; margin-top:15px; margin-left:25px; padding-top:15px; border-top:1px solid var(--border-color);" onclick="event.stopPropagation()">
                            <div class="form-group">
                                <label for="card_name">Name on Card</label>
                                <input type="text" id="card_name" class="form-control" placeholder="John Doe">
                            </div>
                            <div class="form-group">
                                <label for="card_number">Card Number</label>
                                <input type="text" id="card_number" class="form-control" placeholder="0000 0000 0000 0000" maxlength="19">
                            </div>
                            <div class="form-row">
                                <div class="form-group">
                                    <label for="expiry">Expiry Date</label>
                                    <input type="text" id="expiry" class="form-control" placeholder="MM/YY" maxlength="5">
                                </div>
                                <div class="form-group">
                                    <label for="cvv">CVV</label>
                                    <input type="text" id="cvv" class="form-control" placeholder="123" maxlength="4">
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <script>
                    function togglePayment(method) {
                        const cardDetails = document.getElementById('card_details');
                        const cardInputs = cardDetails.querySelectorAll('input');
                        if (method === 'card') {
                            cardDetails.style.display = 'block';
                            cardInputs.forEach(input => input.setAttribute('required', 'required'));
                        } else {
                            cardDetails.style.display = 'none';
                            cardInputs.forEach(input => input.removeAttribute('required'));
                        }
                    }
                </script>

                <button type="submit" class="btn-primary btn-accent" style="font-size:1.1rem; padding:16px;">Place Order</button>
            </form>

            <!-- Order Summary Sidebar -->
            <div class="checkout-summary">
                <h3>Order Summary</h3>
                <div class="summary-items">
                    <c:forEach var="item" items="${cartItems}">
                        <div class="summary-item">
                            <span class="summary-item-name">${item.quantity} ${item.unit} x ${item.name}</span>
                            <span class="summary-item-price">Rs. <fmt:formatNumber value="${item.total}" pattern="#,##0.00" /></span>
                        </div>
                    </c:forEach>
                </div>
                
                <div class="summary-divider"></div>
                
                <div class="summary-row">
                    <span>Subtotal</span>
                    <span>Rs. <fmt:formatNumber value="${grandTotal}" pattern="#,##0.00" /></span>
                </div>
                <div class="summary-row">
                    <span>Shipping</span>
                    <span style="color:#10b981;">Free</span>
                </div>
                
                <div class="summary-divider"></div>
                
                <div class="summary-row total" style="font-size:1.2rem;">
                    <span>Total</span>
                    <span style="color:var(--accent-color);">Rs. <fmt:formatNumber value="${grandTotal}" pattern="#,##0.00" /></span>
                </div>
            </div>
        </div>
    </main>
    <jsp:include page="/WEB-INF/views/partials/footer.jsp" />
</body>
</html>
