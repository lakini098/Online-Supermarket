<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Orders - FreshMart</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="/assets/css/style.css">
</head>
<body>
    <jsp:include page="/WEB-INF/views/partials/header.jsp" />
    <main>
        <div class="page-header">
            <h1>My Order History</h1>
        </div>

        <c:choose>
            <c:when test="${empty orders}">
                <div class="empty-cart">
                    <div class="empty-cart-icon">📦</div>
                    <h3>No orders yet</h3>
                    <p>You haven't placed any orders with us.</p>
                    <a href="/index" class="btn-primary">Start Shopping</a>
                </div>
            </c:when>
            <c:otherwise>
                <div class="orders-list">
                    <c:forEach var="order" items="${orders}">
                        <div class="order-card">
                            <div class="order-card-header">
                                <div>
                                    <span class="order-num">Order #${order.id}</span>
                                    <span class="order-date">
                                        <fmt:parseDate value="${order.createdAt}" pattern="yyyy-MM-dd'T'HH:mm" var="parsedDate" type="both" />
                                        <fmt:formatDate value="${parsedDate}" pattern="MMM dd, yyyy" />
                                    </span>
                                </div>
                                <div class="status-badges">
                                    <span class="status-badge status-${order.status.toLowerCase()}">${order.status}</span>
                                    <span class="status-badge status-${order.paymentStatus.toLowerCase()}">${order.paymentStatus}</span>
                                </div>
                            </div>
                            <div class="order-card-body">
                                <div class="order-info">
                                    <span>${order.items.size()} item(s)</span>
                                    <span>•</span>
                                    <span>Shipped to: ${order.shippingAddress}</span>
                                </div>
                                <div class="order-total">
                                    Rs. <fmt:formatNumber value="${order.totalAmount}" pattern="#,##0.00" />
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </c:otherwise>
        </c:choose>
    </main>
    <jsp:include page="/WEB-INF/views/partials/footer.jsp" />
</body>
</html>
