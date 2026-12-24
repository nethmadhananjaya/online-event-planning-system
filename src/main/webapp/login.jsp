<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<% request.setAttribute("title","Login"); request.setAttribute("inner",true); %>
<%@ include file="/WEB-INF/header.jspf" %>
<div class="container"><div class="card-box split"><div class="side" style="background-image:url(assets/img/venue-gallery/7.jpg)"></div><div class="pane"><h3 class="mb-3">Login</h3><form action="login" method="post"><div class="form-row">
<div class="form-group col-md-12"><label>Email</label><input class="form-control" type="email" name="email" required></div>
<div class="form-group col-md-12"><label>Password</label><input class="form-control" type="password" name="password" required></div>
</div><button class="btn btn-block">Login</button></form><p class="mt-2 mb-0"><a href="clientRegister.jsp">Create an account</a></p></div></div></div>
<%@ include file="/WEB-INF/footer.jspf" %>
