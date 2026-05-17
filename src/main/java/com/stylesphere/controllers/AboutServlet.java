package com.stylesphere.controllers;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

/**
 * AboutServlet - loads the about page
 */
@WebServlet("/about")
public class AboutServlet extends HttpServlet {

    /**
     * doGet - forwards to about.jsp
     */
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.getRequestDispatcher("WEB-INF/pages/about.jsp")
               .forward(request, response);
    }
}