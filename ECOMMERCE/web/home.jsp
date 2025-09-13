<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String userName = (String) session.getAttribute("user_name");
    Integer userId = (Integer) session.getAttribute("user_id");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Sondharya - Shop Home</title>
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
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 40px 20px;
        }
        .container {
            max-width: 900px;
            width: 100%;
            background: white;
            border-radius: 12px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.1);
            padding: 40px 30px;
            text-align: center;
        }
        h1 {
            font-size: 3rem;
            color: #6a11cb;
            margin-bottom: 20px;
            letter-spacing: 2px;
        }
        p {
            font-size: 1.3rem;
            margin-bottom: 20px;
            color: #555;
            font-weight: 600;
        }
        nav {
            display: flex;
            justify-content: center;
            gap: 25px;
            flex-wrap: wrap;
            margin-bottom: 30px;
        }
        nav a {
            text-decoration: none;
            color: #6a11cb;
            border: 2px solid #6a11cb;
            padding: 15px 30px;
            border-radius: 30px;
            font-weight: 700;
            font-size: 1.1rem;
            transition: background 0.3s ease, color 0.3s ease, box-shadow 0.3s ease;
            min-width: 140px;
            text-align: center;
        }
        nav a:hover {
            background: #6a11cb;
            color: white;
            box-shadow: 0 8px 20px rgba(106, 17, 203, 0.5);
        }
        .top-bar {
            display: flex;
            justify-content: flex-end;
            gap: 15px;
            margin-bottom: 20px;
        }
        .top-bar a {
            text-decoration: none;
            padding: 10px 20px;
            border-radius: 20px;
            background: #6a11cb;
            color: white;
            font-weight: bold;
            transition: 0.3s;
        }
        .top-bar a:hover {
            background: #4a0d99;
        }
    </style>
</head>
<body>
    <div class="container" role="main" aria-label="Product Categories">
        <%
            if(userId != null){
        %>
            <div class="top-bar">
                <span style="margin-right:auto; font-weight:bold; color:#6a11cb;">
                    👋 Welcome, <%= userName %>
                </span>
                <a href="viewCart.jsp">🛒 View Cart</a>
                <a href="logout.jsp">🚪 Logout</a>
            </div>
        <%
            }
        %>
        
        <h1>Let's Shop!</h1>
        <p>Product Categories</p>
        <nav>
            <a href="clothing.jsp" class="btn btn-outline">Clothing</a>
            <a href="groceries.jsp" class="btn btn-outline">Groceries</a>
            <a href="furniture.jsp" class="btn btn-outline">Furniture</a>
            <a href="books.jsp" class="btn btn-outline">Books</a>
        </nav>
    </div>
</body>
</html>
