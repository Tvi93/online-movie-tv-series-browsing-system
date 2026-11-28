<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="ISO-8859-1">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>About Us | Movie Hub</title>
        <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@300;400;700&display=swap" rel="stylesheet">
        <style>
            /* General Reset */
            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
            }

            body {
                font-family: 'Roboto', sans-serif;
                /* Dark background with a subtle gradient */
                background: linear-gradient(to bottom, #000, #141414);
                color: #fff;
                display: flex;
                flex-direction: column;
                min-height: 100vh;
            }

            /* Navigation */
            header {
                background-color: rgba(0, 0, 0, 0.9);
                padding: 15px 50px;
                position: fixed;
                width: 100%;
                top: 0;
                z-index: 1000;
                display: flex;
                justify-content: space-between;
                align-items: center;
                border-bottom: 1px solid #333;
            }

            .logo {
                color: #e50914;
                font-size: 30px;
                font-weight: bold;
                text-transform: uppercase;
                letter-spacing: 2px;
            }

            nav ul {
                display: flex;
                list-style: none;
                gap: 25px;
            }

            nav ul li a {
                color: #ccc;
                text-decoration: none;
                font-weight: 500;
                transition: color 0.3s;
            }

            nav ul li a:hover {
                color: #fff;
            }

            .auth-buttons a {
                padding: 8px 20px;
                border-radius: 4px;
                text-decoration: none;
                font-weight: bold;
                margin-left: 10px;
            }

            .btn-register {
                background-color: #e50914;
                color: white;
            }

            .btn-login {
                background-color: transparent;
                color: white;
                border: 1px solid white;
            }

            /* Hero Section */
            .hero {
                height: 60vh;
                background: linear-gradient(rgba(0, 0, 0, 0.5), rgba(0, 0, 0, 0.9)), url('https://assets.nflxext.com/ffe/siteui/vlv3/f841d4c7-10e1-40af-bcae-07a3f8dc141a/f6d7434e-d6de-4185-a6d4-c77a2d08737b/US-en-20220502-popsignuptwoweeks-perspective_alpha_website_medium.jpg');
                background-size: cover;
                background-position: center;
                display: flex;
                align-items: center;
                justify-content: center;
                text-align: center;
                margin-top: 60px;
            }

            .hero h1 {
                font-size: 3.5rem;
                margin-bottom: 20px;
                font-weight: 700;
            }

            .hero p {
                font-size: 1.2rem;
                max-width: 700px;
                margin: 0 auto;
                color: #ccc;
            }

            /* Content Section */
            .container {
                max-width: 1200px;
                margin: 0 auto;
                padding: 80px 20px;
            }

            .section {
                margin-bottom: 80px;
            }

            .section-title {
                text-align: center;
                font-size: 2.5rem;
                margin-bottom: 40px;
                color: #e50914;
            }

            .grid {
                display: grid;
                grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
                gap: 40px;
            }

            .card {
                background: rgba(255, 255, 255, 0.05);
                /* Very subtle glass effect */
                padding: 40px;
                border-radius: 12px;
                text-align: center;
                transition: transform 0.3s ease;
                border: 1px solid rgba(255, 255, 255, 0.1);
            }

            .card:hover {
                transform: translateY(-10px);
                background: rgba(255, 255, 255, 0.1);
            }

            .card h3 {
                font-size: 1.5rem;
                margin-bottom: 15px;
                color: #fff;
            }

            .card p {
                color: #aaa;
                line-height: 1.6;
            }

            .card-icon {
                font-size: 3rem;
                margin-bottom: 20px;
                color: #e50914;
            }

            /* Footer */
            footer {
                padding: 40px 50px;
                background-color: #000;
                text-align: center;
                color: #757575;
                border-top: 1px solid #333;
                margin-top: auto;
            }

            .footer-links {
                margin-bottom: 20px;
            }

            .footer-links a {
                color: #757575;
                text-decoration: none;
                margin: 0 15px;
                font-size: 14px;
                transition: color 0.3s;
            }

            .footer-links a:hover {
                color: #fff;
            }

            /* Responsive */
            @media (max-width: 768px) {
                header {
                    padding: 15px 20px;
                }

                nav ul {
                    display: none;
                }

                .hero h1 {
                    font-size: 2.5rem;
                }
            }
        </style>
    </head>

    <body>

        <header>
            <div class="logo">MOVIE HUB</div>
            <nav>
                <ul>
                    <li><a href="home.jsp">Home</a></li>
                    <li><a href="add-items-form.jsp">TV Shows</a></li>
                    <li><a href="paymentinsert.jsp">Payments</a></li>
                    <li><a href="InqInsert.jsp">Inquiry</a></li>
                </ul>
            </nav>
            <div class="auth-buttons">
                <a href="login.jsp" class="btn-login">Log In</a>
                <a href="customerinsert.jsp" class="btn-register">Register</a>
            </div>
        </header>

        <div class="hero">
            <div>
                <h1>We Are Movie Hub</h1>
                <p>Your ultimate destination for endless entertainment. We bring the world of cinema directly to your
                    screen.</p>
            </div>
        </div>

        <div class="container">

            <div class="section">
                <h2 class="section-title">Our Mission</h2>
                <div class="card" style="max-width: 800px; margin: 0 auto; text-align: left;">
                    <p style="font-size: 1.1rem; color: #ddd;">
                        At Movie Hub, our mission is simple: to make premium entertainment accessible to everyone,
                        everywhere.
                        We believe in the power of stories to connect people, inspire emotion, and provoke thought.
                        Whether you're a fan of blockbuster action, indie dramas, or timeless classics, we have curated
                        a collection just for you.
                    </p>
                </div>
            </div>

            <div class="section">
                <h2 class="section-title">Why Choose Us?</h2>
                <div class="grid">
                    <div class="card">
                        <div class="card-icon">&#9733;</div> <!-- Star Icon -->
                        <h3>Premium Quality</h3>
                        <p>Experience movies in stunning 4K Ultra HD and immersive sound. We don't compromise on
                            quality.</p>
                    </div>
                    <div class="card">
                        <div class="card-icon">&#8734;</div> <!-- Infinity Icon -->
                        <h3>Unlimited Access</h3>
                        <p>Stream thousands of movies and TV shows anytime, anywhere, with no hidden limits.</p>
                    </div>
                    <div class="card">
                        <div class="card-icon">&#9889;</div> <!-- Lightning Icon -->
                        <h3>Fast Streaming</h3>
                        <p>Our adaptive streaming technology ensures a buffer-free experience, even on slower networks.
                        </p>
                    </div>
                </div>
            </div>

        </div>

        <footer>
            <div class="footer-links">
                <a href="about.jsp">About Us</a>
                <a href="#">Terms of Use</a>
                <a href="#">Privacy Policy</a>
                <a href="InqInsert.jsp">Contact Us</a>
            </div>
            <p>&copy; 2024 Movie Hub. All Rights Reserved.</p>
        </footer>

    </body>

    </html>