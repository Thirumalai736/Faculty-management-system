<%@ page import="com.faculty.repository.FacultyRepository" %>
<%
    String idParam = request.getParameter("id");
    if (idParam != null) {
        int id = Integer.parseInt(idParam);
        FacultyRepository repo = new FacultyRepository();
        int status = repo.delete(id); // Using the Repository instead of DAO
        
        if(status > 0) {
            out.print("<h3>✅ Faculty Deleted Successfully</h3>");
        } else {
            out.print("<h3>❌ Error: Record not found or delete failed</h3>");
        }
    }
    response.setHeader("Refresh", "2; URL=view.jsp");
%>
<p>Redirecting to list...</p>