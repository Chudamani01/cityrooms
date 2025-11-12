<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
	   <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
	
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
	rel="stylesheet" />
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />
<link rel="stylesheet" href="/cityroomsAllocation/css/styles.css" />
<style>
/* Remove hover effects from contact section cards */
section.py-5.bg-light .card:hover {
	transform: none !important;
	box-shadow: none !important;
}

/* Optional: also remove smooth transitions if present */
section.py-5.bg-light .card {
	transition: none !important;
}
</style>
<script type="text/javascript"
	src="https://cdn.jsdelivr.net/npm/@emailjs/browser@4/dist/email.min.js">
	
</script>
<script type="text/javascript"
        src="https://cdn.jsdelivr.net/npm/@emailjs/browser@4/dist/email.min.js">
</script>
<script type="text/javascript">
   (function(){
      emailjs.init({
        publicKey: "CwbgL4A2eAzSq8yoN",
      });
   })();
</script>
</head>
<body>
	<!-- Navbar -->
	<!-- Add EmailJS SDK -->

	<nav class="navbar navbar-expand-lg navbar-dark fixed-top">
		<div class="container">
			<a class="navbar-brand fw-bold"
				href="${pageContext.request.contextPath}/menu/homepage">
				<img src="<c:url value='/Assets/city_logo.png' />" 
                 Logo" width="70" height="40">CityRooms</a>
			<button class="navbar-toggler" type="button"
				data-bs-toggle="collapse" data-bs-target="#navbarNav">
				<span class="navbar-toggler-icon"></span>
			</button>
			<div class="collapse navbar-collapse" id="navbarNav">
				<ul class="navbar-nav ms-auto">
					<li class="nav-item"><a class="nav-link active"
						href="${pageContext.request.contextPath}/menu/about">About Us</a></li>
					<li class="nav-item"><a class="nav-link"
						href="${pageContext.request.contextPath}/menu/swap">Swap
							System</a></li>
					<li class="nav-item"><a class="nav-link"
						href="${pageContext.request.contextPath}/menu/contact">Contact
							Us</a></li>
				</ul>
				<div class="d-flex gap-2 ms-3">
					<!-- <a href="get-in-touch.html" class="btn btn-outline-light">Get in Touch</a> -->
					<a href="${pageContext.request.contextPath}/menu/signin"
						class="btn btn-light">Sign In</a>
				</div>
			</div>
		</div>
	</nav>
	<!-- Hero Section -->
	<section class="hero-section text-center text-white">
		<div class="container py-5">
			<h1 style="color: black;" class="display-3 fw-bold mb-4">Contact
				Us</h1>
			<p style="color: black;" class="lead mb-5">We’re here to help you
				with any questions or support requests.</p>
		</div>
	</section>

	<!-- Contact Form Section -->
	<section class="py-5 bg-light">
		<div class="container">
			<div class="row g-5">
				<!-- Contact Form -->
				<div class="col-lg-7">
					<div class="card shadow-sm p-4">
						<h4 class="fw-bold mb-4">
							<i class="fas fa-envelope text-primary me-2"></i>Send Us a
							Message
						</h4>
						<form id="contact-form">
							<div class="mb-3">
								<label for="name" class="form-label">Full Name</label> <input
									type="text" class="form-control" id="name" name="name" required>
							</div>
							<div class="mb-3">
								<label for="email" class="form-label">Email Address</label> <input
									type="email" class="form-control" id="email" name="email"
									required>
							</div>
							<div class="mb-3">
								<label for="subject" class="form-label">Subject</label> <input
									type="text" class="form-control" id="subject" name="subject"
									required>
							</div>
							<div class="mb-3">
								<label for="message" class="form-label">Message</label>
								<textarea class="form-control" id="message" name="message"
									rows="5" required></textarea>
							</div>
							<button type="button" onclick="sendEmail()"
								class="btn btn-primary w-100 py-2">Submit</button>
						</form>
					</div>
				</div>

				<!-- Contact Info -->
				<div class="col-lg-5">
					<div class="card shadow-sm p-4 bg-white h-100">
						<h4 class="fw-bold mb-4">
							<i class="fas fa-building text-primary me-2"></i>Our Office
						</h4>
						<p class="text-muted">
							CityRooms HQ<br> 123 Smart Living Street, Metro City, India
						</p>
						<p>
							<i class="fas fa-phone text-primary me-2"></i> +91 98765 43210
						</p>
						<p>
							<i class="fas fa-envelope text-primary me-2"></i>
							support@cityrooms.com
						</p>

						<hr class="my-4">

						<h5 class="fw-bold mb-3">
							<i class="fas fa-clock text-primary me-2"></i>Business Hours
						</h5>
						<ul class="list-unstyled text-muted">
							<li>Mon - Fri: 9:00 AM – 6:00 PM</li>
							<li>Saturday: 10:00 AM – 4:00 PM</li>
							<li>Sunday: Closed</li>
						</ul>

						<hr class="my-4">

						<h5 class="fw-bold mb-3">
							<i class="fas fa-share-alt text-primary me-2"></i>Follow Us
						</h5>
						<div class="d-flex gap-3">
							<a href="#" class="text-primary fs-5"><i
								class="fab fa-facebook"></i></a> <a href="#"
								class="text-primary fs-5"><i class="fab fa-twitter"></i></a> <a
								href="#" class="text-primary fs-5"><i
								class="fab fa-linkedin"></i></a> <a href="#"
								class="text-primary fs-5"><i class="fab fa-instagram"></i></a>
						</div>
					</div>
				</div>
			</div>
		</div>
	</section>

	<!-- Google Map Section -->
	<section class="map-section">
		<div class="container-fluid px-0">
			<iframe
				src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3153.177590168682!2d-122.41941568468183!3d37.77492977975873!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x8085809c2e3e2b9b%3A0x40b0dcb0ebc1ad30!2sCity%20Center!5e0!3m2!1sen!2sin!4v1698765432100!5m2!1sen!2sin"
				width="100%" height="400" style="border: 0;" allowfullscreen=""
				loading="lazy"> </iframe>
		</div>
	</section>

	<!-- Footer -->
	<footer>
		<div class="container">
			<div class="row">
				<div class="col-lg-3 col-md-6 mb-4">
					<div class="footer-logo">
						<div class="footer-logo-box">
							<img src="<c:url value='/Assets/city_logo.png' />"
								alt="CityRooms Logo" width="60" height="40">
						</div>
						<span class="footer-title">CityRooms</span>
					</div>
					<p class="footer-description">Streamlining city accommodation
						management with smart allocation and swap systems.</p>
				</div>

				<div class="col-lg-3 col-md-6 mb-4">
					<h4 class="footer-heading">Product</h4>
					<ul class="footer-links">
						<li><a href="resources.html">Features</a></li>
						<li><a href="#">Pricing</a></li>
						<li><a href="#">Security</a></li>
					</ul>
				</div>

				<div class="col-lg-3 col-md-6 mb-4">
					<h4 class="footer-heading">Company</h4>
					<ul class="footer-links">
						<li><a href="about.html">About</a></li>
						<li><a href="#">Blog</a></li>
						<li><a href="#">Careers</a></li>
					</ul>
				</div>

				<div class="col-lg-3 col-md-6 mb-4">
					<h4 class="footer-heading">Support</h4>
					<ul class="footer-links">
						<li><a href="#">Help Center</a></li>
						<li><a href="contact.html">Contact</a></li>
						<li><a href="#">Terms</a></li>
					</ul>
				</div>
			</div>

			<div class="footer-bottom">
				<p>© 2025 CityRooms. All rights reserved.</p>
			</div>
		</div>
	</footer>
	<link href="https://cdn.jsdelivr.net/npm/@n8n/chat/dist/style.css"
		rel="stylesheet" />
	<script type="module">
	import { createChat } from 'https://cdn.jsdelivr.net/npm/@n8n/chat/dist/chat.bundle.es.js';

	createChat({
		webhookUrl: 'https://admin-chuda.app.n8n.cloud/webhook/8629ab66-7de6-4b68-b419-4a952713aa49/chat'
	});
</script>
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
	<!-- Added effects.js to enable interactive features on Contact page -->
	<script src="/cityroomsAllocation/js/effects.js"></script>
</body>
</html>