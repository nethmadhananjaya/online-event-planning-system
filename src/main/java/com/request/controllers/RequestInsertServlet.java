package com.request.controllers;

import java.io.IOException;
import java.net.URLEncoder;
import java.sql.SQLException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import com.DBConnection.Db;

@WebServlet("/request-submit")
public class RequestInsertServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
		req.setCharacterEncoding("UTF-8");
		try {
			String[] f = "name,email,phone,event,date,time,description,venue,address,capacity,attendance,facilities,pay,budget,tickets".split(",");
			Object[] v = new Object[f.length];
			for (int i = 0; i < f.length; i++) v[i] = req.getParameter(f[i]);
			Db.update("INSERT INTO request(" + String.join(",", f) + ") VALUES(?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)", v);
			go(res, "request.jsp", "Your request was sent");
		} catch (SQLException e) {
			throw new ServletException(e);
		}
	}

	private void go(HttpServletResponse res, String page, String msg) throws IOException {
		res.sendRedirect(page + "?msg=" + URLEncoder.encode(msg, "UTF-8"));
	}
}
