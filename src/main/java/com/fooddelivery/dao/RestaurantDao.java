package com.fooddelivery.dao;

import com.fooddelivery.model.Restaurant;
import java.util.List;

public interface RestaurantDao {
    List<Restaurant> getAllRestaurants();
    Restaurant getRestaurantById(int restaurantId);
}