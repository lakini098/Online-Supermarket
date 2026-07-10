package com.supermarket;

import com.supermarket.model.Category;
import com.supermarket.model.Product;
import com.supermarket.model.User;
import com.supermarket.repository.CategoryRepository;
import com.supermarket.repository.ProductRepository;
import com.supermarket.repository.UserRepository;
import org.springframework.boot.CommandLineRunner;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.builder.SpringApplicationBuilder;
import org.springframework.boot.web.servlet.support.SpringBootServletInitializer;
import org.springframework.context.annotation.Bean;

import java.math.BigDecimal;
import java.security.MessageDigest;

@SpringBootApplication
public class SupermarketApplication extends SpringBootServletInitializer {

    public static void main(String[] args) {
        SpringApplication.run(SupermarketApplication.class, args);
    }

    @Override
    protected SpringApplicationBuilder configure(SpringApplicationBuilder application) {
        return application.sources(SupermarketApplication.class);
    }

    @Bean
    public CommandLineRunner initData(UserRepository userRepository, 
                                      CategoryRepository categoryRepository, 
                                      ProductRepository productRepository) {
        return args -> {
            // Create Admin User if not exists, or update role if needed
            User admin = userRepository.findByUsername("admin").orElseGet(() -> {
                User newAdmin = new User();
                newAdmin.setUsername("admin");
                newAdmin.setPassword(hashPassword("admin123"));
                newAdmin.setEmail("admin@supermarket.com");
                return newAdmin;
            });
            
            if (!"ADMIN".equals(admin.getRole())) {
                admin.setRole("ADMIN");
                userRepository.save(admin);
            }

            // Create sample categories and products if empty
            if (categoryRepository.count() == 0) {
                Category produce = new Category();
                produce.setName("Produce");
                produce.setDescription("Fresh fruits and vegetables");
                categoryRepository.save(produce);

                Category dairy = new Category();
                dairy.setName("Dairy & Eggs");
                dairy.setDescription("Milk, cheese, and eggs");
                categoryRepository.save(dairy);

                Product p1 = new Product();
                p1.setName("Fresh Apples");
                p1.setDescription("Crisp and sweet red apples sourced from local farms.");
                p1.setPrice(new BigDecimal("2.99"));
                p1.setStockQuantity(100.0);
                p1.setStockUnit("kg");
                p1.setPriceUnit("100g");
                p1.setCategory(produce);
                p1.setImageUrl("https://images.unsplash.com/photo-1560806887-1e4cd0b6fac6?auto=format&fit=crop&w=500&q=80");
                productRepository.save(p1);

                Product p2 = new Product();
                p2.setName("Whole Milk");
                p2.setDescription("Full-cream pasteurized whole milk from grass-fed cows.");
                p2.setPrice(new BigDecimal("1.99"));
                p2.setStockQuantity(60.0);
                p2.setStockUnit("units");
                p2.setPriceUnit("1 unit");
                p2.setCategory(dairy);
                p2.setImageUrl("https://images.unsplash.com/photo-1550583724-b2692b85b150?auto=format&fit=crop&w=500&q=80");
                productRepository.save(p2);
            }
        };
    }

    private String hashPassword(String password) {
        try {
            MessageDigest md = MessageDigest.getInstance("SHA-256");
            byte[] hashBytes = md.digest(password.getBytes("UTF-8"));
            StringBuilder sb = new StringBuilder();
            for (byte b : hashBytes) sb.append(String.format("%02x", b));
            return sb.toString();
        } catch (Exception e) {
            throw new RuntimeException("Error hashing password", e);
        }
    }
}
