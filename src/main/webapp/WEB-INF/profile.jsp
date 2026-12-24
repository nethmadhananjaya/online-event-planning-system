<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<% request.setAttribute("title","Profile"); request.setAttribute("inner",true); %>
<%@ include file="/WEB-INF/header.jspf" %>
<div class="container"><div class="card-box small"><h3>My profile</h3><form method="post" action="profile"><div class="form-group"><label>Name</label><input class="form-control" type="text" name="name" value="<c:out value="${u[0]}"/>" required></div><div class="form-group"><label>Email</label><input class="form-control" type="email" name="email" value="<c:out value="${u[1]}"/>" required></div><div class="form-group"><label>Phone</label><input class="form-control" type="tel" name="phone" value="<c:out value="${u[2]}"/>" required></div><div class="form-group"><label>New password (leave empty to keep)</label><input class="form-control" type="password" name="password" minlength="6"></div><div class="form-group"><label>Current password</label><input class="form-control" type="password" name="current" required></div><button class="btn btn-block">Save changes</button></form></div></div>
<%@ include file="/WEB-INF/footer.jspf" %>
