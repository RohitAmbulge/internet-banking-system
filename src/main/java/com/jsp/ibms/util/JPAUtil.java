package com.jsp.ibms.util;

import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;
import javax.persistence.Persistence;

public class JPAUtil {
	private static EntityManagerFactory emf = Persistence.createEntityManagerFactory("pg");
	
	private JPAUtil() {
		
	}
	
	public static EntityManager getEM() {
		return emf.createEntityManager();
	}
	
	
}
