package com.jsp.ibms.dao;

import javax.persistence.EntityManager;
import javax.persistence.Query;

import org.mindrot.jbcrypt.BCrypt;

import com.jsp.ibms.entity.Users;
import com.jsp.ibms.util.JPAUtil;

public class UserDao {
	
	public static Users login(String email, String plainPassword) {
		EntityManager em = JPAUtil.getEM();
		
		try {
			Query query = em.createQuery("FROM Users u WHERE u.email=?1");
			query.setParameter(1, email);

			
			Users user =  (Users)query.getSingleResult();
			
			if(BCrypt.checkpw(plainPassword,  user.getPassword())) {
				return user;
			}
			else {
				return null; 
			}
			
		}
		catch(Exception e){
			return null; 
		}
	}
}
