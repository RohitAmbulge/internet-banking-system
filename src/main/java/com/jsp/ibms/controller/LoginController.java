package com.jsp.ibms.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.jsp.ibms.dao.UserDao;
import com.jsp.ibms.entity.Users;

@WebServlet(value="/login")
public class LoginController extends HttpServlet{
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		// TODO Auto-generated method stub
		String email = req.getParameter("email");
		String pass  = req.getParameter("password");
		
		Users users = UserDao.login(email, pass);
		System.out.println(users);
		
		HttpSession session = req.getSession();
		
		System.out.println(users);
		if(users != null) {
			session.setAttribute("user", users);
			session.setAttribute("name", users.getName());
			resp.sendRedirect("dashboard.jsp");
		}
		else {
			session.setAttribute("message", "Invalid Credentials");
			resp.sendRedirect("login.jsp");
		}
	}
}
