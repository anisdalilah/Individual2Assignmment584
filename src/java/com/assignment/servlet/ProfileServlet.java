package com.assignment.servlet;

import com.assignment.bean.ProfileBean;
import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import javax.servlet.RequestDispatcher;

@WebServlet("/Profile")
public class ProfileServlet extends HttpServlet {

    private Connection getConnection() throws Exception {
        String url = "jdbc:derby://localhost:1527/Profile"; 
        String user = "anis";
        String password = "123"; 

        Class.forName("org.apache.derby.jdbc.ClientDriver");
        return DriverManager.getConnection(url, user, password);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String studentId = request.getParameter("studentId");
        String program = request.getParameter("program");
        String email = request.getParameter("email");
        String hobbies = request.getParameter("hobbies");
        String intro = request.getParameter("intro");

        ProfileBean profile = new ProfileBean();
        profile.setName(name);
        profile.setStudentId(studentId);
        profile.setProgram(program);
        profile.setEmail(email);
        profile.setHobbies(hobbies);
        profile.setIntro(intro);

        try (Connection conn = getConnection()) {
            String sql = "INSERT INTO PROFILE (STUDENTID, NAME, PROGRAM, EMAIL, HOBBIES, INTRO) "
                       + "VALUES (?, ?, ?, ?, ?, ?)";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, profile.getStudentId());
            ps.setString(2, profile.getName());
            ps.setString(3, profile.getProgram());
            ps.setString(4, profile.getEmail());
            ps.setString(5, profile.getHobbies());
            ps.setString(6, profile.getIntro());
            ps.executeUpdate();
        } catch (Exception e) {
            throw new ServletException("Database error: " + e.getMessage());
        }

        request.setAttribute("profile", profile);
        RequestDispatcher dispatcher = request.getRequestDispatcher("profile.jsp");
        dispatcher.forward(request, response);
    }
}
