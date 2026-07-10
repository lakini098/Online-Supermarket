<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Compute cart count for badge
    java.util.Map<Integer,Integer> headerCart = (java.util.Map<Integer,Integer>) session.getAttribute("cart");
    int headerCartCount = 0;
    if (headerCart != null) for (int q : headerCart.values()) headerCartCount += q;
    String currentUser = (String) session.getAttribute("username");
    String role = (String) session.getAttribute("role");
%>
<header>
    <a href="<%= request.getContextPath() %>/" class="logo">🛒 FreshMart</a>
    <nav>
        <a href="<%= request.getContextPath() %>/" id="nav-home">Home</a>
        <a href="<%= request.getContextPath() %>/cart" class="cart-icon" id="nav-cart">
            Cart
            <% if (headerCartCount > 0) { %>
                <span class="cart-count"><%= headerCartCount %></span>
            <% } %>
        </a>
        <% if (currentUser != null) { %>
            <a href="<%= request.getContextPath() %>/my_orders" id="nav-orders">My Orders</a>
            <% if ("ADMIN".equals(role)) { %>
                <a href="<%= request.getContextPath() %>/admin" style="color: var(--accent-color);" id="nav-admin">Admin</a>
            <% } %>
            <a href="<%= request.getContextPath() %>/logout" id="nav-logout">Logout (<%= currentUser %>)</a>
        <% } else { %>
            <a href="<%= request.getContextPath() %>/login" id="nav-login">Login</a>
            <a href="<%= request.getContextPath() %>/register" class="nav-register" id="nav-register">Register</a>
        <% } %>
    </nav>
</header>
