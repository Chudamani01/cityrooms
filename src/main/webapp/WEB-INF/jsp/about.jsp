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
.team-card {
	transition: all 0.3s ease;
	border-radius: 15px;
	overflow: hidden;
}

.team-card:hover {
	transform: translateY(-10px) scale(1.03);
	box-shadow: 0 15px 35px rgba(0, 0, 0, 0.25);
}

.team-avatar {
	transition: transform 0.3s ease;
}

.team-card:hover .team-avatar {
	transform: scale(1.15);
}
</style>

</head>
<body>
<!-- Navigation -->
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
	<section class="hero-section text-center text-white"
		style="background: linear-gradient(180deg, #f8f9fa, #dfe6e9);">
		<div class="container py-5 mt-5">
			<h1 style="color: black;" class="display-4 fw-bold mb-3">About
				CityRooms</h1>
			<p style="color: black;" class="lead mb-4">Making City Living
				Smarter, Simpler, and More Connected</p>
		</div>
	</section>

	<!-- Mission Section -->
	<section class="py-5">
		<div class="container text-center">
			<div class="row justify-content-center mb-5">
				<div class="col-lg-8">
					<h2 class="fw-bold mb-3">Our Mission</h2>
					<p class="lead text-muted">CityRooms aims to transform how
						students and professionals find, manage, and swap their
						accommodation in city hostels and apartments. We make the room
						allocation process simple, transparent, and fair — while
						empowering users with flexibility through our Room Swap System.</p>
				</div>
			</div>
		</div>
	</section>

	<!-- Features Section -->
	<section class="py-5 bg-light">
		<div class="container text-center">
			<h2 class="display-6 fw-bold mb-4">What Makes Us Unique</h2>
			<div class="row g-4">
				<div class="col-md-4">
					<div class="card border-0 shadow-sm h-100">
						<div class="card-body p-4">
							<i class="fas fa-robot fa-3x text-primary mb-3"></i>
							<h5 class="fw-semibold mb-2">AI-Powered Allocation</h5>
							<p class="text-muted">Intelligent matching ensures efficient
								and fair room allocation based on user preferences.</p>
						</div>
					</div>
				</div>
				<div class="col-md-4">
					<div class="card border-0 shadow-sm h-100">
						<div class="card-body p-4">
							<i class="fas fa-sync fa-3x text-success mb-3"></i>
							<h5 class="fw-semibold mb-2">Seamless Room Swaps</h5>
							<p class="text-muted">Residents can easily request and
								approve swaps, reducing administrative effort and increasing
								satisfaction.</p>
						</div>
					</div>
				</div>
				<div class="col-md-4">
					<div class="card border-0 shadow-sm h-100">
						<div class="card-body p-4">
							<i class="fas fa-lock fa-3x text-warning mb-3"></i>
							<h5 class="fw-semibold mb-2">Safe & Transparent</h5>
							<p class="text-muted">Data security and verification systems
								ensure trusted transactions between users and admins.</p>
						</div>
					</div>
				</div>
			</div>
		</div>
	</section>

	<!-- Team Section -->
	<section class="py-5">
		<div class="container-fluid px-lg-5 px-3 text-center">
			<h2 class="display-6 fw-bold mb-4">Meet Our Team</h2>
			<p class="text-muted mb-5">A passionate group of innovators
				dedicated to redefining student and city accommodation experiences.
			</p>

			<div class="row justify-content-center gx-2 gy-4">
				<div class="row g-4 justify-content-center">
					<div class="col-md-2">
						<div class="card shadow-sm h-100 text-center">
							<div class="card-body p-4">
								<div
									class="team-avatar mx-auto mb-3 bg-primary text-white rounded-circle d-flex align-items-center justify-content-center"
									style="width: 70px; height: 70px; font-weight: 600;">BC</div>
								<h5 class="mb-1">Bikash Chhatria</h5>
								<p class="text-primary mb-0">Project Lead</p>
								<p class="text-muted small">Overseeing system architecture
									and development</p>

							</div>
						</div>
					</div>
					<div class="col-md-2">
						<div class="card shadow-sm h-100 text-center">
							<div class="card-body p-4">
								<div
									class="team-avatar mx-auto mb-3 bg-success text-white rounded-circle d-flex align-items-center justify-content-center"
									style="width: 70px; height: 70px; font-weight: 600;">CS</div>
								<h5 class="mb-1">Chudamani Sunani</h5>
								<p class="text-primary mb-0">UI/UX Designer</p>
								<p class="text-muted small">Creating beautiful and intuitive
									interfaces</p>

							</div>
						</div>
					</div>
					<div class="col-md-2">
						<div class="card shadow-sm h-100 text-center">
							<div class="card-body p-4">
								<div
									class="team-avatar mx-auto mb-3 bg-info text-white rounded-circle d-flex align-items-center justify-content-center"
									style="width: 70px; height: 70px; font-weight: 600;">PB</div>
								<h5 class="mb-1">Prakash Biswal</h5>
								<p class="text-primary mb-0">Backend Developer</p>
								<p class="text-muted small">Building robust server
									infrastructure</p>

							</div>
						</div>
					</div>
					<div class="col-md-2">
						<div class="card shadow-sm h-100 text-center">
							<div class="card-body p-4">
								<div
									class="team-avatar mx-auto mb-3 bg-warning text-white rounded-circle d-flex align-items-center justify-content-center"
									style="width: 70px; height: 70px; font-weight: 600;">AS</div>
								<h5 class="mb-1">Ajay Sabar</h5>
								<p class="text-primary mb-0">Frontend Developer</p>
								<p class="text-muted small">Implementing responsive web
									experiences</p>

							</div>
						</div>
					</div>
					<div class="col-md-2">
						<div class="card shadow-sm h-100 text-center">
							<div class="card-body p-4">
								<div
									class="team-avatar mx-auto mb-3 bg-warning text-white rounded-circle d-flex align-items-center justify-content-center"
									style="width: 70px; height: 70px; font-weight: 600;">AS</div>
								<h5 class="mb-1">Damadar tudu</h5>
								<p class="text-primary mb-0">Debugger</p>
								<p class="text-muted small">Find and fix errors in a program
									by allowing them to run the code and inspect its state at
									various points</p>
							</div>
						</div>
					</div>
				</div>
			</div>
		</div>
	</section>

	<!-- Vision Section -->
	<section class="py-5 bg-light text-center">
		<div class="container">
			<h2 class="fw-bold mb-3">Our Vision</h2>
			<p class="lead text-muted mb-4">To become the leading smart
				accommodation platform connecting students, professionals, and
				administrators across cities — simplifying life and fostering
				community.</p>
			<a href="${pageContext.request.contextPath}/menu/contact" class="btn btn-primary btn-lg"> <i
				class="fas fa-envelope me-2"></i>Get in Touch
			</a>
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
						<li><a href="#features">Features</a></li>
						<li><a href="#">Pricing</a></li>
						<li><a href="#">Security</a></li>
					</ul>
				</div>

				<div class="col-lg-3 col-md-6 mb-4">
					<h4 class="footer-heading">Company</h4>
					<ul class="footer-links">
						<li><a href="#about">About</a></li>
						<li><a href="#">Blog</a></li>
						<li><a href="#">Careers</a></li>
					</ul>
				</div>

				<div class="col-lg-3 col-md-6 mb-4">
					<h4 class="footer-heading">Support</h4>
					<ul class="footer-links">
						<li><a href="#">Help Center</a></li>
						<li><a href="#contact">Contact</a></li>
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
	<!-- Added effects.js to enable interactive features on About page -->
	<script src="/cityroomsAllocation/js/effects.js"></script>
	
</body>
</html>