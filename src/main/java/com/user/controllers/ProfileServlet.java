package com.user.controllers;

import java.io.IOException;
import java.net.URLEncoder;
import java.sql.SQLException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import com.DBConnection.Db;

@WebServlet("/profile")
public class ProfileServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
		Object email = req.getSession().getAttribute("email");
		if (email == null) { go(res, "login.jsp", "Please log in"); return; }
		try {
			List<List<String>> u = Db.query("SELECT name,email,phone FROM user WHERE email=?", email);
			if (u.isEmpty()) { go(res, "login.jsp", "Please log in"); return; }
			req.setAttribute("u", u.get(0));
		} catch (SQLException e) {
			throw new ServletException(e);
		}
		req.getRequestDispatcher("/WEB-INF/profile.jsp").forward(req, res);
	}

	protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
		req.setCharacterEncoding("UTF-8");
		HttpSession s = req.getSession();
		Object old = s.getAttribute("email");
		if (old == null) { go(res, "login.jsp", "Please log in"); return; }
		String name = req.getParameter("name"), email = req.getParameter("email"), pass = req.getParameter("password");
		try {
			if (Db.query("SELECT userId FROM user WHERE email=? AND password=?", old, req.getParameter("current")).isEmpty()) { go(res, "profile", "Current password is wrong"); return; }
			if (!Db.query("SELECT userId FROM user WHERE email=? AND email<>?", email, old).isEmpty()) { go(res, "profile", "Email already in use"); return; }
			Db.update("UPDATE user SET name=?, email=?, phone=?, password=COALESCE(NULLIF(?,''),password) WHERE email=?", name, email, req.getParameter("phone"), pass, old);
		} catch (SQLException e) {
			throw new ServletException(e);
		}
		s.setAttribute("name", name);
		s.setAttribute("email", email);
		go(res, "profile", "Profile updated");
	}

	private void go(HttpServletResponse res, String page, String msg) throws IOException {
		res.sendRedirect(page + "?msg=" + URLEncoder.encode(msg, "UTF-8"));
	}
}
