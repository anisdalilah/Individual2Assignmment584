<%@ page import="java.sql.*" %>
<%
    String id = request.getParameter("id"); 

    if (id != null && !id.trim().isEmpty()) {
        String url = "jdbc:derby://localhost:1527/Profile";  
        String user = "anis";
        String password = "123";  

        try {
            Class.forName("org.apache.derby.jdbc.ClientDriver");
            Connection conn = DriverManager.getConnection(url, user, password);

            String sql = "DELETE FROM PROFILE WHERE STUDENTID = ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, id);
            ps.executeUpdate();

            ps.close();
            conn.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    response.sendRedirect("viewProfile.jsp");
%>
