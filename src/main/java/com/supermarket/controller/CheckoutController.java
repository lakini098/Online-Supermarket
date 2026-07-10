package com.supermarket.controller;

import com.supermarket.model.Order;
import com.supermarket.model.OrderItem;
import com.supermarket.model.Product;
import com.supermarket.model.User;
import com.supermarket.repository.OrderItemRepository;
import com.supermarket.repository.OrderRepository;
import com.supermarket.repository.ProductRepository;
import com.supermarket.repository.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import jakarta.servlet.http.HttpSession;
import jakarta.transaction.Transactional;
import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Controller
public class CheckoutController {

    @Autowired
    private ProductRepository productRepository;

    @Autowired
    private UserRepository userRepository;

    @Autowired
    private OrderRepository orderRepository;

    @Autowired
    private OrderItemRepository orderItemRepository;

    @GetMapping("/checkout")
    public String checkoutPage(HttpSession session, Model model) {
        if (session.getAttribute("userId") == null) {
            return "redirect:/login";
        }

        Map<Integer, Double> cart = getCartFromSession(session);
        if (cart.isEmpty()) {
            return "redirect:/cart";
        }

        List<Map<String, Object>> cartItems = new ArrayList<>();
        double grandTotal = 0;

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
            cartItems.add(item);
        }

        model.addAttribute("cartItems", cartItems);
        model.addAttribute("grandTotal", grandTotal);
        return "checkout";
    }

    @PostMapping("/checkout")
    @Transactional
    public String placeOrder(@RequestParam String address, @RequestParam String city, 
                             @RequestParam String zip, @RequestParam(required = false) String payment, 
                             HttpSession session, Model model) {
        
        Integer userId = (Integer) session.getAttribute("userId");
        if (userId == null) {
            return "redirect:/login";
        }

        Map<Integer, Double> cart = getCartFromSession(session);
        if (cart.isEmpty()) {
            return "redirect:/cart";
        }

        try {
            User user = userRepository.findById(userId).orElseThrow();
            String fullAddress = address + ", " + city + " " + zip;
            
            List<Product> products = productRepository.findAllById(cart.keySet());
            BigDecimal grandTotal = BigDecimal.ZERO;
            List<OrderItem> orderItems = new ArrayList<>();

            // Calculate total and prepare items
            for (Product p : products) {
                double qty = cart.getOrDefault(p.getId(), 0.0);
                BigDecimal price = p.getPrice();
                grandTotal = grandTotal.add(price.multiply(BigDecimal.valueOf(qty)));
                
                // Check stock (basic validation)
                if (p.getStockQuantity() < qty) {
                    throw new RuntimeException("Not enough stock for " + p.getName());
                }
            }

            // Create Order
            Order order = new Order();
            order.setUser(user);
            order.setShippingAddress(fullAddress);
            order.setTotalAmount(grandTotal);
            if ("card".equals(payment)) {
                order.setPaymentStatus("PAID");
            }
            order = orderRepository.save(order);

            // Create Items and update stock
            for (Product p : products) {
                double qty = cart.getOrDefault(p.getId(), 0.0);
                
                OrderItem item = new OrderItem();
                item.setOrder(order);
                item.setProduct(p);
                item.setQuantity(qty);
                item.setPrice(p.getPrice());
                orderItemRepository.save(item);

                p.setStockQuantity(p.getStockQuantity() - qty);
                productRepository.save(p);
            }

            session.removeAttribute("cart");
            return "redirect:/order_success?orderId=" + order.getId();

        } catch (Exception e) {
            model.addAttribute("error", "Order failed: " + e.getMessage());
            return checkoutPage(session, model);
        }
    }

    @GetMapping("/order_success")
    public String orderSuccess(@RequestParam(required = false) Integer orderId, Model model) {
        model.addAttribute("orderId", orderId);
        return "order_success";
    }

    @GetMapping("/my_orders")
    public String myOrders(HttpSession session, Model model) {
        Integer userId = (Integer) session.getAttribute("userId");
        if (userId == null) {
            return "redirect:/login";
        }
        
        List<Order> orders = orderRepository.findByUserIdOrderByCreatedAtDesc(userId);
        model.addAttribute("orders", orders);
        return "my_orders";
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
            session.removeAttribute("cart");
            return new HashMap<>();
        }
    }
}

