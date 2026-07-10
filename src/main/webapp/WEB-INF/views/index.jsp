<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>FreshMart - Online Supermarket</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="/assets/css/style.css">
</head>
<body>
<jsp:include page="/WEB-INF/views/partials/header.jsp" />
<main>
    <!-- Hero Section -->
    <div class="hero">
        <span class="hero-badge">🛒 Fresh Every Day</span>
        <h1>Your Local Supermarket,<br><span class="gradient-text">Now Online</span></h1>
        <p>Premium quality groceries delivered to your doorstep. Fresh produce, dairy, bakery and more.</p>
        
        <!-- Search -->
        <form action="/index" method="GET" class="hero-search">
            <input type="text" name="search" value="${search}" placeholder="Search for products..." class="search-input">
            <button type="submit" class="search-btn" id="btn-search">Search</button>
        </form>
    </div>
    
    <!-- Category Filter -->
    <div class="category-filter">
        <a href="/index" class="cat-pill ${empty selectedCategory ? 'active' : ''}">All Products</a>
        <c:forEach var="cat" items="${categories}">
            <a href="/index?category=${cat.id}" class="cat-pill ${selectedCategory == cat.id ? 'active' : ''}">
                ${cat.name}
            </a>
        </c:forEach>
    </div>
    
    <!-- Results header -->
    <div style="display:flex; justify-content:space-between; align-items:center; margin-bottom: 1.5rem;">
        <h2 style="font-size:1.2rem; color:#94a3b8;">
            <c:if test="${not empty search}"> Results for "${search}" - </c:if>
            ${products.size()} product(s) found
        </h2>
    </div>
    
    <!-- Product Grid -->
    <div class="product-grid">
    <c:choose>
        <c:when test="${empty products}">
            <div class="empty-state" style="grid-column: 1 / -1; text-align: center; padding: 4rem;">
                <div style="font-size: 4rem; margin-bottom: 1rem;">🔍</div>
                <h3>No products found</h3>
                <p style="color:#94a3b8;">Try a different search term or category.</p>
            </div>
        </c:when>
        <c:otherwise>
            <c:forEach var="p" items="${products}">
                <div class="product-card">
                    <div class="product-img-wrapper">
                        <a href="/product?id=${p.id}" style="text-decoration: none; display: block; height: 100%;">
                            <c:choose>
                                <c:when test="${not empty p.imageUrl}">
                                    <img src="${p.imageUrl}" alt="${p.name}" class="product-image">
                                </c:when>
                                <c:otherwise>
                                    <div class="product-image-placeholder">
                                        <span>🥬</span>
                                    </div>
                                </c:otherwise>
                            </c:choose>
                        </a>
                        
                        <c:if test="${p.stockQuantity <= 0}">
                            <div class="stock-badge out">Out of Stock</div>
                        </c:if>
                        <c:if test="${p.stockQuantity > 0 && p.stockQuantity < 10}">
                            <div class="stock-badge low">Only ${p.stockQuantity} left!</div>
                        </c:if>
                    </div>
                    <div class="product-info">
                        <div class="product-category">${p.category != null ? p.category.name : 'General'}</div>
                        <a href="/product?id=${p.id}" style="text-decoration: none; color: inherit;"><div class="product-title">${p.name}</div></a>
                        <div class="product-desc">${p.description}</div>
                        <div class="product-footer">
                            <div class="product-price">Rs. <fmt:formatNumber value="${p.price}" pattern="#,##0.00" /> <span style="font-size:0.8rem; color:var(--text-muted); font-weight:normal;">/ ${p.priceUnit}</span></div>
                            <c:choose>
                                <c:when test="${p.stockQuantity > 0}">
                                    <form action="/cart/add" method="POST" class="add-to-cart-form">
                                        <input type="hidden" name="productId" value="${p.id}">
                                        <input type="hidden" name="quantity" value="1">
                                        <button type="submit" class="btn-add-cart">+ Add</button>
                                    </form>
                                </c:when>
                                <c:otherwise>
                                    <button class="btn-add-cart disabled" disabled>Sold Out</button>
                                </c:otherwise>
                            </c:choose>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </c:otherwise>
    </c:choose>
    </div>
</main>
<jsp:include page="/WEB-INF/views/partials/footer.jsp" />
</body>
</html>
