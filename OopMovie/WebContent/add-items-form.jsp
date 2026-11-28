<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="ISO-8859-1">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Add Movie | Movie Hub</title>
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
                /* Cinema background */
                background: linear-gradient(rgba(0, 0, 0, 0.7), rgba(0, 0, 0, 0.7)), url('https://images.unsplash.com/photo-1489599849927-2ee91cede3ba?q=80&w=2070&auto=format&fit=crop');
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

            input[type="file"] {
                padding: 10px;
                background-color: #333;
                color: #fff;
                border: 1px solid #444;
                border-radius: 4px;
                width: 100%;
            }

            .text-danger {
                color: #e50914;
                font-size: 12px;
                margin-top: 5px;
                display: block;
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

            .btn-secondary {
                width: 100%;
                padding: 12px;
                background-color: transparent;
                color: #ccc;
                border: 1px solid #ccc;
                border-radius: 4px;
                font-size: 16px;
                font-weight: bold;
                cursor: pointer;
                transition: all 0.3s;
                margin-top: 10px;
            }

            .btn-secondary:hover {
                background-color: rgba(255, 255, 255, 0.1);
                color: #fff;
            }

            .btn-group {
                display: flex;
                gap: 10px;
            }

            img#selectedImage {
                max-width: 100%;
                margin-top: 15px;
                display: none;
                border-radius: 5px;
                border: 1px solid #444;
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
                <h1>Add Movie</h1>

                <form class="add-items-form" action="Iteminsert" method="post" id="items_form">

                    <div class="form-group">
                        <label for="itemName">Movie Name</label>
                        <input type="text" name="itemName" class="form-control" id="itemName"
                            placeholder="Enter movie title">
                        <span id="itemNameError" class="text-danger"></span>
                    </div>

                    <div class="form-group">
                        <label for="description">Movie Description</label>
                        <input type="text" name="description" class="form-control" id="description"
                            placeholder="Enter description">
                        <span id="descriptionError" class="text-danger"></span>
                    </div>

                    <div class="form-group">
                        <label for="itemImage">Movie Image</label>
                        <input type="file" name="itemImage" class="form-control-file" id="itemImage"
                            accept="image/jpeg, image/png, image/jpg">
                    </div>

                    <img id="selectedImage" src="#" alt="Selected Image">

                    <div class="form-group">
                        <label for="price">Price</label>
                        <input type="text" name="price" class="form-control" id="price" placeholder="Enter price">
                        <span id="priceError" class="text-danger"></span>
                    </div>

                    <div class="form-group btn-group">
                        <button type="button" class="btn btn-secondary" onclick="history.back();">Back</button>
                        <button type="submit" class="btn btn-primary upload">Submit Movie</button>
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

        <!-- JavaScript for form validation & image preview -->
        <script>
            // Image Preview
            var itemImageInput = document.getElementById("itemImage");
            var selectedImage = document.getElementById("selectedImage");

            itemImageInput.addEventListener("change", function () {
                var file = itemImageInput.files[0];
                if (file) {
                    var reader = new FileReader();
                    reader.onload = function (e) {
                        selectedImage.src = e.target.result;
                        selectedImage.style.display = "block";
                    };
                    reader.readAsDataURL(file);
                } else {
                    selectedImage.style.display = "none";
                }
            });

            // Form Validation
            var form = document.querySelector(".add-items-form");
            var itemNameInput = document.getElementById("itemName");
            var descriptionInput = document.getElementById("description");
            var priceInput = document.getElementById("price");

            form.addEventListener("submit", function (event) {
                var isValid = true;

                // Clear previous error messages
                document.getElementById("itemNameError").textContent = "";
                document.getElementById("descriptionError").textContent = "";
                document.getElementById("priceError").textContent = "";

                // Validate item name
                if (itemNameInput.value.trim() === "") {
                    isValid = false;
                    document.getElementById("itemNameError").textContent = "Movie name is required";
                }

                // Validate description
                if (descriptionInput.value.trim() === "") {
                    isValid = false;
                    document.getElementById("descriptionError").textContent = "Description is required";
                }

                // Validate price (numeric and positive)
                var price = parseFloat(priceInput.value);
                if (isNaN(price) || price <= 0) {
                    isValid = false;
                    document.getElementById("priceError").textContent = "Price must be a positive number";
                }

                if (!isValid) {
                    event.preventDefault(); // Prevent form submission if there are validation errors
                }
            });
        </script>
    </body>

    </html>