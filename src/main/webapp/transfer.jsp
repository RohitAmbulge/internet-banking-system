<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" isELIgnored="false"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Transfer Money</title>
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

    
    .transfer-container {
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
    input[type="number"] {
        padding: 12px;
        margin-bottom: 20px;
        border: 1px solid #ccc;
        border-radius: 6px;
        font-size: 14px;
        transition: border-color 0.3s ease;
    }

    
    input[type="email"]:focus,
    input[type="number"]:focus {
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

   
    .message {
        font-size: 14px;
        font-weight: 600;
        margin-top: 15px;
        margin-bottom: 0;
        min-height: 20px; 
    }

    .error {
        color: #d9534f;
    }

    .success {
        color: #28a745;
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
	
    <div class="transfer-container">
        <h2>Transfer Money</h2>
        
        <form action="transfer" method="post">
            <label for="email">Receiver Email</label>
            <input type="email" id="email" name="email" required placeholder="Enter receiver's email">
            
            <label for="amount">Amount</label>
            <input type="number" id="amount" name="Amount" required placeholder="Enter amount to send">
            
            <input type="submit" value="Send Money">
        </form>
        
        <p class="message error">${error}</p>
        <p class="message success">${success}</p>
        
        <a href="dashboard.jsp" class="btn-back">&larr; Back to Dashboard</a>
    </div>

</body>
</html>