package com.jsp.ibms.controller;

import java.io.IOException;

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

@WebServlet("/transfer")
public class TransferServlet extends HttpServlet{
	 @Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		// TODO Auto-generated method stub
		HttpSession session = req.getSession(false); // confuse
		if(session == null || session.getAttribute("user") == null) {
			resp.sendRedirect("login.jsp");
			return;
		}
		
		Users senderSession = (Users)session.getAttribute("user");
		String receiverEmail = req.getParameter("email");
		double amount = Double.parseDouble(req.getParameter("Amount"));
		
		EntityManager em = JPAUtil.getEM();
		
		try {
			em.getTransaction().begin();
			
			Users sender = em.find(Users.class, senderSession.getId());
			
			Users receiver = em.createQuery("from Users where email=:e",Users.class)
					.setParameter("e",receiverEmail)
					.getSingleResult();
			
			if(sender.getBalance() < amount) {
				throw new RuntimeException("insufficient balance");
			}
			
			sender.setBalance(sender.getBalance()-amount);
			receiver.setBalance(receiver.getBalance()+amount);
			BankTransaction tx = new BankTransaction();
			tx.setSenderId(sender.getId());
			tx.setReceiverId(receiver.getId());
			tx.setAmount(amount);
			
			em.persist(tx);
			
			em.getTransaction().commit();
			
			//update session balance
			senderSession.setBalance(sender.getBalance());
			
			req.setAttribute("success", "Transfer Successful");
		}
		catch(Exception e) {
			em.getTransaction().rollback();
			req.setAttribute("error",e.getMessage());
		}
		finally {
			em.close();
			req.getRequestDispatcher("transfer.jsp").forward(req, resp);
		}
		
	}
}
