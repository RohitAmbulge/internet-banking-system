<%@page import="com.jsp.ibms.entity.Users"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" isELIgnored="false" import="com.jsp.ibms.entity.Users" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Account Balance</title>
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

   
    .profile-container {
        background-color: #ffffff;
        padding: 40px;
        border-radius: 10px;
        box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
        width: 100%;
        max-width: 400px;
        text-align: center;
    }

    .profile-container h2.title {
        color: #333;
        margin-top: 0;
        margin-bottom: 30px;
        font-size: 24px;
    }

   
    .info-card {
        background-color: #f8f9fa;
        border: 1px solid #e9ecef;
        border-radius: 8px;
        padding: 20px;
        margin-bottom: 20px;
        text-align: left;
    }

    .info-label {
        font-size: 13px;
        color: #6c757d;
        text-transform: uppercase;
        letter-spacing: 1px;
        margin-bottom: 5px;
        font-weight: 600;
    }

    .info-value {
        font-size: 20px;
        color: #333;
        font-weight: bold;
        margin: 0;
    }

   
    .balance-value {
        color: #28a745; 
        font-size: 28px;
    }

    
    .btn-back {
        display: inline-block;
        margin-top: 10px;
        background-color: #6c757d;
        color: white;
        padding: 12px 24px;
        text-decoration: none;
        border-radius: 6px;
        font-size: 15px;
        font-weight: bold;
        transition: background-color 0.3s ease;
        width: calc(100% - 48px); 
    }

    .btn-back:hover {
        background-color: #5a6268;
    }
</style>
</head>
<body>
	
    <div class="profile-container">
        <h2 class="title">Account Details</h2>

        <div class="info-card">
            <div class="info-label">Account Holder</div>
            <p class="info-value">${user.name}</p>
        </div>

        <div class="info-card">
            <div class="info-label">Available Balance</div>
            <p class="info-value balance-value">${user.balance}</p>
        </div>
        
        <a href="dashboard.jsp" class="btn-back">Back to Dashboard</a>
    </div>

</body>
</html>