package com.DBConnection;

import java.sql.*;
import java.util.*;

public class Db {
	private static PreparedStatement prepare(Connection c, String sql, Object[] p) throws SQLException {
		PreparedStatement s = c.prepareStatement(sql);
		for (int i = 0; i < p.length; i++) s.setObject(i + 1, p[i]);
		return s;
	}
	public static int update(String sql, Object... p) throws SQLException {
		try (Connection c = DBConnectionUtil.getConnection(); PreparedStatement s = prepare(c, sql, p)) {
			return s.executeUpdate();
		}
	}
	public static List<List<String>> query(String sql, Object... p) throws SQLException {
		try (Connection c = DBConnectionUtil.getConnection(); PreparedStatement s = prepare(c, sql, p); ResultSet r = s.executeQuery()) {
			List<List<String>> rows = new ArrayList<>();
			while (r.next()) {
				List<String> row = new ArrayList<>();
				for (int i = 1; i <= r.getMetaData().getColumnCount(); i++) row.add(r.getString(i));
				rows.add(row);
			}
			return rows;
		}
	}
}
