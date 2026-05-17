package com.stylesphere.controllers;

import java.io.IOException;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.*;

/**
 * AuthFilter - intercepts all requests and enforces authentication
 * Users without a session are redirected to the login page automatically
 */
@WebFilter(urlPatterns = {"/checkout","/profile","/orders"})
public class AuthFilter implements Filter {

    /**
     * doFilter - checks session before allowing access to protected pages
     */
    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest  httpReq  = (HttpServletRequest)  request;
        HttpServletResponse httpRes  = (HttpServletResponse) response;

        HttpSession session = httpReq.getSession(false);

        boolean loggedIn = (session != null && session.getAttribute("user") != null);

        if (loggedIn) {
            // User is authenticated - allow through
            chain.doFilter(request, response);
        } else {
            // Not logged in - redirect to login
            httpRes.sendRedirect(httpReq.getContextPath() + "/login");
        }
    }

    @Override public void init(FilterConfig config) {}
    @Override public void destroy() {}
}