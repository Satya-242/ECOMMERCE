<%@page import="java.sql.*" %>
<%@page import="java.io.*" %>
<%@page import="db.*" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Sondharya - Furniture</title>
    <style>
        /* Global Styles */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        body {
            background: #f8f9fa;
            color: #333;
            min-height: 100vh;
            padding: 40px 20px;
            display: flex;
            justify-content: center;
            align-items: flex-start;
        }
        .container {
            max-width: 1000px;
            width: 100%;
            background: white;
            border-radius: 12px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.1);
            padding: 30px 40px;
        }
        h1 {
            color: #6a11cb;
            font-size: 2.8rem;
            margin-bottom: 30px;
            text-align: center;
            letter-spacing: 1.5px;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            font-size: 1rem;
        }
        thead {
            background: #6a11cb;
            color: white;
        }
        th, td {
            padding: 14px 18px;
            border: 1px solid #ddd;
            text-align: left;
        }
        tbody tr:nth-child(even) {
            background: #f1f1f1;
        }
        tbody tr:hover {
            background: #d6c9f8;
            cursor: pointer;
            transition: background 0.3s ease;
        }
        @media (max-width: 768px) {
            body {
                padding: 20px 10px;
                align-items: center;
            }
            .container {
                padding: 20px 15px;
            }
            table, thead, tbody, th, td, tr {
                display: block;
            }
            thead tr {
                display: none;
            }
            tbody tr {
                margin-bottom: 20px;
                border: 1px solid #ccc;
                border-radius: 8px;
                padding: 15px;
                background: white;
            }
            tbody td {
                border: none;
                padding: 10px 0;
                position: relative;
                padding-left: 50%;
                text-align: right;
            }
            tbody td::before {
                content: attr(data-label);
                position: absolute;
                left: 15px;
                width: 45%;
                padding-left: 10px;
                font-weight: 700;
                text-align: left;
                color: #6a11cb;
            }
        }
    </style>
</head>
<body>
    <div class="container" role="main" aria-label="Books Product List">
        <h1>Furniture</h1>
        <table>
            <thead>
                <tr>
                    <th>Id</th>
                    <th>Category ID</th>
                    <th>Name</th>
                    <th>Description</th>
                    <th>Price</th>
                    <th>Stock</th>
                </tr>
            </thead>
            <tbody>
                <%
                    Connection con = null;
                    PreparedStatement ps = null;
                    ResultSet rs = null;
                    try {
                        con = dbconnection.getConnection();
                        String query = "SELECT * FROM products WHERE category_id=5";
                        ps = con.prepareStatement(query);
                        rs = ps.executeQuery();

                        while(rs.next()){
                %>
                    <tr>
    <td data-label="Id"><%= rs.getInt("id") %></td>
    <td data-label="Category ID"><%= rs.getString("category_id") %></td>
    <td data-label="Name"><%= rs.getString("name") %></td>
    <td data-label="Description"><%= rs.getString("description") %></td>
    <td data-label="Price">$<%= rs.getString("price") %></td>
    <td data-label="Stock"><%= rs.getString("stock") %></td>
    <td>
        <form action="addToCart.jsp" method="post">
    <input type="hidden" name="product_id" value="<%= rs.getInt("id") %>"/>
    <input type="hidden" name="redirect" value="furniture.jsp"/>  
    <input type="number" name="quantity" value="1" min="1"/>
    <button type="submit">Add to Cart</button>
</form>

    </td>
</tr>

                <%
                        }
                    } catch(Exception e) {
                %>
                    <tr>
                        <td colspan="6" style="color: red; text-align: center;">
                            Error loading products: <%= e.getMessage() %>
                        </td>
                    </tr>
                <%
                    } finally {
                        try { if(rs != null) rs.close(); } catch(Exception e) {}
                        try { if(ps != null) ps.close(); } catch(Exception e) {}
                        try { if(con != null) con.close(); } catch(Exception e) {}
                    }
                %>
            </tbody>
        </table>
    </div>
</body>
</html>