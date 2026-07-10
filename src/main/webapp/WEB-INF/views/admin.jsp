<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - FreshMart</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="/assets/css/style.css">
    <style>
        .admin-layout {
            display: grid;
            grid-template-columns: 240px 1fr;
            gap: 2rem;
            align-items: start;
        }
        .admin-sidebar {
            background: var(--card-bg);
            border: 1px solid var(--border-color);
            border-radius: 16px;
            padding: 1.5rem;
            position: sticky;
            top: 90px;
        }
        .admin-nav {
            display: flex;
            flex-direction: column;
            gap: 8px;
        }
        .admin-nav a {
            padding: 10px 14px;
            border-radius: 8px;
            color: var(--text-muted);
            text-decoration: none;
            font-weight: 500;
            transition: all 0.2s;
        }
        .admin-nav a:hover, .admin-nav a.active {
            background: rgba(59, 130, 246, 0.15);
            color: var(--primary-color);
        }
        
        .stat-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 1.5rem;
            margin-bottom: 2rem;
        }
        .stat-card {
            background: var(--card-bg);
            border: 1px solid var(--border-color);
            border-radius: 14px;
            padding: 1.5rem;
        }
        .stat-title {
            color: var(--text-muted);
            font-size: 0.85rem;
            margin-bottom: 0.5rem;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        .stat-value {
            font-size: 2rem;
            font-weight: 800;
            color: var(--text-color);
        }

        .data-table {
            width: 100%;
            border-collapse: collapse;
            background: var(--card-bg);
            border-radius: 14px;
            overflow: hidden;
            border: 1px solid var(--border-color);
        }
        .data-table th, .data-table td {
            padding: 1rem;
            text-align: left;
            border-bottom: 1px solid var(--border-color);
        }
        .data-table th {
            background: rgba(15, 23, 42, 0.4);
            color: var(--text-muted);
            font-size: 0.85rem;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        .data-table tr:last-child td {
            border-bottom: none;
        }
    </style>
</head>
<body>
    <jsp:include page="/WEB-INF/views/partials/header.jsp" />
    <main>
        <div class="page-header">
            <h1>Admin Dashboard</h1>
        </div>

        <c:if test="${not empty param.success}">
            <div class="alert alert-success">${param.success}</div>
        </c:if>
        <c:if test="${not empty param.error}">
            <div class="alert alert-danger" style="background:#fef2f2; border:1px solid #f87171; color:#b91c1c; padding:12px 16px; border-radius:8px; margin-bottom:1.5rem;">${param.error}</div>
        </c:if>

        <div class="admin-layout">
            <!-- Sidebar -->
            <div class="admin-sidebar">
                <div class="admin-nav">
                    <a href="/admin?tab=overview" class="${tab == 'overview' ? 'active' : ''}">Overview</a>
                    <a href="/admin?tab=categories" class="${tab == 'categories' ? 'active' : ''}">Manage Categories</a>
                    <a href="/admin?tab=products" class="${tab == 'products' ? 'active' : ''}">Manage Products</a>
                    <a href="/admin?tab=orders" class="${tab == 'orders' ? 'active' : ''}">Manage Orders</a>
                </div>
            </div>

            <!-- Content -->
            <div class="admin-content">
                
                <!-- Stats Overview -->
                <div class="stat-grid">
                    <div class="stat-card">
                        <div class="stat-title">Total Products</div>
                        <div class="stat-value">${totalProducts}</div>
                    </div>
                    <div class="stat-card">
                        <div class="stat-title">Total Orders</div>
                        <div class="stat-value">${totalOrders}</div>
                    </div>
                    <div class="stat-card">
                        <div class="stat-title">Total Users</div>
                        <div class="stat-value">${totalUsers}</div>
                    </div>
                </div>

                <!-- Products Tab -->
                <c:if test="${tab == 'products'}">
                    <div style="display:flex; justify-content:space-between; align-items:center; margin-bottom:1.5rem;">
                        <h2>Product Catalog</h2>
                        <button onclick="document.getElementById('addProductForm').style.display='block'" class="btn-primary" style="width:auto; padding:8px 16px;">+ Add Product</button>
                    </div>

                    <div id="addProductForm" style="display:none; background:var(--card-bg); border:1px solid var(--border-color); border-radius:14px; padding:1.5rem; margin-bottom:2rem;">
                        <h3 style="margin-bottom:1rem; padding-bottom:0.5rem; border-bottom:1px solid var(--border-color);">Add New Product</h3>
                        <form action="/admin/product/add" method="POST">
                            <div class="form-row">
                                <div class="form-group">
                                    <label>Product Name</label>
                                    <input type="text" name="name" class="form-control" required>
                                </div>
                                <div class="form-group">
                                    <label>Category</label>
                                    <select name="categoryId" class="form-control" required>
                                        <c:forEach var="cat" items="${categories}">
                                            <option value="${cat.id}">${cat.name}</option>
                                        </c:forEach>
                                    </select>
                                </div>
                            </div>
                            <div class="form-group">
                                <label>Description</label>
                                <textarea name="description" class="form-control" rows="2" required></textarea>
                            </div>
                            <div class="form-row">
                                <div class="form-group">
                                    <label>Price (Rs.)</label>
                                    <input type="number" step="0.01" name="price" class="form-control" required>
                                </div>
                                <div class="form-group">
                                    <label>Stock Quantity</label>
                                    <input type="number" step="0.01" name="stock" class="form-control" placeholder="e.g. 100" required>
                                </div>
                                <div class="form-group">
                                    <label>Stock Unit (kg/units/litre)</label>
                                    <input type="text" name="stockUnit" class="form-control" list="stockUnitList" placeholder="e.g. kg" required>
                                    <datalist id="stockUnitList">
                                        <option value="kg">
                                        <option value="units">
                                        <option value="litre">
                                        <option value="g">
                                    </datalist>
                                </div>
                            </div>
                            <div class="form-group">
                                <label>Price is per (priceUnit)</label>
                                <input type="text" name="priceUnit" class="form-control" list="priceUnitList" placeholder="e.g. 100g or 1 unit" required>
                                <datalist id="priceUnitList">
                                    <option value="100g">
                                    <option value="500g">
                                    <option value="1kg">
                                    <option value="1 unit">
                                    <option value="1 litre">
                                    <option value="250ml">
                                    <option value="pcs">
                                </datalist>
                                <small style="color:var(--text-muted);">e.g. if price is Rs.65 per 100g, enter "100g" here.</small>
                            </div>
                            <div class="form-group">
                                <label>Image URL</label>
                                <input type="url" name="imageUrl" class="form-control">
                            </div>
                            <div style="display:flex; gap:10px; justify-content:flex-end;">
                                <button type="button" onclick="document.getElementById('addProductForm').style.display='none'" class="btn-primary" style="width:auto; padding:8px 16px; background:#334155;">Cancel</button>
                                <button type="submit" class="btn-primary" style="width:auto; padding:8px 16px;">Save Product</button>
                            </div>
                        </form>
                    </div>

                    <div id="editProductForm" style="display:none; background:var(--card-bg); border:1px solid var(--border-color); border-radius:14px; padding:1.5rem; margin-bottom:2rem;">
                        <h3 style="margin-bottom:1rem; padding-bottom:0.5rem; border-bottom:1px solid var(--border-color);">Edit Product</h3>
                        <form action="/admin/product/edit" method="POST">
                            <input type="hidden" name="productId" id="editProductId">
                            <div class="form-row">
                                <div class="form-group">
                                    <label>Product Name</label>
                                    <input type="text" name="name" id="editProductName" class="form-control" required>
                                </div>
                                <div class="form-group">
                                    <label>Category</label>
                                    <select name="categoryId" id="editProductCategory" class="form-control" required>
                                        <c:forEach var="cat" items="${categories}">
                                            <option value="${cat.id}">${cat.name}</option>
                                        </c:forEach>
                                    </select>
                                </div>
                            </div>
                            <div class="form-group">
                                <label>Description</label>
                                <textarea name="description" id="editProductDesc" class="form-control" rows="2" required></textarea>
                            </div>
                            <div class="form-row">
                                <div class="form-group">
                                    <label>Price (Rs.)</label>
                                    <input type="number" step="0.01" name="price" id="editProductPrice" class="form-control" required>
                                </div>
                                <div class="form-group">
                                    <label>Stock Quantity</label>
                                    <input type="number" step="0.01" name="stock" id="editProductStock" class="form-control" placeholder="e.g. 100" required>
                                </div>
                                <div class="form-group">
                                    <label>Stock Unit (kg/units/litre)</label>
                                    <input type="text" name="stockUnit" id="editProductStockUnit" class="form-control" list="stockUnitList" required>
                                </div>
                            </div>
                            <div class="form-group">
                                <label>Price is per (priceUnit)</label>
                                <input type="text" name="priceUnit" id="editProductPriceUnit" class="form-control" list="priceUnitList" placeholder="e.g. 100g or 1 unit" required>
                                <small style="color:var(--text-muted);">e.g. if price is Rs.65 per 100g, enter "100g" here.</small>
                            </div>
                            <div class="form-group">
                                <label>Image URL</label>
                                <input type="url" name="imageUrl" id="editProductImage" class="form-control">
                            </div>
                            <div style="display:flex; gap:10px; justify-content:flex-end;">
                                <button type="button" onclick="document.getElementById('editProductForm').style.display='none'" class="btn-primary" style="width:auto; padding:8px 16px; background:#334155;">Cancel</button>
                                <button type="submit" class="btn-primary" style="width:auto; padding:8px 16px;">Update Product</button>
                            </div>
                        </form>
                    </div>

                    <script>
                    function openEditProductModal(btn) {
                        document.getElementById('editProductId').value = btn.getAttribute('data-id');
                        document.getElementById('editProductName').value = btn.getAttribute('data-name');
                        document.getElementById('editProductDesc').value = btn.getAttribute('data-desc');
                        document.getElementById('editProductPrice').value = btn.getAttribute('data-price');
                        document.getElementById('editProductStock').value = btn.getAttribute('data-stock');
                        document.getElementById('editProductStockUnit').value = btn.getAttribute('data-stockunit');
                        document.getElementById('editProductPriceUnit').value = btn.getAttribute('data-priceunit');
                        document.getElementById('editProductImage').value = btn.getAttribute('data-image');
                        document.getElementById('editProductCategory').value = btn.getAttribute('data-cat');
                        
                        document.getElementById('editProductForm').style.display = 'block';
                        document.getElementById('addProductForm').style.display = 'none';
                        document.getElementById('editProductForm').scrollIntoView({ behavior: 'smooth' });
                    }
                    </script>

                    <table class="data-table">
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Name</th>
                                <th>Category</th>
                                <th>Price</th>
                                <th>Stock</th>
                                <th>Action</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="p" items="${products}">
                                <tr>
                                    <td>#${p.id}</td>
                                    <td>
                                        <div style="font-weight:600;">${p.name}</div>
                                        <div style="font-size:0.8rem; color:var(--text-muted);">${p.description.length() > 40 ? p.description.substring(0, 40).concat('...') : p.description}</div>
                                    </td>
                                    <td>${p.category.name}</td>
                                    <td>Rs. <fmt:formatNumber value="${p.price}" pattern="#,##0.00" /> / ${p.priceUnit}</td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${p.stockQuantity <= 0}">
                                                <span style="color:#ef4444; font-weight:600;">Out of Stock</span>
                                            </c:when>
                                            <c:otherwise>
                                                ${p.stockQuantity} ${p.stockUnit}
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>
                                        <div style="display: flex; gap: 8px;">
                                            <button type="button" class="btn-primary" style="width:auto; padding:4px 10px;" 
                                                    data-id="${p.id}"
                                                    data-name="<c:out value='${p.name}'/>"
                                                    data-desc="<c:out value='${p.description}'/>"
                                                    data-price="${p.price}"
                                                    data-stock="${p.stockQuantity}"
                                                    data-stockunit="${p.stockUnit}"
                                                    data-priceunit="${p.priceUnit}"
                                                    data-image="<c:out value='${p.imageUrl}'/>"
                                                    data-cat="${p.category.id}"
                                                    onclick="openEditProductModal(this)">Edit</button>
                                            <form action="/admin/product/delete" method="POST" onsubmit="return confirm('Delete <c:out value='${p.name}'/>?');">
                                                <input type="hidden" name="productId" value="${p.id}">
                                                <button type="submit" class="btn-remove" style="width:auto; padding:4px 10px;">Delete</button>
                                            </form>
                                        </div>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </c:if>

                <!-- Orders Tab -->
                <c:if test="${tab == 'orders'}">
                    <h2 style="margin-bottom:1.5rem;">Recent Orders</h2>
                    
                    <table class="data-table">
                        <thead>
                            <tr>
                                <th>Order ID</th>
                                <th>Customer</th>
                                <th>Amount</th>
                                <th>Status</th>
                                <th>Action</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="o" items="${orders}">
                                <tr>
                                    <td>#${o.id}</td>
                                    <td>
                                        <div style="font-weight:600;">${o.user.username}</div>
                                        <div style="font-size:0.8rem; color:var(--text-muted);">${o.shippingAddress}</div>
                                    </td>
                                    <td>Rs. <fmt:formatNumber value="${o.totalAmount}" pattern="#,##0.00" /></td>
                                    <td>
                                        <span class="status-badge status-${o.status.toLowerCase()}">${o.status}</span>
                                    </td>
                                    <td>
                                        <form action="/admin/order/update" method="POST" style="display:flex; gap:8px;">
                                            <input type="hidden" name="orderId" value="${o.id}">
                                            <select name="status" class="form-control" style="padding:6px; font-size:0.8rem;">
                                                <option value="PENDING" ${o.status == 'PENDING' ? 'selected' : ''}>Pending</option>
                                                <option value="PROCESSING" ${o.status == 'PROCESSING' ? 'selected' : ''}>Processing</option>
                                                <option value="SHIPPED" ${o.status == 'SHIPPED' ? 'selected' : ''}>Shipped</option>
                                                <option value="DELIVERED" ${o.status == 'DELIVERED' ? 'selected' : ''}>Delivered</option>
                                                <option value="CANCELLED" ${o.status == 'CANCELLED' ? 'selected' : ''}>Cancelled</option>
                                            </select>
                                            <button type="submit" class="btn-primary" style="width:auto; padding:6px 10px; font-size:0.8rem;">Update</button>
                                        </form>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </c:if>

                <!-- Categories Tab -->
                <c:if test="${tab == 'categories'}">
                    <div style="display:flex; justify-content:space-between; align-items:center; margin-bottom:1.5rem;">
                        <h2>Product Categories</h2>
                        <button onclick="document.getElementById('addCategoryForm').style.display='block'" class="btn-primary" style="width:auto; padding:8px 16px;">+ Add Category</button>
                    </div>

                    <div id="addCategoryForm" style="display:none; background:var(--card-bg); border:1px solid var(--border-color); border-radius:14px; padding:1.5rem; margin-bottom:2rem;">
                        <h3 style="margin-bottom:1rem; padding-bottom:0.5rem; border-bottom:1px solid var(--border-color);">Add New Category</h3>
                        <form action="/admin/category/add" method="POST">
                            <div class="form-group">
                                <label>Category Name</label>
                                <input type="text" name="name" class="form-control" required>
                            </div>
                            <div class="form-group">
                                <label>Description</label>
                                <textarea name="description" class="form-control" rows="2" required></textarea>
                            </div>
                            <div style="display:flex; gap:10px; justify-content:flex-end;">
                                <button type="button" onclick="document.getElementById('addCategoryForm').style.display='none'" class="btn-primary" style="width:auto; padding:8px 16px; background:#334155;">Cancel</button>
                                <button type="submit" class="btn-primary" style="width:auto; padding:8px 16px;">Save Category</button>
                            </div>
                        </form>
                    </div>

                    <table class="data-table">
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Name</th>
                                <th>Description</th>
                                <th>Action</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="c" items="${categories}">
                                <tr>
                                    <td>#${c.id}</td>
                                    <td style="font-weight:600;">${c.name}</td>
                                    <td style="font-size:0.85rem; color:var(--text-muted);">${c.description}</td>
                                    <td>
                                        <form action="/admin/category/delete" method="POST" onsubmit="return confirm('Delete ${c.name}? This might fail if products belong to it.');">
                                            <input type="hidden" name="categoryId" value="${c.id}">
                                            <button type="submit" class="btn-remove" style="width:auto; padding:4px 10px;">Delete</button>
                                        </form>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </c:if>

            </div>
        </div>
    </main>
    <jsp:include page="/WEB-INF/views/partials/footer.jsp" />
</body>
</html>
