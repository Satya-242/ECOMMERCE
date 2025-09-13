<%-- 
    Document   : admin_dashboard
    Created on : Sep 10, 2025, 10:43:26 AM
    Author     : itssa
--%>

<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f0f4f8;
            margin: 0;
            padding: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            color: #2c3e50;
        }
        .container {
            text-align: center;
            background: white;
            padding: 40px 60px;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
            max-width: 800px;
            width: 90%;
        }
        h1 {
            margin-bottom: 40px;
            font-weight: 700;
            font-size: 2.5rem;
            color: #34495e;
        }
        nav {
            display: flex;
            flex-direction: column;
            gap: 20px;
        }
        nav a {
            text-decoration: none;
            padding: 15px 25px;
            border: 2px solid #2980b9;
            border-radius: 8px;
            color: #2980b9;
            font-weight: 600;
            font-size: 1.1rem;
            transition: all 0.3s ease;
            display: inline-block;
        }
        nav a:hover,
        nav a:focus {
            background-color: #2980b9;
            color: white;
            box-shadow: 0 4px 12px rgba(41, 128, 185, 0.4);
            outline: none;
        }
        .logout {
            margin-top: 30px;
        }
        .logout a {
            background-color:red;
            border: 2px skyblue;
            color: white;
        }
        .logout a:hover {
            background-color:black;
            border-color: #c0392b;
        }
        @media (min-width: 600px) {
            nav {
                flex-direction: row;
                justify-content: center;
            }
            nav a {
                margin: 0 10px;
                width: auto;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Welcome to Admin Dashboard</h1>
        <nav>
            <a href="viewusers.jsp">View Users</a>
            <a href="addproduct.jsp">Add Products</a>
            <a href="viewproducts.jsp">View Products</a>
            <a href="vieworders.jsp">View Orders</a>
        </nav>

        
        <div class="logout">
            <a href="logout.jsp">Logout</a>
        </div>
    </div>
</body>
</html>
