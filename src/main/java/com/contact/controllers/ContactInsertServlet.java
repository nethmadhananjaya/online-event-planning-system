package com.contact.controllers;

import java.io.IOException;
import java.net.URLEncoder;
import java.sql.SQLException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import com.DBConnection.Db;

@WebServlet("/contact-submit")
public class ContactInsertServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
		req.setCharacterEncoding("UTF-8");
		try {
			Db.update("INSERT INTO contactus(name,email,subject,message) VALUES(?,?,?,?)", req.getParameter("name"), req.getParameter("email"), req.getParameter("subject"), req.getParameter("message"));
			go(res, "contact.jsp", "Your message was sent");
		} catch (SQLException e) {
			throw new ServletException(e);
		}
	}

	private void go(HttpServletResponse res, String page, String msg) throws IOException {
		res.sendRedirect(page + "?msg=" + URLEncoder.encode(msg, "UTF-8"));
	}
}
