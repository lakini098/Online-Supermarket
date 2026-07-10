<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Order Success - FreshMart</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="/assets/css/style.css">
</head>
<body>
    <jsp:include page="/WEB-INF/views/partials/header.jsp" />
    <main>
        <div class="empty-cart" style="max-width:600px; margin: 4rem auto; padding:4rem 2rem;">
            <div class="empty-cart-icon">🎉</div>
            <h2 style="font-size:2rem; margin-bottom:1rem; font-weight:800; color:var(--text-color);">Order Placed Successfully!</h2>
            
            <c:if test="${not empty orderId}">
                <p style="font-size:1.1rem; color:var(--text-muted); margin-bottom:2rem;">
                    Thank you for shopping with FreshMart. Your order number is <strong style="color:var(--text-color);">#${orderId}</strong>.
                </p>
            </c:if>
            
            <div style="display:flex; gap:1rem; justify-content:center;">
                <a href="/my_orders" class="btn-primary" style="width:auto; padding:12px 24px; background:var(--card-bg); border:1px solid var(--border-color); color:var(--text-color);">View My Orders</a>
                <a href="/index" class="btn-primary btn-accent" style="width:auto; padding:12px 24px;">Continue Shopping</a>
            </div>
        </div>
    </main>
    <jsp:include page="/WEB-INF/views/partials/footer.jsp" />
</body>
</html>
