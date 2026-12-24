package com.user.controllers;

import java.io.IOException;
import java.net.URLEncoder;
import java.sql.SQLException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import com.DBConnection.Db;

@WebServlet("/register")
public class UserInsetServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
		req.setCharacterEncoding("UTF-8");
		try {
			String p = req.getParameter("password");
			if (p == null || !p.equals(req.getParameter("confirmpassword"))) { go(res, "clientRegister.jsp", "Passwords do not match"); return; }
			if (!Db.query("SELECT userId FROM user WHERE email=?", req.getParameter("email")).isEmpty()) { go(res, "clientRegister.jsp", "Email already registered"); return; }
			Db.update("INSERT INTO user(name,email,phone,password) VALUES(?,?,?,?)", req.getParameter("name"), req.getParameter("email"), req.getParameter("phone"), p);
			go(res, "login.jsp", "Registered. Please log in");
		} catch (SQLException e) {
			throw new ServletException(e);
		}
	}

	private void go(HttpServletResponse res, String page, String msg) throws IOException {
		res.sendRedirect(page + "?msg=" + URLEncoder.encode(msg, "UTF-8"));
	}
}
