package com.jsp.ibms.controller;

import java.io.IOException;

import javax.persistence.EntityManager;
import javax.persistence.EntityTransaction;
import javax.persistence.Query;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.mindrot.jbcrypt.BCrypt;

import com.jsp.ibms.entity.Users;
import com.jsp.ibms.util.JPAUtil;

@WebServlet(value="/forget")
public class ForgetPasswordController extends HttpServlet {
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		// TODO Auto-generated method stub
		
		
		System.out.println("request came ");
		
		String email = req.getParameter("email");
		String newPass = req.getParameter("pass");
		
		EntityManager em = JPAUtil.getEM();
		EntityTransaction et = em.getTransaction();
		
		try {
			Query query = em.createQuery("FROM Users u WHERE u.email=:email");
			query.setParameter("email", email);
			Users user = (Users)query.getSingleResult();
			
			String hashedNewPassword = BCrypt.hashpw(newPass, BCrypt.gensalt());
			user.setPassword(hashedNewPassword);
			
			et.begin();
			em.merge(user);
			et.commit();
		}
		catch(Exception e) {
			req.setAttribute("error", "Invalid Email");
			
		}
		RequestDispatcher rd = req.getRequestDispatcher("login.jsp");
		rd.forward(req, resp);
		
	}

}
