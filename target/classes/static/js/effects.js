// ============================================================================
// COMPREHENSIVE INTERACTIVE EFFECTS - Production Ready
// ============================================================================
// All effects are non-intrusive and work with existing HTML structure

;(() => {
  // ========== 1. PAGE LOAD FADE-IN ==========
  document.addEventListener("DOMContentLoaded", () => {
    document.body.style.opacity = "0"
    document.body.style.transition = "opacity 0.8s ease-in-out"

    setTimeout(() => {
      document.body.style.opacity = "1"
    }, 50)
  })

  // ========== 2. SMOOTH SCROLLING ==========
  document.querySelectorAll('a[href^="#"]').forEach((anchor) => {
    anchor.addEventListener("click", function (e) {
      const href = this.getAttribute("href")
      if (href === "#") return

      e.preventDefault()
      const targetElement = document.querySelector(href)

      if (targetElement) {
        targetElement.scrollIntoView({
          behavior: "smooth",
          block: "start",
        })
      }
    })
  })

  // ========== 3. NAVBAR SCROLL EFFECTS ==========
  const navbar = document.querySelector(".navbar")
  let lastScrollPosition = 0

  window.addEventListener("scroll", () => {
    const scrollPosition = window.scrollY

    // Add shadow when scrolled
    if (scrollPosition > 50) {
      navbar.style.boxShadow = "0 4px 20px rgba(0, 0, 0, 0.2)"
    } else {
      navbar.style.boxShadow = "0 2px 10px rgba(0, 0, 0, 0.1)"
    }

    // Hide/show navbar on scroll
    if (scrollPosition > lastScrollPosition && scrollPosition > 500) {
      // Scrolling down - hide
      navbar.style.transform = "translateY(-100%)"
      navbar.style.transition = "transform 0.3s ease"
    } else {
      // Scrolling up - show
      navbar.style.transform = "translateY(0)"
    }

    lastScrollPosition = scrollPosition
  })

  // ========== 4. ACTIVE SECTION INDICATOR ==========
  window.addEventListener("scroll", () => {
    const sections = document.querySelectorAll("section[id]")
    const navLinks = document.querySelectorAll(".nav-link")

    let currentSection = ""

    sections.forEach((section) => {
      const sectionTop = section.offsetTop
      const sectionHeight = section.clientHeight

      if (window.scrollY >= sectionTop - 200) {
        currentSection = section.getAttribute("id")
      }
    })

    navLinks.forEach((link) => {
      link.classList.remove("active")
      if (link.getAttribute("href") === "#" + currentSection) {
        link.classList.add("active")
        link.style.color = "#fff"
        link.style.borderBottom = "2px solid #fff"
      }
    })
  })

  // ========== 5. FADE-IN ANIMATION WITH INTERSECTIONOBSERVER ==========
  const observerOptions = {
    threshold: 0.1,
    rootMargin: "0px 0px -100px 0px",
  }

  const observer = new IntersectionObserver((entries) => {
    entries.forEach((entry) => {
      if (entry.isIntersecting) {
        entry.target.style.opacity = "1"
        entry.target.style.transform = "translateY(0)"
        observer.unobserve(entry.target)
      }
    })
  }, observerOptions)

  // Apply fade-in to feature cards, stat items, and other elements
  const fadeInElements = document.querySelectorAll(".feature-card, .stat-item, .footer-logo, section")

  fadeInElements.forEach((el) => {
    el.style.opacity = "0"
    el.style.transform = "translateY(20px)"
    el.style.transition = "opacity 0.6s ease, transform 0.6s ease"
    observer.observe(el)
  })

  // ========== 6. COUNTER ANIMATION ==========
  const counterObserver = new IntersectionObserver(
    (entries) => {
      entries.forEach((entry) => {
        if (entry.isIntersecting && !entry.target.dataset.animated) {
          const counters = entry.target.querySelectorAll(".counter")

          counters.forEach((counter) => {
            const target = Number.parseInt(counter.dataset.target)
            let current = 0
            const increment = target / 30
            const timer = setInterval(() => {
              current += increment
              if (current >= target) {
                counter.textContent = target.toLocaleString()
                clearInterval(timer)
              } else {
                counter.textContent = Math.floor(current).toLocaleString()
              }
            }, 30)
          })

          entry.target.dataset.animated = "true"
          counterObserver.unobserve(entry.target)
        }
      })
    },
    { threshold: 0.5 },
  )

  const statsContainer = document.querySelector(".stats-container")
  if (statsContainer) {
    counterObserver.observe(statsContainer)
  }

  // ========== 7. BUTTON RIPPLE EFFECT ==========
  document.querySelectorAll(".btn, button").forEach((button) => {
    button.addEventListener("click", function (e) {
      const ripple = document.createElement("span")
      const rect = this.getBoundingClientRect()
      const size = Math.max(rect.width, rect.height)
      const x = e.clientX - rect.left - size / 2
      const y = e.clientY - rect.top - size / 2

      ripple.style.width = ripple.style.height = size + "px"
      ripple.style.left = x + "px"
      ripple.style.top = y + "px"
      ripple.classList.add("ripple")

      this.appendChild(ripple)

      setTimeout(() => ripple.remove(), 600)
    })
  })

  // ========== 8. RESPONSIVE MOBILE MENU ==========
  const navbarToggler = document.querySelector(".navbar-toggler")
  const navbarCollapse = document.querySelector(".navbar-collapse")

  if (navbarToggler && navbarCollapse) {
    navbarToggler.addEventListener("click", () => {
      navbarCollapse.style.transition = "all 0.3s ease"
    })

    // Close menu on link click
    document.querySelectorAll(".nav-link").forEach((link) => {
      link.addEventListener("click", () => {
        if (navbarToggler.offsetParent !== null) {
          navbarToggler.click()
        }
      })
    })
  }

  // ========== 9. LAZY LOADING IMAGES ==========
  const images = document.querySelectorAll("img.lazy-load")

  const imageObserver = new IntersectionObserver(
    (entries, observer) => {
      entries.forEach((entry) => {
        if (entry.isIntersecting) {
          const img = entry.target
          img.style.opacity = "0"
          img.style.transition = "opacity 0.5s ease-in"

          img.addEventListener("load", () => {
            img.style.opacity = "1"
          })

          // Trigger load if image already cached
          if (img.complete) {
            img.style.opacity = "1"
          }

          observer.unobserve(img)
        }
      })
    },
    { threshold: 0.1 },
  )

  images.forEach((img) => imageObserver.observe(img))

  // ========== 10. FORM FOCUS EFFECTS ==========
  document.querySelectorAll("input, textarea, select").forEach((field) => {
    field.addEventListener("focus", function () {
      this.style.boxShadow = "0 0 0 3px rgba(81, 88, 218, 0.1)"
      this.style.borderColor = "#5158da"
      this.style.transition = "all 0.3s ease"
    })

    field.addEventListener("blur", function () {
      this.style.boxShadow = "none"
      this.style.borderColor = "#e2e8f0"
    })

    field.addEventListener("input", function () {
      if (this.value.trim()) {
        this.style.borderColor = "#5158da"
      }
    })
  })

  // ========== 11. CARD TILT EFFECT ==========
  document.querySelectorAll(".feature-card, .card").forEach((card) => {
    card.addEventListener("mousemove", function (e) {
      const rect = this.getBoundingClientRect()
      const centerX = rect.left + rect.width / 2
      const centerY = rect.top + rect.height / 2

      const angleX = (e.clientY - centerY) / 10
      const angleY = (centerX - e.clientX) / 10

      this.style.transform = `perspective(1000px) rotateX(${angleX}deg) rotateY(${angleY}deg) scale(1.02)`
      this.style.transition = "none"
    })

    card.addEventListener("mouseleave", function () {
      this.style.transform = "perspective(1000px) rotateX(0) rotateY(0) scale(1)"
      this.style.transition = "transform 0.3s ease"
    })
  })

  // ========== 12. HERO SECTION PARALLAX ==========
  const heroSection = document.querySelector(".hero-section")

  if (heroSection) {
    window.addEventListener("scroll", () => {
      const scrollPosition = window.scrollY
      const parallaxSpeed = scrollPosition * 0.5

      heroSection.style.backgroundPosition = `center ${parallaxSpeed}px`
      heroSection.style.transition = "background-position 0.1s ease"
    })
  }

  // ========== 13. TEXT REVEAL ANIMATION ==========
  document.querySelectorAll(".hero-title, .section-title, h1, h2, h3").forEach((heading) => {
    const text = heading.textContent
    heading.textContent = ""
    heading.style.opacity = "0"
    heading.style.animation = "slideInDown 0.8s ease forwards"

    let index = 0
    heading.style.opacity = "1"

    const revealInterval = setInterval(() => {
      if (index < text.length) {
        heading.textContent += text[index]
        index++
      } else {
        clearInterval(revealInterval)
      }
    }, 30)
  })

  // ========== 14. ADDITIONAL SMOOTH SCROLL LOGIC ==========
  window.addEventListener("wheel", (e) => {
    // Enhance smooth scrolling behavior
    if (!e.ctrlKey) {
      document.documentElement.style.scrollBehavior = "smooth"
    }
  })

  // Smooth scroll for hash links on page load
  window.addEventListener("load", () => {
    if (window.location.hash) {
      const target = document.querySelector(window.location.hash)
      if (target) {
        setTimeout(() => {
          target.scrollIntoView({ behavior: "smooth", block: "start" })
        }, 100)
      }
    }
  })

  // ========== CSS ANIMATIONS INJECTION ==========
  const style = document.createElement("style")
  style.textContent = `
    @keyframes slideInDown {
      from {
        opacity: 0;
        transform: translateY(-30px);
      }
      to {
        opacity: 1;
        transform: translateY(0);
      }
    }

    @keyframes fadeIn {
      from { opacity: 0; }
      to { opacity: 1; }
    }

    .ripple {
      position: absolute;
      border-radius: 50%;
      background: rgba(255, 255, 255, 0.6);
      transform: scale(0);
      animation: ripple-animation 0.6s ease-out;
      pointer-events: none;
    }

    @keyframes ripple-animation {
      to {
        transform: scale(4);
        opacity: 0;
      }
    }

    .nav-link.active {
      font-weight: 600;
      color: #fff !important;
    }

    .counter-suffix {
      font-weight: bold;
    }
  `
  document.head.appendChild(style)

  console.log("[v0] All interactive effects loaded successfully!")
})()

function sendEmail(){
	const templateParams = {
		name : document.querySelector("#name").value,
		email : document.querySelector("#email").value,
		subject : document.querySelector("#subject").value,
		message : document.querySelector("#message").value,
	}
	
	emailjs.send("service_gmtwcrb","template_o0xv85o",templateParams)
	.then(() => alert("Email sent!!").catch(() => alert("Email not sent")));
}
