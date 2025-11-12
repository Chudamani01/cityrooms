<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
   <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
   
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>CityRoom Allocation - Smart Room Management System</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">


   
    <!-- Lucide Icons -->
    <script src="https://unpkg.com/lucide@latest"></script>
</head>
<body>
   <!-- Top Banner
    <div class="top-banner">
        <span>🎉 New Feature: Automated Room Swapping Available Now! </span>
        <a href="#features">Learn More →</a>
    </div> -->
    <!-- Navigation -->
    <nav class="navbar navbar-expand-lg navbar-dark fixed-top">
        <div class="container">
            <a class="navbar-brand fw-bold" href="${pageContext.request.contextPath}/menu/homepage">
            <img src="<c:url value='/Assets/city_logo.png' />" 
                 Logo" width="70" height="40">CityRooms</a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/menu/about">About Us</a></li>
                    <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/menu/swap">Swap System</a></li>
                    <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/menu/contact">Contact Us</a></li>
                </ul>
                <div class="d-flex gap-2 ms-3">
                    <!-- <a href="get-in-touch.html" class="btn btn-outline-light">Get in touch</a> -->
                    <a href="${pageContext.request.contextPath}/menu/signin" class="btn btn-light">Sign In</a>
                </div>
            </div>
        </div>
    </nav>

   <!-- Hero Section -->
    <section class="hero-section">
        <div class="container">
            <div class="row align-items-center">
                <div class="col-lg-6 mb-4 mb-lg-0">
                    <h1 class="hero-title">
                        City Room <span class="highlight">Allocation</span> and <span class="highlight">Swap System</span>
                    </h1>
                    <p class="hero-description">
                        Efficiently manage city accommodation allocation, track occupancy in real-time, 
                        and enable seamless room swapping for residents—all in one intuitive platform.
                    </p>
                    <a href="${pageContext.request.contextPath}/menu/swap"><button class="btn hero-btn">Apply for allocation</button></a>

                    <!-- Stats -->
                    <div class="stats-container">
                        <div class="row">
                            <div class="col-4">
                                <div class="stat-item">
                                    <div class="stat-number">
                                        <i data-lucide="arrow-up-right" width="20" height="20" color="#22c55e"></i>
                                        <span class="counter" data-target="50">0</span><span class="counter-suffix">+</span>
                                    </div>
                                    <p class="stat-label">Cities Managed</p>
                                </div>
                            </div>
                            <div class="col-4">
                                <div class="stat-item">
                                    <div class="stat-number">
                                        <i data-lucide="arrow-up-right" width="20" height="20" color="#22c55e"></i>
                                        <span class="counter" data-target="200000">0</span><span class="counter-suffix">+</span>
                                    </div>
                                    <p class="stat-label">Active Residents</p>
                                </div>
                            </div>
                            <div class="col-4">
                                <div class="stat-item">
                                    <div class="stat-number">
                                        <i data-lucide="arrow-up-right" width="20" height="20" color="#22c55e"></i>
                                        <span class="counter" data-target="2000000">0</span><span class="counter-suffix">+</span>
                                    </div>
                                    <p class="stat-label">Allocations Processed</p>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="col-lg-6">
                    <div class="dashboard-mockup">
                        <div class="mockup-wrapper">
                            <img src="/src/assets/dashboard-mockup.png" alt="City Room Allocation Dashboard" class="img-fluid lazy-load">
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Features Section -->
    <section id="features" class="features-section">
        <div class="container">
            <h2 class="section-title">Powerful Features for City Management</h2>
            <p class="section-subtitle">Everything you need to manage city accommodation efficiently</p>

            <div class="row g-4">
                <div class="col-lg-4 col-md-6">
                    <div class="feature-card h-100 fade-in-up">
                    <div class="feature-icon primary mb-3">
                        <i class="fa-solid fa-people-group"></i>
                    </div>
                    <h5 class="fw-bold mb-3">Bulk Allocation</h5>
                    <p class="text-muted">
                        Assign hundreds of residents to rooms in minutes with intelligent bulk allocation algorithms.
                    </p>
                </div>

                </div>

                <div class="col-lg-4 col-md-6">
                    <div class="feature-card h-100 fade-in-up" style="animation-delay: 0.1s;">
                        <div class="feature-icon secondary mb-3">
                            <i class="fa-solid fa-right-left"></i>
                         </div>
                            <h5 class="fw-bold mb-3">Easy Room Swapping</h5>
                            <p class="text-muted">
                            Enable residents to request and approve room swaps with automatic validation.
                            </p>
                        </div>

                </div>

                <div class="col-lg-4 col-md-6">
                <div class="feature-card h-100 fade-in-up" style="animation-delay: 0.2s;">
                    <div class="feature-icon accent mb-3">
                        <i class="fa-solid fa-chart-line"></i>
                    </div>
                    <h5 class="fw-bold mb-3">Real-time Analytics</h5>
                    <p class="text-muted">
                        Track occupancy rates, availability, and utilization with comprehensive real-time dashboards.
                    </p>
                </div>
            </div>

            <!-- Feature 4 -->
            <div class="col-lg-4 col-md-6">
                <div class="feature-card h-100 fade-in-up" style="animation-delay: 0.3s;">
                    <div class="feature-icon green mb-3">
                        <i class="fa-solid fa-building"></i>
                    </div>
                    <h5 class="fw-bold mb-3">Multi-Building Support</h5>
                    <p class="text-muted">
                        Manage multiple buildings, blocks, and floors across different city locations seamlessly.
                    </p>
                </div>
            </div>

            <!-- Feature 5 -->
            <div class="col-lg-4 col-md-6">
                <div class="feature-card h-100 fade-in-up" style="animation-delay: 0.4s;">
                    <div class="feature-icon orange mb-3">
                        <i class="fa-solid fa-shield-halved"></i>
                    </div>
                    <h5 class="fw-bold mb-3">Secure & Compliant</h5>
                    <p class="text-muted">
                        Enterprise-grade security with role-based access control and complete audit trails.
                    </p>
                </div>
            </div>

            <!-- Feature 6 -->
            <div class="col-lg-4 col-md-6">
                <div class="feature-card h-100 fade-in-up" style="animation-delay: 0.5s;">
                    <div class="feature-icon purple mb-3">
                        <i class="fa-solid fa-gears"></i>
                    </div>
                    <h5 class="fw-bold mb-3">Automated Workflows</h5>
                    <p class="text-muted">
                        Save time with automated notifications, approvals, and allocation processes.
                    </p>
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
 <script src="${pageContext.request.contextPath}/js/effects.js"></script>
 
<script type="module">
	import { createChat } from 'https://cdn.jsdelivr.net/npm/@n8n/chat/dist/chat.bundle.es.js';

	createChat({
		webhookUrl: 'https://admin-chuda.app.n8n.cloud/webhook/8629ab66-7de6-4b68-b419-4a952713aa49/chat'
	});
</script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.bundle.min.js" integrity="sha384-MrcW6ZMFYlzcLA8Nl+NtUVF0sA7MsXsP1UyJoMp4YLEuNSfAP+JcXn/tWtIaxVXM" crossorigin="anonymous"></script>



</body>
</html>