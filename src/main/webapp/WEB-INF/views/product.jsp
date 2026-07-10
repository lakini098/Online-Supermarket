<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${product.name} - FreshMart</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="/assets/css/style.css">
    <style>
        .product-detail-layout {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 3rem;
            margin-top: 2rem;
            background: var(--card-bg);
            border: 1px solid var(--border-color);
            border-radius: 20px;
            padding: 3rem;
        }
        .product-detail-image-container {
            width: 100%;
            height: 400px;
            border-radius: 16px;
            overflow: hidden;
            display: flex;
            align-items: center;
            justify-content: center;
            background: linear-gradient(135deg, #1e293b 0%, #0f172a 100%);
        }
        .product-detail-image {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }
        .product-detail-emoji {
            font-size: 8rem;
        }
        .product-detail-info h1 {
            font-size: 2.5rem;
            margin-bottom: 0.5rem;
        }
        .product-detail-category {
            color: var(--primary-color);
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 1px;
            margin-bottom: 1.5rem;
        }
        .product-detail-price {
            font-size: 2rem;
            font-weight: 800;
            color: var(--accent-color);
            margin-bottom: 1.5rem;
        }
        .product-detail-desc {
            color: var(--text-muted);
            line-height: 1.8;
            margin-bottom: 2rem;
            font-size: 1.05rem;
        }
        .add-to-cart-section {
            display: flex;
            gap: 1rem;
            align-items: center;
            padding-top: 2rem;
            border-top: 1px solid var(--border-color);
        }
        .qty-input-large {
            width: 80px;
            height: 48px;
            font-size: 1.2rem;
            text-align: center;
        }
        .btn-large {
            height: 48px;
            font-size: 1.1rem;
            padding: 0 2rem;
            flex: 1;
        }
        .stock-info {
            margin-bottom: 1rem;
            font-weight: 600;
        }
    </style>
</head>
<body>
    <jsp:include page="/WEB-INF/views/partials/header.jsp" />
    <main>
        <div style="margin-bottom: 1rem;">
            <a href="/" style="color: var(--primary-color); text-decoration: none; font-weight: 600;">&larr; Back to Products</a>
        </div>
        
        <div class="product-detail-layout">
            <div class="product-detail-image-container">
                <c:choose>
                    <c:when test="${not empty product.imageUrl}">
                        <img src="${product.imageUrl}" alt="${product.name}" class="product-detail-image">
                    </c:when>
                    <c:otherwise>
                        <div class="product-detail-emoji">🥬</div>
                    </c:otherwise>
                </c:choose>
            </div>
            
            <div class="product-detail-info">
                <div class="product-detail-category">${product.category != null ? product.category.name : 'General'}</div>
                <h1>${product.name}</h1>
                <div class="product-detail-price">Rs. <fmt:formatNumber value="${product.price}" pattern="#,##0.00" /> / ${product.priceUnit}</div>
                
                <c:choose>
                    <c:when test="${product.stockQuantity <= 0}">
                        <div class="stock-info" style="color: #ef4444;">Out of Stock</div>
                    </c:when>
                    <c:when test="${product.stockQuantity < 10}">
                        <div class="stock-info" style="color: #f59e0b;">Hurry! Only ${product.stockQuantity} ${product.stockUnit} left in stock.</div>
                    </c:when>
                    <c:otherwise>
                        <div class="stock-info" style="color: #10b981;">In Stock (${product.stockQuantity} ${product.stockUnit} available)</div>
                    </c:otherwise>
                </c:choose>

                <div class="product-detail-desc">
                    ${product.description}
                </div>
                
                <c:if test="${product.stockQuantity > 0}">
                    <form action="/cart/add" method="POST" class="add-to-cart-section">
                        <input type="hidden" name="productId" value="${product.id}">
                        <label style="color:var(--text-muted); font-size:0.9rem;">Quantity (number of ${product.priceUnit})</label>
                        <div style="display:flex; align-items:center; gap:12px; margin-top:8px;">
                            <input type="number" step="1" name="quantity" value="1" min="1" class="form-control qty-input-large">
                            <span style="font-weight:bold; font-size:1.1rem; color:var(--text-muted);">× ${product.priceUnit}</span>
                        </div>
                        <button type="submit" class="btn-primary btn-large" style="margin-top:12px;">Add to Cart</button>
                    </form>
                </c:if>
            </div>
        </div>
    </main>
    <jsp:include page="/WEB-INF/views/partials/footer.jsp" />
</body>
</html>
