<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="ISO-8859-1">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Add Payment | Movie Hub</title>
        <script src="script/myscript.js"></script>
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
                background: linear-gradient(rgba(0, 0, 0, 0.6), rgba(0, 0, 0, 0.6)), url('https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQrc5cG11UnmqnxgX-4FYDd3NQuhtPvDdw31_7h8yUFSw&s');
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

            /* Form Styling */
            .container {
                flex: 1;
                display: flex;
                justify-content: center;
                align-items: center;
                padding-top: 100px;
                /* Space for fixed header */
                padding-bottom: 50px;
            }

            .payForm {
                background-color: rgba(20, 20, 20, 0.75);
                /* Semi-transparent background */
                backdrop-filter: blur(10px);
                /* Glass blur effect */
                -webkit-backdrop-filter: blur(10px);
                /* Safari support */
                padding: 40px;
                border-radius: 12px;
                width: 100%;
                max-width: 500px;
                box-shadow: 0 8px 32px 0 rgba(0, 0, 0, 0.37);
                /* Enhanced shadow */
                border: 1px solid rgba(255, 255, 255, 0.1);
                /* Subtle border */
            }

            h1.capitalize {
                text-align: center;
                margin-bottom: 30px;
                color: #fff;
                font-size: 32px;
            }

            fieldset {
                border: none;
                padding: 0;
                margin: 0;
            }

            legend {
                font-size: 1.2rem;
                margin-bottom: 15px;
                color: #e50914;
                font-weight: bold;
                display: block;
                width: 100%;
                border-bottom: 1px solid #333;
                padding-bottom: 10px;
            }

            h4 {
                margin-bottom: 8px;
                margin-top: 15px;
                font-size: 14px;
                color: #ccc;
            }

            input[type="text"] {
                width: 100%;
                padding: 12px;
                background-color: #333;
                border: 1px solid #444;
                border-radius: 4px;
                color: #fff;
                font-size: 16px;
            }

            input[type="text"]:focus {
                outline: none;
                border-color: #e50914;
                background-color: #444;
            }

            label {
                display: flex;
                align-items: center;
                margin: 20px 0;
                font-size: 14px;
                color: #ccc;
                cursor: pointer;
            }

            input[type="checkbox"] {
                margin-right: 10px;
                transform: scale(1.2);
                accent-color: #e50914;
            }

            input[type="submit"] {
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

            input[type="submit"]:hover {
                background-color: #bd0810;
            }

            input[type="submit"]:disabled {
                background-color: #555;
                cursor: not-allowed;
            }

            .cards {
                display: block;
                margin: 20px auto 0;
                width: 80%;
                opacity: 0.8;
            }

            .accepted-cards-title {
                text-align: center;
                margin-top: 20px;
                color: #777;
                font-size: 14px;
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
                    /* Mobile menu needed ideally, keeping simple for now */
                }

                .payForm {
                    width: 90%;
                    padding: 20px;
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
            <div class="payForm">
                <h1 class="capitalize">Add Card Details</h1>
                <form action="pay" method="post">
                    <fieldset>
                        <legend>Payment Information</legend>

                        <h4>Card Name</h4>
                        <input type="text" id="propertyname" name="propertyname" required
                            placeholder="e.g. My Visa Card">

                        <h4>Customer Name</h4>
                        <input type="text" id="cname" name="name" required placeholder="Name on Card" />

                        <h4>Card Number</h4>
                        <input type="text" id="cno" name="cardno" placeholder="0000 0000 0000 0000" pattern="[0-9]{16}"
                            required />

                        <h4>Expire Date</h4>
                        <input type="text" id="expire" name="cardexpdate" placeholder="MM/YY"
                            pattern="[0-9]{2}/[0-9]{2}" required />

                        <h4>CVC</h4>
                        <input type="text" id="cvc" name="cvc" placeholder="123" pattern="[0-9]{3}" required />
                    </fieldset>

                    <label>
                        <input type="checkbox" id="policy" name="policy" onclick="enableButton()">
                        I accept the Privacy Policy & Terms
                    </label>

                    <input type="submit" id="insertbtn" name="insertbtn" value="Submit Payment" disabled>
                </form>

                <div class="accepted-cards-title">Accepted Cards</div>
                <img class="cards" src="https://upload.wikimedia.org/wikipedia/commons/4/41/Visa_Logo.png" alt="Visa"
                    style="width: 50px; height: auto; display:inline-block; margin: 5px;">
                <!-- Placeholder for card images, using a generic approach or user's existing image if available -->
                <!-- Reverting to user's original image source if valid local path -->
                <img class="cards" src="images/cards.png" alt="Accepted Cards">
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