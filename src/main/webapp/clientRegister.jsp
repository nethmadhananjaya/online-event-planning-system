<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<% request.setAttribute("title","Register"); request.setAttribute("inner",true); %>
<%@ include file="/WEB-INF/header.jspf" %>
<div class="container"><div class="card-box split"><div class="side" style="background-image:url(assets/img/gallery/5.jpg)"></div><div class="pane"><h3 class="mb-3">Create account</h3><form action="register" method="post"><div class="form-row">
<div class="form-group col-md-6"><label>Name</label><input class="form-control" type="text" name="name" required></div>
<div class="form-group col-md-6"><label>Email</label><input class="form-control" type="email" name="email" required></div>
<div class="form-group col-md-12"><label>Mobile number</label><input class="form-control" type="tel" name="phone" pattern="[0-9+() ]{9,15}" required></div>
<div class="form-group col-md-6"><label>Password</label><input class="form-control" type="password" name="password" minlength="6" required></div>
<div class="form-group col-md-6"><label>Confirm password</label><input class="form-control" type="password" name="confirmpassword" required></div>
</div><button class="btn btn-block">Register</button></form><p class="mt-2 mb-0">Have an account? <a href="login.jsp">Login</a></p></div></div></div>
<%@ include file="/WEB-INF/footer.jspf" %>
