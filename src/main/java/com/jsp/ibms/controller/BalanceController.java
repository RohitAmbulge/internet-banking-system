package com.jsp.ibms.controller;

import java.io.IOException;

import javax.persistence.EntityManager;
import javax.persistence.EntityTransaction;
import javax.persistence.TypedQuery;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.jsp.ibms.entity.Users;
import com.jsp.ibms.util.JPAUtil;

@WebServlet(value="/balance")
public class BalanceController extends HttpServlet{
	
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		// TODO Auto-generated method stub
		HttpSession session = req.getSession();
		
		Users user = (Users) session.getAttribute("user");
		EntityManager em = JPAUtil.getEM();
		EntityTransaction transaction = em.getTransaction();
		
		TypedQuery<Users> query = em.createQuery("FROM Users u WHERE u.email=:email",Users.class);
		query.setParameter("email", user.getEmail());
		user = query.getSingleResult();
		
		session.setAttribute("user", user);
		resp.sendRedirect("balance.jsp");
	}
}
