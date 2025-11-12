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
/* Disable hover effects ONLY on the sign-in card */
.hero-section .card,
.hero-section .card:hover {
    transform: none !important;
    box-shadow: none !important;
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
    <!-- Sign In Section -->
    <section class="hero-section">
        <div class="container">
            <div class="row justify-content-center">
                <div class="col-lg-5 col-md-7">
                    <div class="card shadow-lg">
                        <div class="card-body p-5">
                            <div class="text-center mb-4">
                                <h2 class="fw-bold mb-2">Welcome Back</h2>
                                <p class="text-muted">Sign in to your account</p>
                            </div>
                            
                            <form id="signinForm">
                                <div class="mb-3">
                                    <label for="email" class="form-label">Email address</label>
                                    <input type="email" class="form-control" id="email" placeholder="your@email.com" required>
                                </div>
                                
                                <div class="mb-3">
                                    <label for="password" class="form-label">Password</label>
                                    <input type="password" class="form-control" id="password" placeholder="Enter your password" required>
                                </div>
                                
                                <div class="mb-3 form-check">
                                    <input type="checkbox" class="form-check-input" id="remember">
                                    <label class="form-check-label" for="remember">Remember me</label>
                                </div>
                                
                                <button type="submit" class="btn btn-primary w-100 mb-3">Sign In</button>
                                
                                <div class="text-center">
                                    <a href="#" class="text-decoration-none">Forgot password?</a>
                                </div>
                                
                                <hr class="my-4">
                                
                                <div class="text-center">
                                    <p class="text-muted mb-0">Don't have an account? <a href="${pageContext.request.contextPath}/menu/get-in-touch" class="text-decoration-none">Sign up</a></p>
                                </div>
                            </form>
                        </div>
                    </div>
                </div>
            </div>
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
                    <p class="footer-description">
                        Streamlining city accommodation management with smart allocation and swap systems.
                    </p>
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
    <link href="https://cdn.jsdelivr.net/npm/@n8n/chat/dist/style.css" rel="stylesheet" />
<script type="module">
	import { createChat } from 'https://cdn.jsdelivr.net/npm/@n8n/chat/dist/chat.bundle.es.js';

	createChat({
		webhookUrl: 'https://admin-chuda.app.n8n.cloud/webhook/8629ab66-7de6-4b68-b419-4a952713aa49/chat'
	});
</script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="effects.js"></script>
    
    	<script src="/cityroomsAllocation/js/effects.js"></script>
</body>
</html>