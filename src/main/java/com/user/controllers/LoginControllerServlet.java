package com.user.controllers;

import java.io.IOException;
import java.net.URLEncoder;
import java.sql.SQLException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import com.DBConnection.Db;

@WebServlet("/login")
public class LoginControllerServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
		req.setCharacterEncoding("UTF-8");
		try {
			List<List<String>> u = Db.query("SELECT name, email, typeId FROM user WHERE email=? AND password=? AND isActive=1", req.getParameter("email"), req.getParameter("password"));
			if (u.isEmpty()) { go(res, "login.jsp", "Wrong email or password"); return; }
			req.getSession().invalidate();
			HttpSession s = req.getSession();
			int type = Integer.parseInt(u.get(0).get(2));
			s.setAttribute("name", u.get(0).get(0));
			s.setAttribute("email", u.get(0).get(1));
			s.setAttribute("typeId", type);
			res.sendRedirect(type == 1 ? "UserAppHome.jsp" : "admin");
		} catch (SQLException e) {
			throw new ServletException(e);
		}
	}

	private void go(HttpServletResponse res, String page, String msg) throws IOException {
		res.sendRedirect(page + "?msg=" + URLEncoder.encode(msg, "UTF-8"));
	}
}
