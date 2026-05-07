<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Reset Password</title>
<style>
    
    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background-color: #f0f2f5;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
        margin: 0;
    }

   
    .forgot-container {
        background-color: #ffffff;
        padding: 40px;
        border-radius: 10px;
        box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
        width: 100%;
        max-width: 350px;
        text-align: center;
    }

    h2 {
        color: #333;
        margin-top: 0;
        margin-bottom: 25px;
    }

    
    form {
        display: flex;
        flex-direction: column;
        text-align: left;
    }

    label {
        margin-bottom: 5px;
        font-weight: 600;
        color: #555;
        font-size: 14px;
    }

    
    input[type="email"],
    input[type="password"] {
        padding: 12px;
        margin-bottom: 20px;
        border: 1px solid #ccc;
        border-radius: 6px;
        font-size: 14px;
        transition: border-color 0.3s ease;
    }

    
    input[type="email"]:focus,
    input[type="password"]:focus {
        border-color: #007bff;
        outline: none;
        box-shadow: 0 0 5px rgba(0, 123, 255, 0.2);
    }

   
    input[type="submit"] {
        background-color: #007bff;
        color: white;
        padding: 12px;
        border: none;
        border-radius: 6px;
        cursor: pointer;
        font-size: 16px;
        font-weight: bold;
        transition: background-color 0.3s ease;
        margin-top: 10px;
    }

    input[type="submit"]:hover {
        background-color: #0056b3;
    }

   
    a.btn-back {
        display: inline-block;
        margin-top: 25px;
        color: #6c757d;
        text-decoration: none;
        font-size: 14px;
        font-weight: 600;
        transition: color 0.3s ease;
    }

    a.btn-back:hover {
        color: #343a40;
        text-decoration: underline;
    }
</style>
</head>
<body>

    <div class="forgot-container">
        <h2>Reset Password</h2>
        
        <form action="forget" method="post">
            <label for="email">Email Address</label>
            <input type="email" id="email" name="email" required="required" placeholder="Enter your email"> 
            
            <label for="pass">New Password</label>
            <input type="password" id="pass" name="pass" required="required" placeholder="Enter new password">
            
            <input type="submit" value="Reset Password">
        </form>

        <a href="login.jsp" class="btn-back">&larr; Back to Login</a>
    </div>

</body>
</html>