package com.supermarket.controller;

import com.supermarket.model.Product;
import com.supermarket.repository.ProductRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import jakarta.servlet.http.HttpSession;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Controller
public class CartController {

    @Autowired
    private ProductRepository productRepository;

    @GetMapping("/cart")
    public String viewCart(HttpSession session, Model model) {
        Map<Integer, Double> cart = getCartFromSession(session);
        List<Map<String, Object>> cartItems = new ArrayList<>();
        double grandTotal = 0;

        if (!cart.isEmpty()) {
            List<Product> products = productRepository.findAllById(cart.keySet());
            for (Product p : products) {
                double qty = cart.getOrDefault(p.getId(), 0.0);
                double price = p.getPrice().doubleValue();
                double itemTotal = price * qty;
                grandTotal += itemTotal;

                Map<String, Object> item = new HashMap<>();
                item.put("id", p.getId());
                item.put("name", p.getName());
                item.put("price", price);
                item.put("quantity", qty);
                item.put("unit", p.getPriceUnit());
                item.put("total", itemTotal);
                item.put("stock", p.getStockQuantity());
                item.put("imageUrl", p.getImageUrl());
                cartItems.add(item);
            }
        }

        model.addAttribute("cartItems", cartItems);
        model.addAttribute("grandTotal", grandTotal);
        return "cart";
    }

    @PostMapping("/cart/add")
    public String addToCart(@RequestParam Integer productId, @RequestParam Double quantity, HttpSession session) {
        Map<Integer, Double> cart = getCartFromSession(session);
        cart.put(productId, cart.getOrDefault(productId, 0.0) + quantity);
        session.setAttribute("cart", cart);
        return "redirect:/cart";
    }

    @PostMapping("/cart/update")
    public String updateCart(@RequestParam Integer productId, @RequestParam Double quantity, HttpSession session) {
        Map<Integer, Double> cart = getCartFromSession(session);
        if (quantity <= 0) {
            cart.remove(productId);
        } else {
            cart.put(productId, quantity);
        }
        session.setAttribute("cart", cart);
        return "redirect:/cart";
    }

    @PostMapping("/cart/remove")
    public String removeFromCart(@RequestParam Integer productId, HttpSession session) {
        Map<Integer, Double> cart = getCartFromSession(session);
        cart.remove(productId);
        session.setAttribute("cart", cart);
        return "redirect:/cart";
    }

    @SuppressWarnings("unchecked")
    private Map<Integer, Double> getCartFromSession(HttpSession session) {
        try {
            Map<Integer, Double> cart = (Map<Integer, Double>) session.getAttribute("cart");
            if (cart == null) {
                cart = new HashMap<>();
            }
            return cart;
        } catch (ClassCastException e) {
            // Stale session from old Integer-based cart — reset it
            session.removeAttribute("cart");
            return new HashMap<>();
        }
    }
}

