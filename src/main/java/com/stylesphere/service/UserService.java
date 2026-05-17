package com.stylesphere.service;

import java.sql.*;

import com.stylesphere.DBconfig.DBConfig;
import com.stylesphere.model.User;

/**
 * UserService - business logic for user-related operations
 * Separates DB logic from the servlet (controller) layer
 */
public class UserService {

    /**
     * getUserByEmail - fetches a user from DB by email
     * Returns User object or null if not found
     */
    public User getUserByEmail(String email) {
        try (Connection conn = DBConfig.getConnection()) {

            String sql = "SELECT user_id, name, email FROM users WHERE email = ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, email);

            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                User user = new User();
                user.setUserId(rs.getInt("user_id"));
                user.setName(rs.getString("name"));
                user.setEmail(rs.getString("email"));
                return user;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    /**
     * emailExists - returns true if email is already registered
     */
    public boolean emailExists(String email) {
        try (Connection conn = DBConfig.getConnection()) {

            String sql = "SELECT user_id FROM users WHERE email = ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, email);

            ResultSet rs = ps.executeQuery();
            return rs.next();

        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    /**
     * updateUserName - updates the name for a given email
     */
    public boolean updateUserName(String email, String newName) {
        try (Connection conn = DBConfig.getConnection()) {

            PreparedStatement ps = conn.prepareStatement(
                "UPDATE users SET name = ? WHERE email = ?"
            );
            ps.setString(1, newName);
            ps.setString(2, email);
            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }
}