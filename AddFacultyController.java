package com.faculty.controller;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import com.faculty.model.Faculty;
import com.faculty.repository.FacultyRepository;
@WebServlet("/AddFacultyController") 
public class AddFacultyController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String name = request.getParameter("name");
        String department = request.getParameter("department");
        String email = request.getParameter("email");
        String designation = request.getParameter("designation");
        Faculty faculty = new Faculty();
        faculty.setName(name);
        faculty.setDepartment(department);
        faculty.setEmail(email);
        faculty.setDesignation(designation);
        FacultyRepository repo = new FacultyRepository();
        int status = repo.save(faculty);
        if (status > 0) {
            response.sendRedirect("view.jsp");
        } else {
            System.out.println("Error: Database insertion failed.");
            response.sendRedirect("add.jsp");
        }
    }
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        response.sendRedirect("add.jsp");
    }
}