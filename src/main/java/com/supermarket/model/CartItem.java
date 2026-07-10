package com.supermarket.model;

public class CartItem {
    private Product product;
    private Double quantity;

    public CartItem(Product product, Double quantity) {
        this.product = product;
        this.quantity = quantity;
    }

    public Product getProduct() { return product; }
    public void setProduct(Product product) { this.product = product; }
    public Double getQuantity() { return quantity; }
    public void setQuantity(Double quantity) { this.quantity = quantity; }
    
    public double getTotalPrice() {
        return product.getPrice().doubleValue() * quantity;
    }
}
