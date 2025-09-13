<%@page import="java.sql.*"%>
<%@page import="db.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    Integer userId = (Integer) session.getAttribute("user_id");
    if (userId == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    Connection con = null;
    PreparedStatement ps = null;

    try {
        con = dbconnection.getConnection();
        con.setAutoCommit(false);  // transaction start

        
        double totalAmount = 0.0;
        PreparedStatement psTotal = con.prepareStatement(
            "SELECT SUM(p.price * ci.quantity) AS total " +
            "FROM cart_items ci " +
            "JOIN carts c ON ci.cart_id = c.id " +
            "JOIN products p ON ci.product_id = p.id " +
            "WHERE c.user_id = ?"
        );
        psTotal.setInt(1, userId);
        ResultSet rsTotal = psTotal.executeQuery();
        if (rsTotal.next()) {
            totalAmount = rsTotal.getDouble("total");
        }
        rsTotal.close();
        psTotal.close();

        
        String insertOrder = "INSERT INTO orders (user_id, total_amount, status) VALUES (?, ?, 'Pending')";
        ps = con.prepareStatement(insertOrder, Statement.RETURN_GENERATED_KEYS);
        ps.setInt(1, userId);
        ps.setDouble(2, totalAmount);  
        ps.executeUpdate();

        ResultSet rsKeys = ps.getGeneratedKeys();
        int orderId = 0;
        if (rsKeys.next()) {
            orderId = rsKeys.getInt(1);
        }
        rsKeys.close();
        ps.close();

        
        String copyItems = "INSERT INTO order_items (order_id, product_id, quantity, price) " +
                           "SELECT ?, ci.product_id, ci.quantity, p.price " +
                           "FROM cart_items ci " +
                           "JOIN carts c ON ci.cart_id = c.id " +
                           "JOIN products p ON ci.product_id = p.id " +
                           "WHERE c.user_id = ?";
        ps = con.prepareStatement(copyItems);
        ps.setInt(1, orderId);
        ps.setInt(2, userId);
        ps.executeUpdate();
        ps.close();

        
        String clearCart = "DELETE ci FROM cart_items ci JOIN carts c ON ci.cart_id = c.id WHERE c.user_id = ?";
        ps = con.prepareStatement(clearCart);
        ps.setInt(1, userId);
        ps.executeUpdate();

        con.commit();  
%>
        <h2 style="color:green; text-align:center;">✅ Order placed successfully!</h2>
        <p style="text-align:center;">Your Order ID is: <%= orderId %></p>
        <center><a href="products.jsp">Continue Shopping</a></center>
<%
    } catch (Exception e) {
        if (con != null) try { con.rollback(); } catch (Exception ex) {}
%>
        <p style="color:red; font-weight:bold; text-align:center;">❌ Error: <%= e.getMessage() %></p>
<%
    } finally {
        try { if (ps != null) ps.close(); } catch (Exception e) {}
        try { if (con != null) con.close(); } catch (Exception e) {}
    }
%>
