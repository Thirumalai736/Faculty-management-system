<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Faculty</title>
<style>
    body {
        font-family: Arial, sans-serif;
        background: linear-gradient(to right, #667eea, #764ba2);
        margin: 0;
        padding: 0;
    }
    .container {
        width: 400px;
        margin: 80px auto;
        background: white;
        padding: 30px;
        border-radius: 10px;
        box-shadow: 0 4px 12px rgba(0,0,0,0.3);
    }
    h2 {
        text-align: center;
        margin-bottom: 20px;
        color: #333;
    }

    label {
        font-weight: bold;
        display: block;
        margin-top: 10px;
    }
    input[type="text"] {
        width: 100%;
        padding: 10px;
        margin-top: 5px;
        border-radius: 5px;
        border: 1px solid #ccc;
        outline: none;
        transition: 0.3s;
    }
    input[type="text"]:focus {
        border-color: #667eea;
    }
    .btn {
        width: 100%;
        padding: 12px;
        margin-top: 20px;
        background: #667eea;
        color: white;
        border: none;
        border-radius: 5px;
        font-size: 16px;
        cursor: pointer;
        transition: 0.3s;
    }
    .btn:hover {
        background: #5a67d8;
    }
    .back-link {
        display: block;
        text-align: center;
        margin-top: 15px;
        text-decoration: none;
        color: #667eea;
        font-weight: bold;
    }
    .back-link:hover {
        text-decoration: underline;
    }
</style>
</head>
<body>
<div class="container">
    <h2>Add Faculty</h2>
    <form action="AddFacultyController" method="post">
        <label>Name</label>
        <input type="text" name="name" required>
        <label>Department</label>
        <input type="text" name="department" required>
        <label>Email</label>
        <input type="text" name="email" required>
        <label>Designation</label>
        <input type="text" name="designation" required>
        <input type="submit" value="Add Faculty" class="btn">
    </form>  
    <a href="index.jsp" class="back-link">← Back to Home</a>
</div>
</body>
</html>