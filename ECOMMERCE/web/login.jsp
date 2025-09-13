<%@ page import="java.sql.*" %>
<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Sondharya - Login</title>
    <style>
        /* Basic reset */
        * {
            box-sizing: border-box;
        }
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f0f4f8;
            margin: 0;
            padding: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            color: #333;
        }
        .login-container {
            background: white;
            padding: 40px 50px;
            border-radius: 12px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.1);
            width: 100%;
            max-width: 400px;
            text-align: center;
        }
        h1 {
            margin-bottom: 30px;
            color: #2c3e50;
            font-weight: 700;
            font-size: 2rem;
        }
        form {
            display: flex;
            flex-direction: column;
            gap: 20px;
        }
        label {
            font-weight: 600;
            text-align: left;
            color: #555;
        }
        input[type="text"],
        input[type="password"] {
            padding: 12px 15px;
            font-size: 1rem;
            border: 1.5px solid #ccc;
            border-radius: 6px;
            transition: border-color 0.3s ease;
        }
        input[type="text"]:focus,
        input[type="password"]:focus {
            border-color: #2980b9;
            outline: none;
        }
        input[type="submit"] {
            background-color: #2980b9;
            color: white;
            font-weight: 700;
            font-size: 1.1rem;
            padding: 12px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }
        input[type="submit"]:hover {
            background-color: #1c5980;
        }
        .message {
            margin-top: 20px;
            font-weight: 600;
            padding: 12px;
            border-radius: 6px;
        }
        .message.error {
            background-color: #f8d7da;
            color: #842029;
            border: 1px solid #f5c2c7;
        }
    </style>
</head>
<body>
    <div class="login-container">
        <h1>Welcome to Sondharya</h1>
        <form action="login.jsp" method="post" autocomplete="off" novalidate>
            <label for="name">Name</label>
            <input type="text" id="name" name="name" placeholder="Bob" required autofocus />

            <label for="password_hash">Password</label>
            <input type="password" id="password_hash" name="password_hash" placeholder="********" required />

            <input type="submit" value="Login" />
        </form>

        <%
            String username = request.getParameter("name");
            String userpassword = request.getParameter("password_hash");

            if (username != null && !username.isEmpty() && userpassword != null && !userpassword.isEmpty()) {
                String dbuser = "root";
                String dbpassword = "satya@019";
                String url = "jdbc:mysql://localhost:3308/ECOMMERCE";

                Connection con = null;
                PreparedStatement ps = null;
                ResultSet rs = null;

                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    con = DriverManager.getConnection(url, dbuser, dbpassword);

                    // Check USERS table
                    String queryUser  = "SELECT * FROM users WHERE name=? AND password_hash=?";
                    ps = con.prepareStatement(queryUser );
                    ps.setString(1, username);
                    ps.setString(2, userpassword);
                    rs = ps.executeQuery();

                    if (rs.next()) {
                        // User found
                        session.setAttribute("user_id", rs.getInt("id"));
                        session.setAttribute("user_name", rs.getString("name"));
                        response.sendRedirect("home.jsp");
                        return;
                    }

                    ps.close();
                    rs.close();

                    // Check ADMINS table
                    String queryAdmin = "SELECT * FROM admins WHERE name=? AND password_hash=?";
                    ps = con.prepareStatement(queryAdmin);
                    ps.setString(1, username);
                    ps.setString(2, userpassword);
                    rs = ps.executeQuery();

                    if (rs.next()) {
                        // Admin found
                        session.setAttribute("admin_id", rs.getInt("id"));
                        session.setAttribute("admin_name", rs.getString("name"));
                        response.sendRedirect("admin_dashboard.jsp");
                        return;
                    }
        %>
                        <div class="message error">
                            Wrong credentials! Please try again.
                        </div>
        <%
                } catch (Exception e) {
        %>
                    <div class="message error">
                        Error: <%= e.getMessage() %>
                    </div>
        <%
                } finally {
                    try { if (rs != null) rs.close(); } catch (Exception e) {}
                    try { if (ps != null) ps.close(); } catch (Exception e) {}
                    try { if (con != null) con.close(); } catch (Exception e) {}
                }
            }
        %>
    </div>
</body>
</html>