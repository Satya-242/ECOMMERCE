<%@ page import="java.sql.*" %>
<%@ page import="db.*" %>
<%@ page contentType="text/html" pageEncoding="UTF-8" %>

<%
    // Get product and quantity from request
    int productId = Integer.parseInt(request.getParameter("product_id"));
    int quantity = Integer.parseInt(request.getParameter("quantity"));

    // Get redirect page name from form
    String redirect = request.getParameter("redirect");
    if (redirect == null || redirect.trim().isEmpty()) {
        redirect = "home.jsp"; // fallback page if not provided
    }

    // Check if user is logged in
    Integer userId = (Integer) session.getAttribute("user_id");

    if (userId == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    Connection con = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    try {
        // Get DB connection
        con = dbconnection.getConnection();

        // Check if user already has a cart
        int cartId = -1;
        ps = con.prepareStatement("SELECT id FROM carts WHERE user_id = ?");
        ps.setInt(1, userId);
        rs = ps.executeQuery();

        if (rs.next()) {
            cartId = rs.getInt("id");
        }
        rs.close();
        ps.close();

        // If no cart exists, create one
        if (cartId == -1) {
            ps = con.prepareStatement("INSERT INTO carts (user_id) VALUES (?)", Statement.RETURN_GENERATED_KEYS);
            ps.setInt(1, userId);
            ps.executeUpdate();

            rs = ps.getGeneratedKeys();
            if (rs.next()) {
                cartId = rs.getInt(1);
            }
            rs.close();
            ps.close();
        }

        // Check if product already in cart
        ps = con.prepareStatement("SELECT id, quantity FROM cart_items WHERE cart_id = ? AND product_id = ?");
        ps.setInt(1, cartId);
        ps.setInt(2, productId);
        rs = ps.executeQuery();

        if (rs.next()) {
            // If product exists, update quantity
            int existingQty = rs.getInt("quantity");
            int itemId = rs.getInt("id");
            rs.close();
            ps.close();

            ps = con.prepareStatement("UPDATE cart_items SET quantity = ? WHERE id = ?");
            ps.setInt(1, existingQty + quantity);
            ps.setInt(2, itemId);
            ps.executeUpdate();
        } else {
            // Else insert new product
            rs.close();
            ps.close();

            ps = con.prepareStatement("INSERT INTO cart_items (cart_id, product_id, quantity) VALUES (?, ?, ?)");
            ps.setInt(1, cartId);
            ps.setInt(2, productId);
            ps.setInt(3, quantity);
            ps.executeUpdate();
        }

        // Show success and redirect back to page
        out.println("<script>alert('Product added to cart!'); window.location='" + redirect + "';</script>");

    } catch (Exception e) {
        out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
    } finally {
        try { if (rs != null) rs.close(); } catch (Exception e) {}
        try { if (ps != null) ps.close(); } catch (Exception e) {}
        try { if (con != null) con.close(); } catch (Exception e) {}
    }
%>
