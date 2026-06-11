package com.faculty.controller;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import com.faculty.model.Faculty;
import com.faculty.repository.FacultyRepository;
@WebServlet("/EditFacultyController")
public class EditFacultyController extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        String name = request.getParameter("name");
        String department = request.getParameter("department");
        String email = request.getParameter("email");
        String designation = request.getParameter("designation");

        Faculty faculty = new Faculty();
        faculty.setId(id);
        faculty.setName(name);
        faculty.setDepartment(department);
        faculty.setEmail(email);
        faculty.setDesignation(designation);

        FacultyRepository repo = new FacultyRepository();
        int status = repo.update(faculty);

        if (status > 0) {
            response.sendRedirect("view.jsp");
        } else {
            response.sendRedirect("edit.jsp?id=" + id);
        }
    }
}