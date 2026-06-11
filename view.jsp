<%@ page import="com.faculty.repository.FacultyRepository, com.faculty.model.Faculty, java.util.List" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Faculty List</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: linear-gradient(to right, #43cea2, #185a9d);
            margin: 0;
            padding: 0;
        }
        .container {
            width: 85%;
            margin: 50px auto;
            background: white;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.3);
        }
        h2 {
            text-align: center;
            color: #333;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }
        th {
            background: #185a9d;
            color: white;
            padding: 12px;
        }
        td {
            padding: 10px;
            text-align: center;
            border-bottom: 1px solid #ddd;
        }
        tr:hover {
            background: #f2f2f2;
        }
.btn-edit {
    color: #185a9d;
    font-weight: bold;
    text-decoration: none;
    margin-right: 15px;
    padding: 5px 10px;
    border: 1px solid #185a9d;
    border-radius: 4px;
    transition: all 0.3s ease;
}
.btn-edit:hover {
    background-color: #185a9d;
    color: white;
    text-decoration: none;
}
.btn-delete {
    background: #e74c3c;
    color: white;
    padding: 6px 14px; /* Slightly wider for better clickability */
    text-decoration: none;
    border-radius: 5px;
    font-size: 14px;
    font-weight: bold;
    display: inline-block; /* Ensures padding is respected */
    transition: background 0.3s ease, transform 0.2s;
    border: none;
    cursor: pointer;
}
.btn-delete:hover {
    background: #c0392b;
    transform: scale(1.05); /* Slight "pop" effect */
}

.btn-delete:active {
    transform: scale(0.95); /* "Pressed" effect */
}
        .add-btn {
            display: inline-block;
            margin-top: 20px;
            background: #43cea2;
            color: white;
            padding: 10px 15px;
            text-decoration: none;
            border-radius: 5px;
            font-weight: bold;
        }
        .back-home-container {
    text-align: center;
    margin-left: 0	px;
}
.btn-back {
    display: inline-block;
    padding: 10px 20px;
    color: #666;
    text-decoration: none;
    border: 2px solid #ddd;
    border-radius: 25px;
    font-weight: 500;
    font-size: 14px;
    transition: all 0.3s ease;
}
.btn-back:hover {
    background-color: #666;
    color: white;
    border-color: #666;
    box-shadow: 0 4px 8px rgba(0,0,0,0.1);
    transform: translateY(-1px);
}
    </style>
</head>
<body>
<div class="container">
    <h2>Faculty Members</h2>
    
    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Department</th>
                <th>Email</th>
                <th>Designation</th>
                <th>Actions</th>
            </tr>
        </thead>
        <tbody>
            <%
                FacultyRepository repo = new FacultyRepository();
                List<Faculty> list = repo.findAll();
                if(list != null) {
                    for(Faculty f : list) {
            %>
            <tr>
                <td><%= f.getId() %></td>
                <td><%= f.getName() %></td>
                <td><%= f.getDepartment() %></td>
                <td><%= f.getEmail() %></td>
                <td><%= f.getDesignation() %></td>
                <td>
                    <a href="edit.jsp?id=<%= f.getId() %>" class="btn-edit">Edit</a>
                    <a href="delete.jsp?id=<%= f.getId() %>" class="btn-delete" 
                       onclick="return confirm('Are you sure you want to delete this faculty member?');">
                       Delete
                    </a>
                </td>
            </tr>
            <% 
                    } 
                } 
            %>
        </tbody>
    </table>
    <a href="add.jsp" class="add-btn"style="margin-left:44%;">+ Add New Faculty</a><br><br>
    <div class="back-home-container">
    <a href="index.jsp" class="btn-back">Back to Home</a>
</div>    
</div>
</body>
</html>