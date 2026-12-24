package com.admin.controllers;

import java.io.IOException;
import java.net.URLEncoder;
import java.sql.SQLException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import com.DBConnection.Db;

@WebServlet("/admin")
public class AdminServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	private boolean staff(HttpServletRequest req) {
		Object t = req.getSession().getAttribute("typeId");
		return t != null && (Integer) t != 1;
	}
	protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
		if (!staff(req)) { go(res, "login.jsp", "Please log in as admin"); return; }
		try {
			req.setAttribute("requests", Db.query("SELECT * FROM request ORDER BY RequestId DESC"));
			req.setAttribute("messages", Db.query("SELECT * FROM contactus ORDER BY messageId DESC"));
			req.setAttribute("users", Db.query("SELECT userId,name,email,phone,typeId FROM user"));
		} catch (SQLException e) {
			throw new ServletException(e);
		}
		req.getRequestDispatcher("/WEB-INF/admin.jsp").forward(req, res);
	}

	protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
		req.setCharacterEncoding("UTF-8");
		try {
			if (!staff(req)) { res.sendError(403); return; }
			boolean admin = (Integer) req.getSession().getAttribute("typeId") == 0;
			String type = req.getParameter("type"), id = req.getParameter("id");
			if ("request".equals(type)) Db.update("DELETE FROM request WHERE RequestId=?", id);
			else if ("message".equals(type)) Db.update("DELETE FROM contactus WHERE messageId=?", id);
			else if (!admin) { res.sendError(403); return; }
			else if ("user".equals(type)) Db.update("DELETE FROM user WHERE userId=? AND typeId<>0", id);
			else Db.update("INSERT INTO user(name,email,phone,password,typeId) VALUES(?,?,?,?,?)", req.getParameter("name"), req.getParameter("email"), req.getParameter("phone"), req.getParameter("password"), "3".equals(req.getParameter("role")) ? 3 : 2);
			res.sendRedirect("admin");
		} catch (SQLException e) {
			throw new ServletException(e);
		}
	}

	private void go(HttpServletResponse res, String page, String msg) throws IOException {
		res.sendRedirect(page + "?msg=" + URLEncoder.encode(msg, "UTF-8"));
	}
}
