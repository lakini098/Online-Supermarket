package com.supermarket.controller;

import com.supermarket.model.Product;
import com.supermarket.repository.CategoryRepository;
import com.supermarket.repository.ProductRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

import java.util.List;

@Controller
public class HomeController {

    @Autowired
    private ProductRepository productRepository;

    @Autowired
    private CategoryRepository categoryRepository;

    @GetMapping({"/", "/index"})
    public String home(@RequestParam(required = false) String search, 
                       @RequestParam(required = false) Integer category, 
                       Model model) {
        
        List<Product> products;
        
        if (search != null && !search.trim().isEmpty()) {
            products = productRepository.findByNameContainingIgnoreCaseOrDescriptionContainingIgnoreCase(search, search);
        } else if (category != null) {
            products = productRepository.findByCategoryId(category);
        } else {
            products = productRepository.findAll();
        }

        model.addAttribute("products", products);
        model.addAttribute("categories", categoryRepository.findAll());
        model.addAttribute("search", search);
        model.addAttribute("selectedCategory", category);
        
        return "index";
    }
    @GetMapping("/product")
    public String productDetails(@RequestParam Integer id, Model model) {
        Product p = productRepository.findById(id).orElse(null);
        if (p == null) {
            return "redirect:/";
        }
        model.addAttribute("product", p);
        return "product";
    }
}
