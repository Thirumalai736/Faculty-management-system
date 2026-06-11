<%@ page import="com.faculty.model.Faculty, com.faculty.repository.FacultyRepository" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Faculty</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            margin: 0;
            padding: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }
        .container {
            background: white;
            padding: 40px;
            border-radius: 15px;
            width: 450px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.2);
        }
        h2 {
            text-align: center;
            margin-bottom: 30px;
            color: #333;
            font-weight: 600;
        }
        label {
            font-weight: bold;
            display: block;
            margin-top: 15px;
            color: #555;
            font-size: 14px;
        }
        input[type="text"] {
            width: 100%;
            padding: 12px;
            margin-top: 5px;
            border-radius: 8px;
            border: 1px solid #ddd;
            outline: none;
            transition: all 0.3s ease;
            box-sizing: border-box; /* Ensures padding doesn't affect width */
        }
        input[type="text"]:focus {
            border-color: #667eea;
            box-shadow: 0 0 8px rgba(102, 126, 234, 0.2);
        }
        .btn {
            width: 100%;
            padding: 14px;
            margin-top: 30px;
            background: linear-gradient(to right, #667eea, #764ba2);
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: transform 0.2s, opacity 0.3s;
        }
        .btn:hover {
            opacity: 0.9;
            transform: translateY(-2px);
        }
        .btn:active {
            transform: translateY(0);
        }
        .back-link {
            display: block;
            text-align: center;
            margin-top: 20px;
            text-decoration: none;
            color: #764ba2;
            font-size: 14px;
            font-weight: 500;
        }
        .back-link:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
<div class="container">
    <h2>Edit Faculty Details</h2>
    <%
        String idStr = request.getParameter("id");
        if(idStr != null) {
            int id = Integer.parseInt(idStr);
            FacultyRepository repo = new FacultyRepository();
            Faculty f = repo.findById(id);
            if(f != null) {
    %>
    <form action="EditFacultyController" method="post">
        <input type="hidden" name="id" value="<%= f.getId() %>">        
        <label>Full Name</label>
        <input type="text" name="name" value="<%= f.getName() %>" placeholder="Enter name" required>       
        <label>Department</label>
        <input type="text" name="department" value="<%= f.getDepartment() %>" placeholder="Enter department" required>       
        <label>Email Address</label>
        <input type="text" name="email" value="<%= f.getEmail() %>" placeholder="Enter email" required>        
        <label>Designation</label>
        <input type="text" name="designation" value="<%= f.getDesignation() %>" placeholder="Enter designation" required>        
        <input type="submit" value="Update Faculty" class="btn">
    </form>
    <% 
            } else {
                out.println("<p style='color:red; text-align:center;'>Faculty record not found.</p>");
            }
        } 
    %>
    <a href="view.jsp" class="back-link"> Cancel and Go Back</a>
</div>
</body>
</html>