package com.jsp.ibms.controller;

import java.io.IOException;
import java.util.List;

import javax.persistence.EntityManager;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.jsp.ibms.entity.BankTransaction;
import com.jsp.ibms.entity.Users;
import com.jsp.ibms.util.JPAUtil;

@WebServlet(value = "/history")
public class HistoryController extends HttpServlet {

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
	
		HttpSession session = req.getSession(false);
		if(session == null || session.getAttribute("user") == null) {
			resp.sendRedirect("login.jsp");
			return;
		}
		
		Users user = (Users) session.getAttribute("user");
		
		//parameters from the JSP
		String filter = req.getParameter("filter");
		int page = 1; // Default
		int recordsPerPage = 5; 
		
		if(req.getParameter("page") != null) {
		    page = Integer.parseInt(req.getParameter("page"));
		}
		
		EntityManager em = JPAUtil.getEM();
		List<BankTransaction> list = null;
		long totalRecords = 0; 
		
		
		if ("credit".equals(filter)) {
		    list = em.createQuery("From BankTransaction where receiverId = :id order by transactionTime desc", BankTransaction.class)
		             .setParameter("id", user.getId())
		             .setFirstResult((page - 1) * recordsPerPage)
		             .setMaxResults(recordsPerPage)
		             .getResultList();
		             
		    totalRecords = em.createQuery("select count(b) From BankTransaction b where receiverId = :id", Long.class)
		                     .setParameter("id", user.getId()).getSingleResult();
		                     
		} else if ("debit".equals(filter)) {
		    list = em.createQuery("From BankTransaction where senderId = :id order by transactionTime desc", BankTransaction.class)
		             .setParameter("id", user.getId())
		             .setFirstResult((page - 1) * recordsPerPage)
		             .setMaxResults(recordsPerPage)
		             .getResultList();
		             
		    totalRecords = em.createQuery("select count(b) From BankTransaction b where senderId = :id", Long.class)
		                     .setParameter("id", user.getId()).getSingleResult();
		                     
		} else {
		    // All Transactions
		    list = em.createQuery("From BankTransaction where senderId = :id or receiverId = :id order by transactionTime desc", BankTransaction.class)
		             .setParameter("id", user.getId())
		             .setFirstResult((page - 1) * recordsPerPage)
		             .setMaxResults(recordsPerPage)
		             .getResultList();
		             
		    totalRecords = em.createQuery("select count(b) From BankTransaction b where senderId = :id or receiverId = :id", Long.class)
		                     .setParameter("id", user.getId()).getSingleResult();
		}
		
		em.close();
		
		//total pages 
		int noOfPages = (int) Math.ceil(totalRecords * 1.0 / recordsPerPage);
		
		
		req.setAttribute("txList", list);
		req.setAttribute("noOfPages", noOfPages);
		req.setAttribute("currentPage", page);
		req.setAttribute("currentFilter", filter == null ? "all" : filter);
		
		req.getRequestDispatcher("history.jsp").forward(req, resp);
	}
}