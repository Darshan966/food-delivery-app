package com.fooddelivery.controller;

import com.fooddelivery.dao.RestaurantDao;
import com.fooddelivery.dao.impl.RestaurantDaoImpl;
import com.fooddelivery.model.Restaurant;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet("/restaurants")
public class RestaurantListServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        RestaurantDao restaurantDao = new RestaurantDaoImpl();
        List<Restaurant> restaurants = restaurantDao.getAllRestaurants();

        // Attach the list to the request so the JSP can read it
        request.setAttribute("restaurants", restaurants);
        request.getRequestDispatcher("restaurants.jsp").forward(request, response);
    }
}