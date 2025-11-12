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
/* Remove hover only for the swap form card */
#swap-page .card,
#swap-page .card:hover {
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
    <!-- Hero Section -->
    <section class="hero-section text-center text-white" style="background: linear-gradient(180deg, #f8f9fa, #dfe6e9);">
        <div class="container py-5 mt-5">
            <h1 style="color: black;" class="display-4 fw-bold mb-3">Room Swap System</h1>
            <p style="color: black;" class="lead mb-4">Easily request and manage room swaps with fellow residents</p>
        </div>
    </section>

    <!-- Swap Information Section -->
    <section class="py-5">
        <div class="container text-center">
            <div class="row justify-content-center mb-5">
                <div class="col-lg-8">
                    <h2 class="fw-bold mb-3">How Room Swapping Works</h2>
                    <p class="lead text-muted">
                        The CityRooms Swap System allows residents to exchange rooms smoothly based on mutual agreement and admin approval. You can request a swap, check matching requests, and finalize your move once confirmed.
                    </p>
                </div>
            </div>

            <div class="row g-4">
                <div class="col-md-4">
                    <div class="card border-0 shadow-sm h-100">
                        <div class="card-body text-center p-4">
                            <i class="fas fa-user-plus fa-3x text-primary mb-3"></i>
                            <h5 class="card-title mb-2">1. Submit a Swap Request</h5>
                            <p class="text-muted">Choose the room you’d like to swap and provide your preferences (floor, roommate type, etc.).</p>
                        </div>
                    </div>
                </div>

                <div class="col-md-4">
                    <div class="card border-0 shadow-sm h-100">
                        <div class="card-body text-center p-4">
                            <i class="fas fa-exchange-alt fa-3x text-primary mb-3"></i>
                            <h5 class="card-title mb-2">2. Find a Match</h5>
                            <p class="text-muted">Our system will match your request with available residents looking for compatible swaps.</p>
                        </div>
                    </div>
                </div>

                <div class="col-md-4">
                    <div class="card border-0 shadow-sm h-100">
                        <div class="card-body text-center p-4">
                            <i class="fas fa-check-circle fa-3x text-primary mb-3"></i>
                            <h5 class="card-title mb-2">3. Get Approval & Move</h5>
                            <p class="text-muted">Once both parties and the admin approve, your swap will be processed officially.</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Swap Request Form -->
    <section id="swap-page" class="py-5 bg-light">
        <div class="container">
            <div class="text-center mb-5">
                <h2 class="display-6 fw-bold">Request a Room Swap</h2>
                <p class="text-muted">Fill in the form below to submit your swap request</p>
            </div>

            <div class="row justify-content-center">
                <div class="col-lg-8">
                    <form class="card shadow p-4 border-0">
                        <div class="mb-3">
                            <label for="currentRoom" class="form-label fw-semibold">Your Current Room Number</label>
                            <input type="text" id="currentRoom" class="form-control" placeholder="E.g. Block A - 201" required>
                        </div>

                        <div class="mb-3">
                            <label for="preferredRoom" class="form-label fw-semibold">Preferred Room / Block</label>
                            <input type="text" id="preferredRoom" class="form-control" placeholder="E.g. Block B - 105">
                        </div>

                        <div class="mb-3">
                            <label for="reason" class="form-label fw-semibold">Reason for Swap</label>
                            <textarea id="reason" class="form-control" rows="3" placeholder="E.g. Closer to friends or quieter environment" required></textarea>
                        </div>

                        <div class="mb-3">
                            <label for="contact" class="form-label fw-semibold">Contact Number</label>
                            <input type="tel" id="contact" class="form-control" placeholder="Enter your phone number" required>
                        </div>

                        <button type="submit" class="btn btn-primary btn-lg w-100 mt-3">
                            <i class="fas fa-paper-plane me-2"></i> Submit Swap Request
                        </button>
                    </form>
                </div>
            </div>
        </div>
    </section>

    <!-- Swap Tips Section -->
    <section class="py-5">
        <div class="container text-center">
            <h3 class="fw-bold mb-4">Tips for a Successful Swap</h3>
            <div class="row g-4">
                <div class="col-md-4">
                    <div class="card border-0 shadow-sm h-100">
                        <div class="p-4 border rounded shadow-sm h-100">
                            <i class="fas fa-handshake fa-2x text-success mb-3"></i>
                            <h5>Be Clear & Honest</h5>
                            <p class="text-muted">Provide accurate details about your current room and preferences.</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card border-0 shadow-sm h-100">
                        <div class="p-4 border rounded shadow-sm h-100">
                            <i class="fas fa-comments fa-2x text-info mb-3"></i>
                            <h5>Communicate Politely</h5>
                            <p class="text-muted">Engage respectfully with potential swap partners and respond quickly.</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card border-0 shadow-sm h-100">
                        <div class="p-4 border rounded shadow-sm h-100">
                            <i class="fas fa-shield-alt fa-2x text-warning mb-3"></i>
                            <h5>Wait for Approval</h5>
                            <p class="text-muted">Your swap will be confirmed only after admin verification and system approval.</p>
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
    <!-- Scripts -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <!-- Added effects.js to enable interactive features on Swap page -->
	<script src="/cityroomsAllocation/js/effects.js"></script>
</body>
</html>