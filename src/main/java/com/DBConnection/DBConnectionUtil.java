package com.DBConnection;

import java.sql.*;

public class DBConnectionUtil {
	private static final String URL = "jdbc:mysql://localhost:3306/eventdb?useSSL=false&useUnicode=true&characterEncoding=UTF-8";
	private static final String USER = "root";
	private static final String PASSWORD = ""; // put your MySQL password here

	public static Connection getConnection() throws SQLException {
		try {
			Class.forName("com.mysql.jdbc.Driver");
		} catch (ClassNotFoundException e) {
			throw new SQLException("MySQL driver missing", e);
		}
		return DriverManager.getConnection(URL, USER, PASSWORD);
	}
}
