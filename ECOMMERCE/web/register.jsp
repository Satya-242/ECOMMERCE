<%-- 
    Document   : register
    Created on : Sep 10, 2025
    Author     : itssa
--%>
<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Sondharya - User Registration</title>
    <style>
        /* Global Styles */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        body {
            background: linear-gradient(135deg, #6a11cb 0%, #2575fc 100%);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            color: #333;
            padding: 20px;
        }
        .register-container {
            background: #fff;
            border-radius: 12px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.15);
            max-width: 450px;
            width: 100%;
            padding: 40px 30px;
            text-align: center;
        }
        .register-container h1 {
            color: #6a11cb;
            font-size: 2.5rem;
            margin-bottom: 30px;
            letter-spacing: 1.5px;
        }
        form {
            display: flex;
            flex-direction: column;
            gap: 20px;
            text-align: left;
        }
        label {
            font-weight: 600;
            margin-bottom: 6px;
            color: #333;
            display: block;
        }
        input[type="text"],
        input[type="email"],
        input[type="password"],
        input[type="tel"] {
            padding: 12px 15px;
            border: 2px solid #6a11cb;
            border-radius: 8px;
            font-size: 1rem;
            transition: border-color 0.3s ease;
            width: 100%;
        }
        input[type="text"]:focus,
        input[type="email"]:focus,
        input[type="password"]:focus,
        input[type="tel"]:focus {
            outline: none;
            border-color: #2575fc;
            box-shadow: 0 0 8px #2575fc;
        }
        .form-buttons {
            display: flex;
            justify-content: space-between;
            gap: 15px;
            margin-top: 10px;
        }
        input[type="submit"],
        input[type="reset"] {
            flex: 1;
            background: #6a11cb;
            color: white;
            font-weight: 700;
            padding: 14px;
            border: none;
            border-radius: 30px;
            font-size: 1.1rem;
            cursor: pointer;
            transition: background 0.3s ease, transform 0.2s ease;
        }
        input[type="reset"] {
            background: #dc3545;
        }
        input[type="submit"]:hover {
            background: #2575fc;
            transform: translateY(-3px);
            box-shadow: 0 5px 15px rgba(37, 117, 252, 0.4);
        }
        input[type="reset"]:hover {
            background: #a71d2a;
            transform: translateY(-3px);
            box-shadow: 0 5px 15px rgba(167, 29, 42, 0.4);
        }
        .message {
            margin-top: 25px;
            font-size: 1.2rem;
            font-weight: 600;
            text-align: center;
        }
        .message.error {
            color: #dc3545;
        }
        .message.success {
            color: #28a745;
        }
        a.link-button {
            display: inline-block;
            margin-top: 20px;
            color: #6a11cb;
            font-weight: 600;
            text-decoration: none;
            border: 2px solid #6a11cb;
            padding: 10px 25px;
            border-radius: 30px;
            transition: background 0.3s ease, color 0.3s ease;
        }
        a.link-button:hover {
            background: #6a11cb;
            color: white;
        }
    </style>
</head>
<body>
    <div class="register-container">
        <h1>User Registration</h1>
        <form method="post" action="register.jsp" autocomplete="off" novalidate>
            <label for="name">Name</label>
            <input type="text" id="name" name="name" placeholder="Bob" required autofocus />
            
            <label for="email">Email</label>
            <input type="email" id="email" name="email" placeholder="bob@hotmail.com" required />
            
            <label for="password_hash">Password</label>
            <input type="password" id="password_hash" name="password_hash" placeholder="********" required />
            
            <label for="phone">Mobile</label>
            <input type="tel" id="phone" name="phone" placeholder="1234567890" required pattern="[0-9]{10}" title="Enter 10 digit mobile number" />
            
            <div class="form-buttons">
                <input type="submit" value="Register" />
                <input type="reset" value="Reset" />
            </div>
        </form>

        <%
            String name = request.getParameter("name");
            String email = request.getParameter("email");
            String pass = request.getParameter("password_hash");
            String mobile = request.getParameter("phone");

            if(name != null && email != null && pass != null && mobile != null){
                String url = "jdbc:mysql://localhost:3308/ECOMMERCE";
                String dbUser  = "root";
                String dbPassword = "satya@019";

                Connection con = null;
                PreparedStatement ps = null;
                try{
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    con = DriverManager.getConnection(url, dbUser , dbPassword);

                    // inserting into users table
                    String sql = "INSERT INTO users(name, email, password_hash, phone) VALUES(?, ?, ?, ?)";
                    ps = con.prepareStatement(sql);

                    ps.setString(1, name);
                    ps.setString(2, email);
                    ps.setString(3, pass);
                    ps.setString(4, mobile);

                    int x = ps.executeUpdate();
                    if(x > 0){
                        response.sendRedirect("login.jsp"); // redirect to login after success
                    } else {
        %>
                        <div class="message error">Registration failed. Please try again.</div>
        <%
                    }
                }
                catch(Exception e){
        %>
                    <div class="message error">Error: <%= e.getMessage() %></div>
        <%
                    e.printStackTrace();
                } finally {
                    try { if (ps != null) ps.close(); } catch (Exception e) {}
                    try { if (con != null) con.close(); } catch (Exception e) {}
                }
            }
        %>
    </div>
</body>
</html>