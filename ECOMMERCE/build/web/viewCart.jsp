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
    ResultSet rs = null;
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <title>Your Shopping Cart</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f4f7f8;
            margin: 40px;
            color: #2c3e50;
        }
        h2 {
            margin-bottom: 25px;
            font-weight: 700;
            font-size: 2em;
            color: #34495e;
        }
        table {
            border-collapse: collapse;
            width: 90%;
            max-width: 900px;
            background-color: #fff;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            border-radius: 8px;
            overflow: hidden;
        }
        th, td {
            padding: 14px 20px;
            text-align: left;
            border-bottom: 1px solid #e1e8ed;
            vertical-align: middle;
        }
        th {
            background-color: #2980b9;
            color: white;
            text-transform: uppercase;
            letter-spacing: 0.05em;
            font-weight: 600;
        }
        tr:hover {
            background-color: #f0f8ff;
        }
        .actions form {
            display: inline-block;
            margin: 0 3px;
        }
        .actions button {
            background-color: #3498db;
            border: none;
            color: white;
            padding: 6px 10px;
            font-size: 1.1em;
            border-radius: 4px;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }
        .actions button:hover {
            background-color: #1d6fa5;
        }
        .actions button.remove {
            background-color: #e74c3c;
        }
        .actions button.remove:hover {
            background-color: #b63123;
        }
        .total-row td {
            font-weight: 700;
            font-size: 1.1em;
            border-top: 2px solid #2980b9;
            background-color: #ecf0f1;
        }
        .empty-cart {
            font-style: italic;
            color: #7f8c8d;
            padding: 20px;
            text-align: center;
        }
    </style>
</head>
<body>
<%
    try {
        con = dbconnection.getConnection();
        String query = "SELECT ci.id AS cart_item_id, p.name, p.price, ci.quantity, (p.price * ci.quantity) AS total " +
                       "FROM cart_items ci " +
                       "JOIN carts c ON ci.cart_id = c.id " +
                       "JOIN products p ON ci.product_id = p.id " +
                       "WHERE c.user_id = ?";
        ps = con.prepareStatement(query);
        ps.setInt(1, userId);
        rs = ps.executeQuery();

        double grandTotal = 0.0;
%>
<center><h2>Your Cart</h2>
    <table>
        <thead>
            <tr>
                <th>Product</th>
                <th>Price</th>
                <th>Quantity</th>
                <th>Total</th>
                <th>Actions</th>
            </tr>
        </thead>
        <tbody>
        <%
            boolean hasItems = false;
            while (rs.next()) {
                hasItems = true;
                int cartItemId = rs.getInt("cart_item_id");
                String name = rs.getString("name");
                double price = rs.getDouble("price");
                int quantity = rs.getInt("quantity");
                double rowTotal = rs.getDouble("total");
                grandTotal += rowTotal;
        %>
            <tr>
                <td><%= name %></td>
                <td>$<%= String.format("%.2f", price) %></td>
                <td><%= quantity %></td>
                <td>$<%= String.format("%.2f", rowTotal) %></td>
                <td class="actions">
                    
                    <form action="updateCart.jsp" method="post" title="Increase Quantity">
                        <input type="hidden" name="cart_item_id" value="<%= cartItemId %>" />
                        <input type="hidden" name="action" value="increase" />
                        <button type="submit" aria-label="Increase Quantity">➕</button>
                    </form>

                    
                    <form action="updateCart.jsp" method="post" title="Decrease Quantity">
                        <input type="hidden" name="cart_item_id" value="<%= cartItemId %>" />
                        <input type="hidden" name="action" value="decrease" />
                        <button type="submit" aria-label="Decrease Quantity">➖</button>
                    </form>

                    
                    <form action="updateCart.jsp" method="post" title="Remove Item">
                        <input type="hidden" name="cart_item_id" value="<%= cartItemId %>" />
                        <input type="hidden" name="action" value="remove" />
                        <button type="submit" class="remove" aria-label="Remove Item">❌</button>
                    </form>
                </td>
            </tr>
        <%
            }
            if (!hasItems) {
        %>
            <tr>
                <td colspan="5" class="empty-cart">Your cart is empty.</td>
            </tr>
        <%
            } else {
        %>
            <tr class="total-row">
    <td colspan="3" style="text-align: right;">Grand Total:</td>
    <td>$<%= String.format("%.2f", grandTotal) %></td>
    <td class="actions">
        <form action="placeOrder.jsp" method="post">
            <input type="hidden" name="user_id" value="<%= userId %>" />
            <button type="submit" aria-label="Place Order">🛒 Place Order</button>
        </form>
    </td>
</tr>

        <%
            }
        %>
        </tbody>
    </table>
<%
    } catch (Exception e) {
%>
    <p style="color: red; font-weight: bold;">Error: <%= e.getMessage() %></p>
<%
    } finally {
        try { if (rs != null) rs.close(); } catch (Exception e) {}
        try { if (ps != null) ps.close(); } catch (Exception e) {}
        try { if (con != null) con.close(); } catch (Exception e) {}
    }
%>
</center>
</body>
</html>