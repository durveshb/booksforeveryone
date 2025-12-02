package com.personal.booksforeveryone.model;

import jakarta.persistence.*;
import lombok.Data;
import java.time.LocalDateTime;

@Entity
@Table(name = "orders") // Renaming table because "order" is a reserved SQL keyword
@Data // Lombok annotation to auto-generate Getters, Setters, and toString
public class Order {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private String item;
    private int quantity;
    private double price;

    private LocalDateTime orderDate;

    @PrePersist // Runs before saving to DB
    protected void onCreate() {
        this.orderDate = LocalDateTime.now();
    }
}
