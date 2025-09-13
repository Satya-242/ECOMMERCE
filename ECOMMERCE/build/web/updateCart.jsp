<%@page import="java.sql.*"%>
<%@page import="db.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    Integer userId = (Integer) session.getAttribute("user_id");
    if(userId == null){
        response.sendRedirect("login.jsp");
        return;
    }

    int cartItemId = Integer.parseInt(request.getParameter("cart_item_id"));
    String action = request.getParameter("action");

    Connection con = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    try {
        con = dbconnection.getConnection();

        if("increase".equals(action)){
            ps = con.prepareStatement("UPDATE cart_items SET quantity = quantity + 1 WHERE id=?");
            ps.setInt(1, cartItemId);
            ps.executeUpdate();
        }
        else if("decrease".equals(action)){
            // reduce by 1 but not below 1
            ps = con.prepareStatement("UPDATE cart_items SET quantity = CASE WHEN quantity > 1 THEN quantity - 1 ELSE quantity END WHERE id=?");
            ps.setInt(1, cartItemId);
            ps.executeUpdate();
        }
        else if("remove".equals(action)){
            ps = con.prepareStatement("DELETE FROM cart_items WHERE id=?");
            ps.setInt(1, cartItemId);
            ps.executeUpdate();
        }

        response.sendRedirect("viewCart.jsp");

    } catch(Exception e) {
        out.println("Error: " + e.getMessage());
    } finally {
        try { if(ps != null) ps.close(); } catch(Exception e) {}
        try { if(con != null) con.close(); } catch(Exception e) {}
    }
%>
