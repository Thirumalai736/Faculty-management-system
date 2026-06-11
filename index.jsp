<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Faculty Management</title>
<style>
    body {
        font-family: Arial, sans-serif;
        background: linear-gradient(to right, #4facfe, #00f2fe);
        margin: 0;
        padding: 0;
    }
    .container {
        width: 400px;
        margin: 120px auto;
        background: white;
        padding: 30px;
        border-radius: 10px;
        box-shadow: 0 4px 10px rgba(0,0,0,0.2);
        text-align: center;
    }
    h2 {
        color: #333;
        margin-bottom: 20px;
    }
    a {
        display: block;
        text-decoration: none;
        background: #4facfe;
        color: white;
        padding: 12px;
        margin: 10px 0;
        border-radius: 5px;
        transition: 0.3s;
        font-weight: bold;
    }
    a:hover {
        background: #007bff;
    }
</style>
</head>
<body>
<h2 style="margin-left:40%">Welcome to Home page </h2>
<div class="container">
    <h2>Faculty Management System</h2>
    <a href="add.jsp">Add Faculty</a>
    <a href="view.jsp">View Faculty</a>
    <a href="delete.jsp">Delete Faculty</a> 
</div>
</body>
</html>