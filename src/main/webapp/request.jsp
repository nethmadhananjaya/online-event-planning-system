<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<% request.setAttribute("title","Request"); request.setAttribute("inner",true); %>
<%@ include file="/WEB-INF/header.jspf" %>
<div class="container"><div class="card-box "><h3 class="mb-3">Event Request</h3><form action="request-submit" method="post"><div class="form-row">
<div class="form-group col-md-6"><label>Customer name</label><input class="form-control" type="text" name="name" required></div>
<div class="form-group col-md-6"><label>Email</label><input class="form-control" type="email" name="email" required></div>
<div class="form-group col-md-6"><label>Contact number</label><input class="form-control" type="tel" name="phone" required></div>
<div class="form-group col-md-6"><label>Event</label><select class="form-control" name="event" required><option value="">Please select</option><option>Wedding</option><option>Speaker session</option><option>Networking session</option><option>Seminar</option><option>Workshop</option><option>Awards and competitions</option><option>Festival</option><option>Party</option><option>Conference</option><option>Exhibition or trade show</option><option>Reunion</option><option>Talent or variety show</option></select></div>
<div class="form-group col-md-6"><label>Date</label><input class="form-control" type="date" name="date" required></div>
<div class="form-group col-md-6"><label>Time</label><input class="form-control" type="time" name="time" required></div>
<div class="form-group col-12"><label>Description</label><textarea class="form-control" name="description" rows="3" required></textarea></div>
<div class="form-group col-md-6"><label>Venue name</label><input class="form-control" type="text" name="venue" required></div>
<div class="form-group col-md-6"><label>Venue address</label><input class="form-control" type="text" name="address" required></div>
<div class="form-group col-md-6"><label>Venue capacity</label><input class="form-control" type="number" name="capacity" min="1" required></div>
<div class="form-group col-md-6"><label>Expected attendance</label><input class="form-control" type="number" name="attendance" min="1" required></div>
<div class="form-group col-md-12"><label>Facilities needed (transport, catering...)</label><input class="form-control" type="text" name="facilities" ></div>
<div class="form-group col-md-4"><label>Payment method</label><select class="form-control" name="pay"><option>Cash</option><option>Card</option><option>Bank transfer</option></select></div>
<div class="form-group col-md-4"><label>Budget (LKR)</label><input class="form-control" type="number" name="budget" min="0" required></div>
<div class="form-group col-md-4"><label>Tickets needed?</label><select class="form-control" name="tickets"><option>No</option><option>Yes</option></select></div>
</div><button class="btn btn-block">Send request</button></form></div></div>
<%@ include file="/WEB-INF/footer.jspf" %>
