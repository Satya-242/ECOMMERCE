<%@ page import="java.sql.*" %>
<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Add Product</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f7f8;
            margin: 0;
            padding: 0;
        }
        .container {
            width: 400px;
            margin: 50px auto;
            background: #fff;
            padding: 30px 40px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.2);
            border-radius: 8px;
        }
        h2 {
            text-align: center;
            margin-bottom: 25px;
            color: #333;
        }
        label {
            display: block;
            margin-bottom: 6px;
            font-weight: bold;
            color: #555;
        }
        input[type="text"],
        input[type="number"] {
            width: 100%;
            padding: 8px 10px;
            margin-bottom: 15px;
            border: 1px solid #ccc;
            border-radius: 4px;
            box-sizing: border-box;
            font-size: 14px;
        }
        input[type="submit"] {
            width: 100%;
            background-color: #28a745;
            border: none;
            padding: 12px;
            color: white;
            font-size: 16px;
            border-radius: 4px;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }
        input[type="submit"]:hover {
            background-color: #218838;
        }
        .message {
            text-align: center;
            margin-top: 20px;
            font-weight: bold;
            color: #007bff;
        }
        .error {
            color: #dc3545;
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>Add New Product</h2>
        <form action="addproduct.jsp" method="post">
            <label for="category_id">Category ID</label>
            <input type="text" id="category_id" name="category_id" required>

            <label for="name">Name</label>
            <input type="text" id="name" name="name" required>

            <label for="description">Description</label>
            <input type="text" id="description" name="description" required>

            <label for="price">Price</label>
            <input type="number" id="price" name="price" step="0.01" min="0" required>

            <label for="stock">Stock</label>
            <input type="number" id="stock" name="stock" min="0" required>

            <input type="submit" value="Add Item">
        </form>

        <%
            String category_id = request.getParameter("category_id");
            String name = request.getParameter("name");
            String description = request.getParameter("description");
            String price = request.getParameter("price");
            String stock = request.getParameter("stock");

            if (name != null && !name.trim().isEmpty()) {
                String url = "jdbc:mysql://localhost:3308/ECOMMERCE";
                String user = "root";
                String password = "satya@019";
                int x = -1;

                Connection con = null;
                PreparedStatement ps = null;

                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    con = DriverManager.getConnection(url, user, password);

                    String sql = "INSERT INTO products(category_id, name, description, price, stock) VALUES (?, ?, ?, ?, ?)";
                    ps = con.prepareStatement(sql);

                    ps.setString(1, category_id);
                    ps.setString(2, name);
                    ps.setString(3, description);
                    ps.setBigDecimal(4, new java.math.BigDecimal(price));
                    ps.setInt(5, Integer.parseInt(stock));

                    x = ps.executeUpdate();

                    if (x > 0) {
        %>
                        <p class="message">Product added successfully!</p>
        <%
                    } else {
        %>
                        <p class="message error">Failed to add product.</p>
        <%
                    }
                } catch (Exception e) {
        %>
                    <p class="message error">Error: <%= e.getMessage() %></p>
        <%
                } finally {
                    try {
                        if (ps != null) ps.close();
                        if (con != null) con.close();
                    } catch (SQLException e) {
                        // Ignore closing errors
                    }
                }
            }
        %>
    </div>
</body>
</html>