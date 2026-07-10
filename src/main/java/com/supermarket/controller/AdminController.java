package com.supermarket.controller;

import com.supermarket.model.Product;
import com.supermarket.model.Category;
import com.supermarket.repository.CategoryRepository;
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

@Controller
public class AdminController {

    @Autowired
    private ProductRepository productRepository;

    @Autowired
    private OrderRepository orderRepository;

    @Autowired
    private UserRepository userRepository;

    @Autowired
    private CategoryRepository categoryRepository;

    @GetMapping("/admin")
    public String adminDashboard(@RequestParam(defaultValue = "products") String tab, 
                                 HttpSession session, Model model) {
        
        if (!"ADMIN".equals(session.getAttribute("role"))) {
            return "redirect:/login";
        }

        model.addAttribute("tab", tab);
        model.addAttribute("totalProducts", productRepository.count());
        model.addAttribute("totalOrders", orderRepository.count());
        model.addAttribute("totalUsers", userRepository.count());
        // Simple sum could be done with a custom query, for now just skip or calculate
        
        if ("products".equals(tab)) {
            model.addAttribute("products", productRepository.findAll());
            model.addAttribute("categories", categoryRepository.findAll());
        } else if ("orders".equals(tab)) {
            model.addAttribute("orders", orderRepository.findAll());
        } else if ("categories".equals(tab)) {
            model.addAttribute("categories", categoryRepository.findAll());
        }

        return "admin";
    }

    @PostMapping("/admin/product/add")
    public String addProduct(@RequestParam String name, @RequestParam String description,
                             @RequestParam Double price, @RequestParam Double stock,
                             @RequestParam String stockUnit, @RequestParam String priceUnit,
                             @RequestParam String imageUrl, @RequestParam Integer categoryId,
                             HttpSession session) {
        
        if (!"ADMIN".equals(session.getAttribute("role"))) return "redirect:/login";

        Product p = new Product();
        p.setName(name);
        p.setDescription(description);
        p.setPrice(java.math.BigDecimal.valueOf(price));
        p.setStockQuantity(stock);
        p.setStockUnit(stockUnit);
        p.setPriceUnit(priceUnit);
        p.setImageUrl(imageUrl);
        
        Category c = categoryRepository.findById(categoryId).orElse(null);
        p.setCategory(c);
        
        productRepository.save(p);
        
        return "redirect:/admin?tab=products&success=Product added";
    }

    @PostMapping("/admin/product/edit")
    public String editProduct(@RequestParam Integer productId, @RequestParam String name, @RequestParam String description,
                              @RequestParam Double price, @RequestParam Double stock,
                              @RequestParam String stockUnit, @RequestParam String priceUnit,
                              @RequestParam String imageUrl, @RequestParam Integer categoryId,
                              HttpSession session) {
        
        if (!"ADMIN".equals(session.getAttribute("role"))) return "redirect:/login";

        productRepository.findById(productId).ifPresent(p -> {
            p.setName(name);
            p.setDescription(description);
            p.setPrice(java.math.BigDecimal.valueOf(price));
            p.setStockQuantity(stock);
            p.setStockUnit(stockUnit);
            p.setPriceUnit(priceUnit);
            p.setImageUrl(imageUrl);
            
            Category c = categoryRepository.findById(categoryId).orElse(null);
            p.setCategory(c);
            
            productRepository.save(p);
        });
        
        return "redirect:/admin?tab=products&success=Product updated";
    }

    @PostMapping("/admin/product/delete")
    public String deleteProduct(@RequestParam Integer productId, HttpSession session) {
        if (!"ADMIN".equals(session.getAttribute("role"))) return "redirect:/login";
        
        try {
            productRepository.deleteById(productId);
            return "redirect:/admin?tab=products&success=Product deleted";
        } catch (Exception e) {
            return "redirect:/admin?tab=products&error=Cannot delete product because it is linked to past orders.";
        }
    }

    @PostMapping("/admin/order/update")
    public String updateOrderStatus(@RequestParam Integer orderId, @RequestParam String status, HttpSession session) {
        if (!"ADMIN".equals(session.getAttribute("role"))) return "redirect:/login";
        
        orderRepository.findById(orderId).ifPresent(order -> {
            order.setStatus(status);
            // Auto-mark COD orders as PAID when delivered
            if ("DELIVERED".equals(status) && "UNPAID".equals(order.getPaymentStatus())) {
                order.setPaymentStatus("PAID");
            }
            orderRepository.save(order);
        });
        
        return "redirect:/admin?tab=orders&success=Order updated";
    }

    @PostMapping("/admin/category/add")
    public String addCategory(@RequestParam String name, @RequestParam String description, HttpSession session) {
        if (!"ADMIN".equals(session.getAttribute("role"))) return "redirect:/login";

        Category c = new Category();
        c.setName(name);
        c.setDescription(description);
        categoryRepository.save(c);

        return "redirect:/admin?tab=categories&success=Category added";
    }

    @PostMapping("/admin/category/delete")
    public String deleteCategory(@RequestParam Integer categoryId, HttpSession session) {
        if (!"ADMIN".equals(session.getAttribute("role"))) return "redirect:/login";

        try {
            // First unlink products from this category
            java.util.List<Product> products = productRepository.findByCategoryId(categoryId);
            if (products != null) {
                for (Product p : products) {
                    p.setCategory(null);
                    productRepository.save(p);
                }
            }
            categoryRepository.deleteById(categoryId);
            return "redirect:/admin?tab=categories&success=Category deleted";
        } catch (Exception e) {
            return "redirect:/admin?tab=categories&error=Cannot delete category due to dependencies.";
        }
    }
}

