<%-- 
    Document   : logout
    Created on : Sep 10, 2025, 9:30:43 PM
    Author     : itssa
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<%
    session.invalidate();  // Clear session
    response.sendRedirect("login.jsp");  // Back to login page
%>
