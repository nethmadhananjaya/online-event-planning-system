<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<% request.setAttribute("title","Home"); request.setAttribute("inner",false); %>
<%@ include file="/WEB-INF/header.jspf" %>
<section id="intro">
    <div class="intro-container" data-aos="zoom-in" data-aos-delay="100">
      <h1 class="mb-4 pb-0">The Eventer<br><span>Planinng</span> Events</h1>
      <p class="mb-4 pb-0">We have Best Planners</p>
      <a href="https://www.youtube.com/watch?v=jDDaplaOz7Q" class="venobox play-btn mb-4" data-vbtype="video" data-autoplay="true"></a>
      <a href="about.jsp" class="about-btn">About us</a>
    </div>
  </section>
<%@ include file="/WEB-INF/footer.jspf" %>
