package controllers;

import db.dbconnection;
import java.io.*;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/ViewCartServlet")
public class ViewCartServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        int userId = (int) request.getSession().getAttribute("userId");

        try (Connection con = dbconnection.getConnection()) {
            String query = "SELECT ci.id, p.name, p.price, ci.quantity, (p.price * ci.quantity) as total " +
                           "FROM cart_items ci " +
                           "JOIN carts c ON ci.cart_id = c.id " +
                           "JOIN products p ON ci.product_id = p.id " +
                           "WHERE c.user_id=?";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();

            request.setAttribute("cartItems", rs);
            RequestDispatcher rd = request.getRequestDispatcher("viewCart.jsp");
            rd.forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
