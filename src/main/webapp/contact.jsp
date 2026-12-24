<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<% request.setAttribute("title","Contact"); request.setAttribute("inner",true); %>
<%@ include file="/WEB-INF/header.jspf" %>
<div class="container"><div class="card-box "><h3 class="mb-3">Contact Us</h3><form action="contact-submit" method="post"><div class="form-row">
<div class="form-group col-md-6"><label>Your name</label><input class="form-control" type="text" name="name" required></div>
<div class="form-group col-md-6"><label>Your email</label><input class="form-control" type="email" name="email" required></div>
<div class="form-group col-md-12"><label>Subject</label><input class="form-control" type="text" name="subject" required></div>
<div class="form-group col-12"><label>Message</label><textarea class="form-control" name="message" rows="3" required></textarea></div>
</div><button class="btn btn-block">Send message</button></form><p class="mt-3 mb-0">117/8 Hunupitiya Lake, Colombo 02 &middot; +94 11 2 123 123 &middot; theevent@gmail.com</p></div></div>
<%@ include file="/WEB-INF/footer.jspf" %>
