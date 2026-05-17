package com.stylesphere.util;

/**
 * ValidationUtil - reusable validation helper methods
 * Used across servlets to avoid duplicating validation logic
 */
public class ValidationUtil {

    /**
     * isValidName - returns true if name is not empty and contains no digits
     */
    public static boolean isValidName(String name) {
        if (name == null || name.trim().isEmpty()) return false;
        return !name.matches(".*\\d.*");
    }

    /**
     * isValidEmail - basic email format check
     */
    public static boolean isValidEmail(String email) {
        if (email == null || email.trim().isEmpty()) return false;
        return email.matches("^[\\w.-]+@[\\w.-]+\\.[a-zA-Z]{2,}$");
    }

    /**
     * isValidPassword - password must be at least 6 characters
     */
    public static boolean isValidPassword(String password) {
        return password != null && password.length() >= 6;
    }

    /**
     * isValidPrice - price must be a positive number
     */
    public static boolean isValidPrice(String price) {
        try {
            double val = Double.parseDouble(price);
            return val > 0;
        } catch (Exception e) {
            return false;
        }
    }

    /**
     * sanitize - trims input and returns empty string if null
     */
    public static String sanitize(String input) {
        if (input == null) return "";
        return input.trim();
    }
}