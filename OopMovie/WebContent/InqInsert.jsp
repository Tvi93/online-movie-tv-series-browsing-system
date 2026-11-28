<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="ISO-8859-1">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Inquiry | Movie Hub</title>
        <!-- Removed Bootstrap to match custom theme of other pages -->
        <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;700&display=swap" rel="stylesheet">
        <style>
            /* General Reset */
            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
            }

            body {
                font-family: 'Roboto', sans-serif;
                /* Cinema popcorn background */
                background: linear-gradient(rgba(0, 0, 0, 0.6), rgba(0, 0, 0, 0.6)), url('https://thumbs.dreamstime.com/b/striped-red-white-paper-bucket-filled-yellow-popcorn-round-black-table-cinema-movie-theater-seats-background-scattered-410787103.jpg');
                background-size: cover;
                background-position: center;
                background-attachment: fixed;
                color: #fff;
                display: flex;
                flex-direction: column;
                min-height: 100vh;
            }

            /* Navigation */
            header {
                background-color: rgba(0, 0, 0, 0.8);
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

            /* Main Content */
            .container {
                flex: 1;
                display: flex;
                justify-content: center;
                align-items: center;
                padding-top: 100px;
                /* Space for fixed header */
                padding-bottom: 50px;
            }

            .card {
                /* Glassmorphism Effect */
                background-color: rgba(20, 20, 20, 0.75);
                backdrop-filter: blur(10px);
                -webkit-backdrop-filter: blur(10px);
                border: 1px solid rgba(255, 255, 255, 0.1);
                border-radius: 12px;
                padding: 40px;
                width: 100%;
                max-width: 600px;
                box-shadow: 0 8px 32px 0 rgba(0, 0, 0, 0.37);
            }

            h1 {
                text-align: center;
                margin-bottom: 30px;
                color: #fff;
                font-size: 32px;
            }

            .form-group {
                margin-bottom: 20px;
            }

            .form-group label {
                display: block;
                margin-bottom: 8px;
                font-size: 14px;
                color: #ccc;
                font-weight: bold;
            }

            .form-control {
                width: 100%;
                padding: 12px;
                background-color: #333;
                border: 1px solid #444;
                border-radius: 4px;
                color: #fff;
                font-size: 16px;
                font-family: inherit;
            }

            .form-control:focus {
                outline: none;
                border-color: #e50914;
                background-color: #444;
            }

            textarea.form-control {
                resize: vertical;
                min-height: 100px;
            }

            .btn-primary {
                width: 100%;
                padding: 12px;
                background-color: #e50914;
                color: white;
                border: none;
                border-radius: 4px;
                font-size: 16px;
                font-weight: bold;
                cursor: pointer;
                transition: background-color 0.3s;
                margin-top: 10px;
            }

            .btn-primary:hover {
                background-color: #bd0810;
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

            /* Responsive */
            @media (max-width: 768px) {
                header {
                    padding: 15px 20px;
                }

                nav ul {
                    display: none;
                }

                .container {
                    padding: 100px 20px 50px;
                }
            }

            /* Footer Links */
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

        <div class="container">
            <div class="card">
                <h1>Inquiry Form</h1>
                <form action="InsertInq" method="post">
                    <div class="form-group">
                        <label for="inquiryType">Select Inquiry Type</label>
                        <select id="inquiryType" class="form-control" name="type" required>
                            <option disabled selected value="">Choose an option...</option>
                            <option value="Normal Inquiry">Normal Inquiry</option>
                            <option value="Urgent Inquiry">Urgent Inquiry</option>
                            <option value="Complain">Complain</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label for="fullName">Full Name</label>
                        <input type="text" class="form-control" id="fullName" name="name" required
                            placeholder="Enter your full name">
                    </div>
                    <div class="form-group">
                        <label for="phone">Phone Number</label>
                        <input type="tel" class="form-control" id="phone" name="phone" required
                            placeholder="Enter your phone number">
                    </div>
                    <div class="form-group">
                        <label for="email">Email Address</label>
                        <input type="email" class="form-control" id="email" name="email" required
                            placeholder="Enter your email">
                    </div>
                    <div class="form-group">
                        <label for="nic">NIC</label>
                        <input type="text" class="form-control" id="nic" name="nic"
                            placeholder="National Identity Card No" required>
                    </div>
                    <div class="form-group">
                        <label for="title">Title</label>
                        <input type="text" class="form-control" id="title" name="title" required
                            placeholder="Subject of inquiry">
                    </div>
                    <div class="form-group">
                        <label for="inquiryText">Your Inquiry</label>
                        <textarea class="form-control" id="inquiryText" name="inquiry" rows="4" required
                            placeholder="Describe your issue or question..."></textarea>
                    </div>
                    <div class="text-center">
                        <button type="submit" class="btn btn-primary">Submit Inquiry</button>
                    </div>
                </form>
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