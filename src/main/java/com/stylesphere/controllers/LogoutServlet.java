package com.stylesphere.controllers;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/logout")
public class LogoutServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session != null) {
            // only remove login info
            session.removeAttribute("user");
            session.removeAttribute("userName");
            session.removeAttribute("userId");
            session.removeAttribute("admin");
        }

        // DO NOT destroy session
        // DO NOT delete JSESSIONID cookie

        response.sendRedirect(request.getContextPath() + "/dashboard");
    }
}