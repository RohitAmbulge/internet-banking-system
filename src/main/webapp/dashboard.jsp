<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Dashboard</title>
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

    
    .dashboard-container {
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
        margin-bottom: 5px;
        font-size: 24px;
    }

    .welcome-subtitle {
        color: #6c757d;
        font-size: 14px;
        margin-bottom: 30px;
    }

   
    .menu-list {
        display: flex;
        flex-direction: column;
        gap: 15px; 
    }

    .menu-btn {
        display: block;
        background-color: #007bff;
        color: white;
        padding: 12px 20px;
        text-decoration: none;
        border-radius: 6px;
        font-size: 16px;
        font-weight: 600;
        transition: background-color 0.3s ease, transform 0.1s ease;
    }

    .menu-btn:hover {
        background-color: #0056b3;
    }

    .menu-btn:active {
        transform: scale(0.98); 
    }

    
    .logout-btn {
        background-color: #f8f9fa;
        color: #dc3545; 
        border: 1px solid #dc3545;
        margin-top: 10px;
    }

    .logout-btn:hover {
        background-color: #dc3545;
        color: white;
    }
</style>
</head>
<body>
	
    <div class="dashboard-container">
        <h2>Welcome, ${name}!</h2>
        <div class="welcome-subtitle">What would you like to do today?</div>
        
        <div class="menu-list">
            <a href="balance" class="menu-btn">Check Balance</a>
            <a href="transfer.jsp" class="menu-btn">Send Money</a>
            <a href="history" class="menu-btn">View Statement</a>
            
            <a href="logout" class="menu-btn logout-btn">Logout</a>
        </div>
    </div>

</body>
</html>