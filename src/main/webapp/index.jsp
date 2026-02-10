<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>GTechnoHubb - Business Solutions</title>
    <!-- Bootstrap 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap"
        rel="stylesheet">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <style>
        :root {
            --primary-color: #3b82f6;
            /* Modern Blue */
            --primary-dark: #2563eb;
            --secondary-color: #1e3a8a;
            /* Dark Blue */
            --text-dark: #1f2937;
            --text-light: #6b7280;
            --bg-gradient: linear-gradient(135deg, #ffffff 0%, #f3f8ff 100%);
        }

        body {
            font-family: 'Poppins', sans-serif;
            overflow-x: hidden;
            background: var(--bg-gradient);
            color: var(--text-dark);
        }

        /* Top Bar */
        .top-bar {
            background-color: var(--secondary-color);
            color: white;
            font-size: 0.85rem;
            padding: 10px 0;
            font-weight: 500;
        }

        .top-bar a {
            color: white;
            text-decoration: none;
            transition: opacity 0.3s;
        }

        .top-bar a:hover {
            opacity: 0.8;
        }

        /* Navbar */
        .navbar {
            padding: 1rem 0;
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.05);
            position: sticky;
            top: 0;
            z-index: 1000;
        }

        .nav-link {
            color: var(--text-dark);
            font-weight: 500;
            margin: 0 15px;
            position: relative;
            transition: color 0.3s;
        }

        .nav-link:hover {
            color: var(--primary-color);
        }

        /* Underline effect for nav items */
        .nav-link::after {
            content: '';
            position: absolute;
            width: 0;
            height: 2px;
            bottom: 0;
            left: 50%;
            background-color: var(--primary-color);
            transition: all 0.3s;
        }

        .nav-link:hover::after {
            width: 100%;
            left: 0;
        }

        .btn-register {
            background: linear-gradient(135deg, var(--primary-color), var(--primary-dark));
            color: white;
            padding: 12px 30px;
            border-radius: 50px;
            /* Pill shape */
            font-weight: 600;
            border: none;
            box-shadow: 0 4px 15px rgba(59, 130, 246, 0.3);
            transition: all 0.3s ease;
        }

        .btn-register:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(59, 130, 246, 0.4);
            color: white;
        }

        /* Hero Section */
        .hero-section {
            /* min-height removed to fit content tightly */
            display: flex;
            align-items: center;
            padding: 10px 0 20px 0;
            position: relative;
        }

        .hero-content {
            padding-right: 20px;
            animation: fadeInLeft 0.8s ease-out;
        }

        .tagline {
            display: inline-block;
            background-color: rgba(59, 130, 246, 0.1);
            color: var(--primary-color);
            padding: 8px 16px;
            border-radius: 30px;
            font-size: 0.9rem;
            font-weight: 700;
            margin-bottom: 10px;
            letter-spacing: 1px;
            text-transform: uppercase;
        }

        .hero-title {
            font-size: 4rem;
            font-weight: 800;
            line-height: 1.1;
            color: #111;
            margin-bottom: 10px;
            background: -webkit-linear-gradient(45deg, #111, #333);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .hero-highlight {
            color: var(--primary-color);
            -webkit-text-fill-color: var(--primary-color);
            position: relative;
            display: inline-block;
        }

        /* Underline decoration for highlight */
        .hero-highlight::after {
            content: '';
            position: absolute;
            width: 100%;
            height: 15px;
            background: rgba(59, 130, 246, 0.2);
            bottom: 5px;
            left: 0;
            z-index: -1;
            transform: skewX(-15deg);
        }

        .hero-text {
            color: var(--text-light);
            font-size: 1.2rem;
            line-height: 1.8;
            margin-bottom: 15px;
            max-width: 90%;
        }

        /* Hero Image Area */
        .hero-image-wrapper {
            position: relative;
            display: flex;
            justify-content: center;
            align-items: center;
            animation: fadeInRight 1s ease-out;
        }

        .hero-img-main {
            width: 100%;
            max-width: 650px;
            /* Balanced size */
            height: auto;
            object-fit: contain;
            filter: drop-shadow(0 20px 40px rgba(0, 0, 0, 0.1));
            transition: transform 0.5s ease;
        }

        .hero-img-main:hover {
            transform: scale(1.02);
        }

        /* Animations */
        @keyframes fadeInLeft {
            from {
                opacity: 0;
                transform: translateX(-30px);
            }

            to {
                opacity: 1;
                transform: translateX(0);
            }
        }

        @keyframes fadeInRight {
            from {
                opacity: 0;
                transform: translateX(30px);
            }

            to {
                opacity: 1;
                transform: translateX(0);
            }
        }

        /* Footer */
        footer {
            background-color: white;
            padding: 25px 0;
            border-top: 1px solid #eee;
            text-align: center;
            font-size: 0.9rem;
            color: var(--text-light);
            margin-top: auto;
        }

        /* Responsive Fixes */
        @media (max-width: 991px) {
            .hero-section {
                text-align: center;
                padding-top: 40px;
            }

            .hero-content {
                padding-right: 0;
                margin-bottom: 40px;
            }

            .hero-text {
                margin: 0 auto 30px;
            }

            .hero-title {
                font-size: 2.5rem;
            }
        }
    </style>
</head>

<body>

    <!-- Top Bar -->
    <div class="top-bar">
        <div class="container d-flex justify-content-between align-items-center">
            <div>
                <i class="fas fa-map-marker-alt me-2"></i> Dollars Colony JP Nagar, Bangalore, 560078
                <span class="mx-3 opacity-50">|</span>
                <i class="fas fa-envelope me-2"></i> [gtechnohub@gmail.com]
            </div>
            <div>
                <a href="https://www.linkedin.com/company/gtechnohubb-pvt-ltd" target="_blank"
                    class="d-flex align-items-center gap-2">
                    <i class="fab fa-linkedin fa-lg"></i>
                    <span class="d-none d-sm-inline">Connect on LinkedIn</span>
                </a>
            </div>
        </div>
    </div>

    <!-- Clear Navigation -->
    <nav class="navbar navbar-expand-lg">
        <div class="container">
            <a class="navbar-brand" href="#">
                <img src="images/real_logo.jpg" alt="GTechnoHubb" height="60" class="d-inline-block align-text-top">
            </a>
            <button class="navbar-toggler border-0 shadow-none" type="button" data-bs-toggle="collapse"
                data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
                <ul class="navbar-nav align-items-center gap-2">
                    <li class="nav-item"><a class="nav-link" href="#" onclick="window.location.reload()">Home</a></li>
                    <li class="nav-item"><a class="nav-link" href="#" onclick="showInfo('about')">About Us</a></li>
                    <li class="nav-item"><a class="nav-link" href="#" onclick="showInfo('services')">Services</a></li>
                    <li class="nav-item"><a class="nav-link" href="#" onclick="showInfo('careers')">Careers</a></li>
                    <li class="nav-item"><a class="nav-link" href="#" onclick="showInfo('contact')">Contact</a></li>
                    <li class="nav-item ms-lg-3">
                        <a href="login.jsp" class="btn-register text-decoration-none shadow-sm">
                            Login / Register <i class="fas fa-arrow-right ms-2 small"></i>
                        </a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <!-- Main Hero Section -->
    <section class="hero-section">
        <div class="container">
            <div class="row align-items-center">
                <!-- Text Content -->
                <div class="col-lg-6 hero-content">
                    <span class="tagline">GTechnoHubb Solutions</span>
                    <h1 class="hero-title">
                        GTechnohubb is a Global IT <br>
                        <span class="hero-highlight">Software Development Company</span>
                    </h1>
                    <p class="hero-text">
                        We are a global IT consulting and software development company delivering smart solutions in AI,
                        Robotics, and modern technologies helping businesses grow, innovate, and succeed with ease.
                    </p>

                    <div class="d-flex gap-3 pt-2">
                        <a href="login.jsp" class="btn btn-primary btn-lg px-5 rounded-pill fw-bold shadow-lg">Get
                            Started</a>
                        <a href="#" class="btn btn-outline-primary btn-lg px-5 rounded-pill fw-bold"
                            onclick="showInfo('learnMore')">Learn More</a>
                    </div>
                </div>

                <!-- Hero Image -->
                <div class="col-lg-6">
                    <div class="hero-image-wrapper">
                        <!-- Using the user's requested logo image -->
                        <img src="images/hero_logo.jpg" alt="GTechnoHubb Excellence" class="hero-img-main">
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Footer -->
    <footer>
        <div class="container">
            <div class="d-flex justify-content-center align-items-center gap-2 mb-2">
                <img src="images/real_logo.jpg" alt="Logo" height="30" style="opacity: 0.8;">
                <span class="fw-bold text-dark">GTechnoHubb</span>
            </div>
            <p class="mb-0">&copy; 2026 GTechnoHubb Solutions Pvt Ltd. All Rights Reserved.</p>
        </div>
    </footer>

    <!-- Dynamic Content Modal -->
    <div class="modal fade" id="infoModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered modal-lg">
            <div class="modal-content border-0 shadow-lg">
                <div class="modal-header border-0 bg-light">
                    <h5 class="modal-title fw-bold text-primary" id="modalTitle"></h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body p-4" id="modalBody">
                    <!-- Content will be injected here -->
                </div>
                <div class="modal-footer border-0">
                    <button type="button" class="btn btn-secondary rounded-pill px-4"
                        data-bs-dismiss="modal">Close</button>
                    <a href="login.jsp" class="btn btn-primary rounded-pill px-4">Login to Portal</a>
                </div>
            </div>
        </div>
    </div>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

    <script>
        // Company Data Object
        const companyData = {
            about: {
                title: "About GTechnoHubb",
                content: `
                    <div class="text-center mb-4">
                        <img src="images/real_logo.jpg" height="80" class="mb-3">
                        <h4 class="fw-bold">GTechnoHubb Solutions Private Limited</h4>
                    </div>
                    <p>Incorporated on May 17, 2024, <strong>GTechnoHubb Solutions</strong> is a premier global IT consulting and software development company based in Bangalore, the Silicon Valley of India.</p>
                    <p>We specialize in delivering smart, scalable solutions in <strong>Artificial Intelligence, Robotics, and Digital Transformation</strong>. Our mission is to help organizations achieve their business objectives through innovative technology and ethical practices.</p>
                    <div class="alert alert-light border mt-3">
                        <strong>Core Values:</strong> Integrity, Teamwork, and Excellence.
                    </div>
                `
            },
            services: {
                title: "Our Services",
                content: `
                    <div class="row g-3">
                        <div class="col-md-6">
                            <div class="p-3 border rounded bg-light h-100">
                                <h6 class="fw-bold text-primary"><i class="fas fa-code me-2"></i>Application Development</h6>
                                <p class="small text-muted mb-0">Custom software solutions tailored to your business needs.</p>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <div class="p-3 border rounded bg-light h-100">
                                <h6 class="fw-bold text-primary"><i class="fas fa-brain me-2"></i>Artificial Intelligence</h6>
                                <p class="small text-muted mb-0">Simulation of human intelligence processes by machines.</p>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <div class="p-3 border rounded bg-light h-100">
                                <h6 class="fw-bold text-primary"><i class="fas fa-cloud me-2"></i>Cloud Services</h6>
                                <p class="small text-muted mb-0">Analytics, Mobility, and Security solutions on the cloud.</p>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <div class="p-3 border rounded bg-light h-100">
                                <h6 class="fw-bold text-primary"><i class="fas fa-shield-alt me-2"></i>Cyber Security</h6>
                                <p class="small text-muted mb-0">Protecting your systems, networks, and programs from digital attacks.</p>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <div class="p-3 border rounded bg-light h-100">
                                <h6 class="fw-bold text-primary"><i class="fas fa-chart-line me-2"></i>Data Analytics</h6>
                                <p class="small text-muted mb-0">Turning raw data into actionable insights.</p>
                            </div>
                        </div>
                         <div class="col-md-6">
                            <div class="p-3 border rounded bg-light h-100">
                                <h6 class="fw-bold text-primary"><i class="fas fa-vial me-2"></i>Testing Services</h6>
                                <p class="small text-muted mb-0">Ensuring highest quality and performance of your software.</p>
                            </div>
                        </div>
                    </div>
                `
            },
            careers: {
                title: "Careers at GTechnoHubb",
                content: `
                    <div class="text-center">
                        <i class="fas fa-users fa-3x text-primary mb-3"></i>
                        <h5>Join Our Team!</h5>
                        <p>We are always looking for talented individuals to join our growing family. If you are passionate about <strong>AI, Coding, or Data Science</strong>, we want to hear from you.</p>
                        <hr>
                        <p class="mb-1"><strong>Current Openings:</strong></p>
                        <ul class="list-unstyled">
                            <li><i class="fas fa-check text-success me-2"></i>Java Full Stack Developer</li>
                            <li><i class="fas fa-check text-success me-2"></i>AI/ML Engineer</li>
                            <li><i class="fas fa-check text-success me-2"></i>Business Analyst</li>
                        </ul>
                        <a href="https://www.linkedin.com/company/gtechnohubb-pvt-ltd/jobs/" target="_blank" class="btn btn-outline-primary btn-sm mt-2">View Jobs on LinkedIn</a>
                    </div>
                `
            },
            contact: {
                title: "Contact Us",
                content: `
                    <div class="row">
                        <div class="col-md-6 border-end">
                            <h6 class="fw-bold">Head Office</h6>
                            <p class="mb-1"><i class="fas fa-building me-2 text-muted"></i>WeWork Embassy TechVillage</p>
                            <p class="mb-1"><i class="fas fa-map-pin me-2 text-muted"></i>Bellandur, Bangalore, Karnataka, 560103</p>
                             <p><i class="fas fa-map-marker-alt me-2 text-muted"></i>Dollars Colony JP Nagar, Bangalore, 560078</p>
                        </div>
                        <div class="col-md-6">
                            <h6 class="fw-bold">Get in Touch</h6>
                            <p class="mb-1"><i class="fas fa-envelope me-2 text-muted"></i>[email protected]</p>
                            <p class="mb-3"><i class="fab fa-linkedin me-2 text-muted"></i>GTechnoHubb Pvt Ltd</p>
                             <div class="d-grid">
                                <a href="mailto:[email protected]" class="btn btn-primary btn-sm">Send Email</a>
                             </div>
                        </div>
                    </div>
                `
            },
            learnMore: {
                title: "Why Partner with GTechnoHubb?",
                content: `
                    <div class="text-center mb-4">
                        <i class="fas fa-rocket fa-3x text-primary mb-3"></i>
                        <h4 class="fw-bold">Innovation Meets Execution</h4>
                    </div>
                    <p class="lead text-center text-muted fs-6">We bridge the gap between complex technology and real-world business results.</p>
                    <div class="row mt-4">
                        <div class="col-md-6 mb-3">
                            <div class="d-flex align-items-start">
                                <i class="fas fa-check-circle text-success mt-1 me-2"></i>
                                <div><strong>Global Expertise:</strong> Delivering world-class IT solutions from Bangalore to the world.</div>
                            </div>
                        </div>
                        <div class="col-md-6 mb-3">
                            <div class="d-flex align-items-start">
                                <i class="fas fa-check-circle text-success mt-1 me-2"></i>
                                <div><strong>Client-Centric:</strong> We view ourselves as partners in your growth, not just vendors.</div>
                            </div>
                        </div>
                        <div class="col-md-6 mb-3">
                            <div class="d-flex align-items-start">
                                <i class="fas fa-check-circle text-success mt-1 me-2"></i>
                                <div><strong>Future-Ready:</strong> Specializing in emerging tech like AI, ML, and Robotics.</div>
                            </div>
                        </div>
                         <div class="col-md-6 mb-3">
                            <div class="d-flex align-items-start">
                                <i class="fas fa-check-circle text-success mt-1 me-2"></i>
                                <div><strong>Agile Methodology:</strong> Fast, iterative, and transparent development cycles.</div>
                            </div>
                        </div>
                    </div>
                    <div class="alert alert-info border-0 bg-info bg-opacity-10 mt-2">
                        <small><i class="fas fa-lightbulb me-2"></i> Our motto is to empower businesses with tools that drive efficiency and profitability.</small>
                    </div>
                `
            }
        };

        function showInfo(type) {
            const data = companyData[type];
            if (data) {
                document.getElementById('modalTitle').innerText = data.title;
                document.getElementById('modalBody').innerHTML = data.content;
                var myModal = new bootstrap.Modal(document.getElementById('infoModal'));
                myModal.show();
            }
        }
    </script>
</body>

</html>