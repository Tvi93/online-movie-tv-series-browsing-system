<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="ISO-8859-1">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Register | Movie Hub</title>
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
                /* Dark movie theater background */
                background: linear-gradient(rgba(0, 0, 0, 0.6), rgba(0, 0, 0, 0.8)), url('https://www.plex.tv/wp-content/uploads/2025/03/Watch-Free-Hero-2048x1152-1.png');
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

            /* Registration Container */
            .container {
                flex: 1;
                display: flex;
                justify-content: center;
                align-items: center;
                padding-top: 100px;
                /* Space for fixed header */
                padding-bottom: 50px;
            }

            .register-card {
                background-color: rgba(0, 0, 0, 0.75);
                padding: 40px 50px;
                border-radius: 4px;
                width: 100%;
                max-width: 500px;
                box-shadow: 0 4px 15px rgba(0, 0, 0, 0.5);
                backdrop-filter: blur(5px);
            }

            h1 {
                color: #fff;
                font-size: 32px;
                margin-bottom: 28px;
                font-weight: 700;
                text-align: center;
            }

            form {
                display: flex;
                flex-direction: column;
                gap: 15px;
            }

            label {
                font-size: 14px;
                color: #bbb;
                margin-bottom: 5px;
                display: block;
            }

            input[type="text"],
            input[type="password"],
            input[type="email"],
            input[type="number"] {
                background: #333;
                border-radius: 4px;
                border: 1px solid #333;
                color: #fff;
                height: 45px;
                line-height: 45px;
                padding: 10px 15px;
                width: 100%;
                font-size: 16px;
            }

            input[type="text"]:focus,
            input[type="password"]:focus,
            input[type="email"]:focus,
            input[type="number"]:focus {
                background: #454545;
                border-color: #e50914;
                /* Highlight border on focus */
                outline: none;
            }

            input[type="submit"] {
                background-color: #e50914;
                border-radius: 4px;
                font-size: 16px;
                font-weight: 700;
                margin-top: 20px;
                padding: 15px;
                border: 0;
                color: white;
                cursor: pointer;
                transition: background-color 0.2s;
                width: 100%;
            }

            input[type="submit"]:hover {
                background-color: #f40612;
            }

            .login-now {
                color: #737373;
                font-size: 16px;
                margin-top: 20px;
                text-align: center;
            }

            .login-now a {
                color: #fff;
                text-decoration: none;
            }

            .login-now a:hover {
                text-decoration: underline;
            }

            /* Footer */
            footer {
                padding: 30px 50px;
                background-color: rgba(0, 0, 0, 0.75);
                color: #737373;
                font-size: 13px;
                margin-top: auto;
                text-align: center;
            }

            /* Responsive */
            @media (max-width: 768px) {
                header {
                    padding: 15px 20px;
                }

                nav ul {
                    display: none;
                }

                .register-card {
                    padding: 30px 20px;
                    width: 90%;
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
            <div class="register-card">
                <h1>Create Account</h1>
                <form action="insert" method="post">
                    <div>
                        <label for="name">Full Name</label>
                        <input type="text" id="name" name="name" placeholder="John Doe" required>
                    </div>

                    <div>
                        <label for="email">Email Address</label>
                        <input type="email" id="email" name="email" placeholder="name@example.com" required>
                    </div>

                    <div>
                        <label for="phone">Phone Number</label>
                        <input type="number" id="phone" name="phone" placeholder="1234567890" required>
                    </div>

                    <div>
                        <label for="uid">Username</label>
                        <input type="text" id="uid" name="uid" placeholder="Choose a username" required>
                    </div>

                    <div>
                        <label for="psw">Password</label>
                        <input type="password" id="psw" name="psw" placeholder="Create a password" required>
                    </div>

                    <input type="submit" name="submit" value="Sign Up">
                </form>

                <div class="login-now">
                    Already have an account? <a href="login.jsp">Log in now</a>.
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