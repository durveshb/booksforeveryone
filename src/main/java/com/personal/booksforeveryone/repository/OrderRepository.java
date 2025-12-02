package com.personal.booksforeveryone.repository;

import com.personal.booksforeveryone.model.Order;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface OrderRepository extends JpaRepository<Order, Long> {
    // We get methods like .save(), .findAll(), .findById() for free!
}
