<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="ISO-8859-1">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Login | Movie Hub</title>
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
                /* Dark movie collage background */
                background: linear-gradient(rgba(0, 0, 0, 0.6), rgba(0, 0, 0, 0.8)), url('https://assets.nflxext.com/ffe/siteui/vlv3/f841d4c7-10e1-40af-bcae-07a3f8dc141a/f6d7434e-d6de-4185-a6d4-c77a2d08737b/US-en-20220502-popsignuptwoweeks-perspective_alpha_website_medium.jpg');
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

            /* Login Container */
            .container {
                flex: 1;
                display: flex;
                justify-content: center;
                align-items: center;
                padding-top: 80px;
                /* Space for fixed header */
            }

            .login-card {
                background-color: rgba(0, 0, 0, 0.75);
                padding: 60px 68px 40px;
                border-radius: 4px;
                width: 100%;
                max-width: 450px;
                min-height: 500px;
                box-shadow: 0 4px 15px rgba(0, 0, 0, 0.5);
            }

            h1 {
                color: #fff;
                font-size: 32px;
                margin-bottom: 28px;
                font-weight: 700;
            }

            form {
                display: flex;
                flex-direction: column;
                gap: 16px;
            }

            input[type="text"],
            input[type="password"] {
                background: #333;
                border-radius: 4px;
                border: 0;
                color: #fff;
                height: 50px;
                line-height: 50px;
                padding: 16px 20px;
                width: 100%;
                font-size: 16px;
            }

            input[type="text"]::placeholder,
            input[type="password"]::placeholder {
                color: #8c8c8c;
            }

            input[type="text"]:focus,
            input[type="password"]:focus {
                background: #454545;
                outline: none;
            }

            input[type="submit"] {
                background-color: #e50914;
                border-radius: 4px;
                font-size: 16px;
                font-weight: 700;
                margin: 24px 0 12px;
                padding: 16px;
                border: 0;
                color: white;
                cursor: pointer;
                transition: background-color 0.2s;
            }

            input[type="submit"]:hover {
                background-color: #f40612;
            }

            .signup-now {
                color: #737373;
                font-size: 16px;
                margin-top: 16px;
            }

            .signup-now a {
                color: #fff;
                text-decoration: none;
            }

            .signup-now a:hover {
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

                .login-card {
                    padding: 40px 30px;
                    min-height: auto;
                }
            }

            /* Footer Links */
            .footer-links {
                margin-bottom: 20px;
            }

            .footer-links a {
                color: #737373;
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
            <div class="login-card">
                <h1>Sign In</h1>
                <form action="login" method="post">
                    <input type="text" name="username" placeholder="Username" required>
                    <input type="password" name="password" placeholder="Password" required>
                    <input type="submit" name="submit" value="Sign In">

                    <div class="signup-now">
                        New to Movie Hub? <a href="customerinsert.jsp">Sign up now</a>.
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