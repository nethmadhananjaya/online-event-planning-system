<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<% request.setAttribute("title","Gallery"); request.setAttribute("inner",true); %>
<%@ include file="/WEB-INF/header.jspf" %>
<section id="gallery">

      <div class="container" data-aos="fade-up">
        <div class="section-header">
          <h2>Gallery</h2>
          <p>Check our gallery from the recent events</p>
        </div>
      </div>

      <div class="container"><div class="row">
<div class="col-md-4 mb-4"><a href="assets/img/gallery/1.jpg" class="venobox" data-gall="g"><img class="photo" src="assets/img/gallery/1.jpg" alt="Event photo 1"></a></div>
<div class="col-md-4 mb-4"><a href="assets/img/gallery/2.jpg" class="venobox" data-gall="g"><img class="photo" src="assets/img/gallery/2.jpg" alt="Event photo 2"></a></div>
<div class="col-md-4 mb-4"><a href="assets/img/gallery/3.jpg" class="venobox" data-gall="g"><img class="photo" src="assets/img/gallery/3.jpg" alt="Event photo 3"></a></div>
<div class="col-md-4 mb-4"><a href="assets/img/gallery/4.jpg" class="venobox" data-gall="g"><img class="photo" src="assets/img/gallery/4.jpg" alt="Event photo 4"></a></div>
<div class="col-md-4 mb-4"><a href="assets/img/gallery/5.jpg" class="venobox" data-gall="g"><img class="photo" src="assets/img/gallery/5.jpg" alt="Event photo 5"></a></div>
<div class="col-md-4 mb-4"><a href="assets/img/gallery/6.jpg" class="venobox" data-gall="g"><img class="photo" src="assets/img/gallery/6.jpg" alt="Event photo 6"></a></div>
<div class="col-md-4 mb-4"><a href="assets/img/gallery/7.jpg" class="venobox" data-gall="g"><img class="photo" src="assets/img/gallery/7.jpg" alt="Event photo 7"></a></div>
<div class="col-md-4 mb-4"><a href="assets/img/gallery/8.jpg" class="venobox" data-gall="g"><img class="photo" src="assets/img/gallery/8.jpg" alt="Event photo 8"></a></div>
</div></div>
</section>
<%@ include file="/WEB-INF/footer.jspf" %>
