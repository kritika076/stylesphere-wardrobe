package com.stylesphere.controllers;

import java.io.IOException;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/update-item")
public class UpdateItemServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        HttpSession session = request.getSession();

        java.util.Map<String, Integer> cart =
            (java.util.Map<String, Integer>) session.getAttribute("cart");

        String item = request.getParameter("item");
        String action = request.getParameter("action");

        if(cart != null && cart.containsKey(item)) {

            if(action.equals("increase")) {
                cart.put(item, cart.get(item) + 1);
            }
            else if(action.equals("decrease")) {
                int qty = cart.get(item) - 1;
                if(qty <= 0) cart.remove(item);
                else cart.put(item, qty);
            }
            else if(action.equals("remove")) {
                cart.remove(item);
            }
        }

        response.sendRedirect("addItem");
    }
}
