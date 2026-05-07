<%@page import="com.jsp.ibms.entity.Users"%>
<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page
	import="java.util.*, com.jsp.ibms.entity.BankTransaction, com.jsp.ibms.entity.Users"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Transaction History</title>
<style>
body {
	font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
	background-color: #f0f2f5;
	display: flex;
	justify-content: center;
	align-items: flex-start;
	padding-top: 60px;
	padding-bottom: 60px;
	min-height: 100vh;
	margin: 0;
	box-sizing: border-box;
}

.history-container {
	background-color: #ffffff;
	padding: 40px;
	border-radius: 10px;
	box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
	width: 100%;
	max-width: 600px;
}

h2 {
	color: #333;
	margin-top: 0;
	margin-bottom: 25px;
	text-align: center;
}

table {
	width: 100%;
	border-collapse: collapse;
	margin-bottom: 30px;
}

th, td {
	padding: 15px;
	text-align: left;
	border-bottom: 1px solid #e9ecef;
}

th {
	background-color: #f8f9fa;
	color: #495057;
	font-weight: 600;
	text-transform: uppercase;
	font-size: 13px;
	letter-spacing: 0.5px;
}

tr:hover {
	background-color: #f8f9fa;
	transition: background-color 0.2s ease;
}

.credit {
	color: #28a745; 
	font-weight: bold;
}

.debit {
	color: #dc3545; 
	font-weight: bold;
}

a.btn-back {
	display: inline-block;
	color: #6c757d;
	text-decoration: none;
	font-size: 15px;
	font-weight: 600;
	transition: color 0.3s ease;
}

a.btn-back:hover {
	color: #343a40;
	text-decoration: underline;
}

.filter-container {
	margin-bottom: 20px;
	display: flex;
	justify-content: flex-end; 
}

select {
	padding: 8px 12px;
	border: 1px solid #ccc;
	border-radius: 6px;
	font-size: 14px;
	background-color: white;
	cursor: pointer;
	outline: none;
}

select:focus {
	border-color: #007bff;
}


.pagination {
	display: flex;
	justify-content: center;
	margin-top: 20px;
	margin-bottom: 20px;
	gap: 5px;
}

.page-btn {
	padding: 8px 14px;
	border: 1px solid #007bff;
	border-radius: 4px;
	text-decoration: none;
	color: #007bff;
	font-weight: 600;
	font-size: 14px;
	transition: all 0.3s ease;
}

.page-btn:hover {
	background-color: #f0f8ff;
}

.page-btn.active {
	background-color: #007bff;
	color: white;
}
</style>
</head>
<body>

	<%
	Users user = (Users) session.getAttribute("user");
	%>

	<div class="history-container">
		<h2>Transaction History</h2>

		<div class="filter-container">
			<form action="history" method="get">
				<select name="filter" onchange="this.form.submit()">
					<option value="all" ${param.filter == 'all' ? 'selected' : ''}>All
						Transactions</option>
					<option value="credit"
						${param.filter == 'credit' ? 'selected' : ''}>Credits</option>
					<option value="debit" ${param.filter == 'debit' ? 'selected' : ''}>Debits</option>
				</select>
			</form>
		</div>

		<table>
			<thead>
				<tr>
					<th>Type</th>
					<th>Amount</th>
					<th>Date</th>
				</tr>
			</thead>

			<tbody>
				<%
				List<BankTransaction> list = (List<BankTransaction>) request.getAttribute("txList");

				for (BankTransaction tx : list) {
					String type = tx.getSenderId() == user.getId() ? "Debit" : "Credit";
				%>

				<tr>
					<td class="<%=type.toLowerCase()%>"><%=type%></td>
					<td>₹ <%=tx.getAmount()%></td>
					<td><%=tx.getTransactionTime()%></td>
				</tr>

				<%
				}
				%>
			</tbody>
		</table>

		<div class="pagination">
			<%
			int noOfPages = (Integer) request.getAttribute("noOfPages");
			int currentPage = (Integer) request.getAttribute("currentPage");
			String currentFilter = (String) request.getAttribute("currentFilter");

			
			if (noOfPages > 1) {
				for (int i = 1; i <= noOfPages; i++) {
					
					String activeClass = (i == currentPage) ? "active" : "";
			%>

			<a href="history?page=<%=i%>&filter=<%=currentFilter%>"
				class="page-btn <%=activeClass%>"> <%=i%>
			</a>

			<%
			}
			}
			%>
		</div>

		<a href="dashboard.jsp" class="btn-back">&larr; Back to Dashboard</a>
	</div>

</body>
</html>