package controllers;

import db.dbconnection;
import java.io.*;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/AddToCartServlet")
public class AddToCartServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        int userId = (int) request.getSession().getAttribute("userId"); 
        int productId = Integer.parseInt(request.getParameter("product_id"));
        int quantity = Integer.parseInt(request.getParameter("quantity"));

        try (Connection con = dbconnection.getConnection()) {
            
            // 1. Find or create cart
            PreparedStatement ps = con.prepareStatement("SELECT id FROM carts WHERE user_id=?");
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            int cartId;

            if (rs.next()) {
                cartId = rs.getInt("id");
            } else {
                ps = con.prepareStatement("INSERT INTO carts (user_id) VALUES (?)", Statement.RETURN_GENERATED_KEYS);
                ps.setInt(1, userId);
                ps.executeUpdate();
                rs = ps.getGeneratedKeys();
                rs.next();
                cartId = rs.getInt(1);
            }

            // 2. Insert or update item
            ps = con.prepareStatement("SELECT id, quantity FROM cart_items WHERE cart_id=? AND product_id=?");
            ps.setInt(1, cartId);
            ps.setInt(2, productId);
            rs = ps.executeQuery();

            if (rs.next()) {
                int newQty = rs.getInt("quantity") + quantity;
                ps = con.prepareStatement("UPDATE cart_items SET quantity=? WHERE id=?");
                ps.setInt(1, newQty);
                ps.setInt(2, rs.getInt("id"));
                ps.executeUpdate();
            } else {
                ps = con.prepareStatement("INSERT INTO cart_items (cart_id, product_id, quantity) VALUES (?, ?, ?)");
                ps.setInt(1, cartId);
                ps.setInt(2, productId);
                ps.setInt(3, quantity);
                ps.executeUpdate();
            }

            response.sendRedirect("ViewCartServlet");

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error adding to cart: " + e.getMessage());
        }
    }
}
