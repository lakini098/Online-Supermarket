<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Your Cart - FreshMart</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="/assets/css/style.css">
</head>
<body>
    <jsp:include page="/WEB-INF/views/partials/header.jsp" />
    <main>
        <div class="page-header">
            <h1>Your Shopping Cart</h1>
            <a href="/index" class="btn-primary" style="width:auto; padding:8px 16px; background:var(--card-bg); border:1px solid var(--border-color); color:var(--text-color);">← Continue Shopping</a>
        </div>

        <c:choose>
            <c:when test="${empty cartItems}">
                <div class="empty-cart">
                    <div class="empty-cart-icon">🛒</div>
                    <h3>Your cart is empty</h3>
                    <p>Looks like you haven't added anything to your cart yet.</p>
                    <a href="/index" class="btn-primary btn-accent">Start Shopping</a>
                </div>
            </c:when>
            <c:otherwise>
                <div class="cart-layout">
                    <!-- Cart Items -->
                    <div class="cart-items">
                        <c:forEach var="item" items="${cartItems}">
                            <div class="cart-item">
                                <div class="cart-item-img">
                                    <c:choose>
                                        <c:when test="${not empty item.imageUrl}">
                                            <img src="${item.imageUrl}" alt="${item.name}">
                                        </c:when>
                                        <c:otherwise>
                                            <div class="product-image-placeholder sm">🥬</div>
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                                <div>
                                    <div class="cart-item-name">${item.name}</div>
                                    <div class="cart-item-price">Rs. <fmt:formatNumber value="${item.price}" pattern="#,##0.00" /> <span style="font-size:0.8rem; color:var(--text-muted);">/ ${item.unit}</span></div>
                                    <c:if test="${item.stock < item.quantity}">
                                        <div style="color:#ef4444; font-size:0.8rem; margin-top:4px;">
                                            Low stock!
                                        </div>
                                    </c:if>
                                </div>
                                <div class="cart-item-controls">
                                    <form action="/cart/update" method="POST" style="display:flex; align-items:center; gap:8px;">
                                        <input type="hidden" name="productId" value="${item.id}">
                                        <span style="font-size:0.85rem; color:var(--text-muted);">Qty:</span>
                                        <input type="number" step="1" name="quantity" value="${item.quantity}" min="1" class="qty-input">
                                        <span style="font-size:0.9rem; font-weight:bold; color:var(--text-muted);">× ${item.unit}</span>
                                        <button type="submit" class="qty-btn" title="Update Quantity">↺</button>
                                    </form>
                                </div>
                                <div style="display:flex; align-items:center; gap:1.5rem; justify-content:flex-end;">
                                    <div class="cart-item-total">Rs. <fmt:formatNumber value="${item.total}" pattern="#,##0.00" /></div>
                                    <form action="/cart/remove" method="POST">
                                        <input type="hidden" name="productId" value="${item.id}">
                                        <button type="submit" class="btn-remove" title="Remove Item">✕</button>
                                    </form>
                                </div>
                            </div>
                        </c:forEach>
                    </div>

                    <!-- Cart Summary -->
                    <div class="cart-summary">
                        <h3>Order Summary</h3>
                        <div class="summary-row">
                            <span>Subtotal (${cartItems.size()} items)</span>
                            <span>Rs. <fmt:formatNumber value="${grandTotal}" pattern="#,##0.00" /></span>
                        </div>
                        <div class="summary-row">
                            <span>Shipping</span>
                            <span style="color:#10b981;">Free</span>
                        </div>
                        <div class="summary-divider"></div>
                        <div class="summary-row total">
                            <span>Total</span>
                            <span>Rs. <fmt:formatNumber value="${grandTotal}" pattern="#,##0.00" /></span>
                        </div>
                        
                        <a href="/checkout" class="btn-primary btn-accent" style="margin-top:1.5rem;">Proceed to Checkout</a>
                    </div>
                </div>
            </c:otherwise>
        </c:choose>
    </main>
    <jsp:include page="/WEB-INF/views/partials/footer.jsp" />
</body>
</html>
