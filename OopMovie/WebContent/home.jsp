<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Movie Hub | Premium Streaming</title>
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
            background-color: #000;
            color: #fff;
            overflow-x: hidden;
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

        /* --- Updated Hero Section for Slider --- */
        .hero {
            height: 80vh;
            display: flex;
            align-items: center;
            padding: 0 50px;
            position: relative;
            overflow: hidden;
        }

        #slider-image {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            object-fit: cover;
            z-index: 0;
        }



        /* Dark overlay to make text readable */
        .hero::after {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: linear-gradient(to right, rgba(0, 0, 0, 0.8) 20%, rgba(0, 0, 0, 0.1) 100%),
                linear-gradient(to top, rgba(0, 0, 0, 1) 0%, rgba(0, 0, 0, 0) 50%);
            z-index: 1;
        }

        .hero-content {
            max-width: 650px;
            position: relative;
            z-index: 2;
            /* Animation for text change */
            transition: opacity 0.5s ease-in-out, transform 0.5s ease;
        }

        .featured-tag {
            background-color: #f1c40f;
            color: #000;
            padding: 5px 12px;
            font-weight: bold;
            font-size: 12px;
            border-radius: 3px;
            display: inline-block;
            margin-bottom: 15px;
        }

        .hero h1 {
            font-size: 70px;
            margin-bottom: 20px;
            line-height: 1.1;
            text-shadow: 2px 2px 10px rgba(0, 0, 0, 0.5);
        }

        .hero p {
            font-size: 18px;
            margin-bottom: 35px;
            color: #ddd;
            line-height: 1.6;
        }

        .hero-buttons .btn {
            padding: 12px 35px;
            border-radius: 4px;
            text-decoration: none;
            font-weight: bold;
            display: inline-block;
            margin-right: 15px;
            transition: all 0.3s;
        }

        .btn-white {
            background-color: white;
            color: black;
        }

        .btn-trans {
            background-color: rgba(109, 109, 110, 0.7);
            color: white;
        }

        .btn:hover {
            transform: scale(1.05);
            opacity: 0.9;
        }

        /* Movie Section */
        .movies-section {
            padding: 60px 50px;
        }

        .section-title {
            border-left: 5px solid #e50914;
            padding-left: 15px;
            font-size: 26px;
            margin-bottom: 30px;
        }

        .movie-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(180px, 1fr));
            gap: 20px;
        }

        .movie-card {
            background-color: #141414;
            border-radius: 4px;
            overflow: hidden;
            transition: 0.3s;
            cursor: pointer;
        }

        .movie-card:hover {
            transform: scale(1.1);
            z-index: 5;
        }

        .movie-card img {
            width: 100%;
            height: 260px;
            object-fit: cover;
        }

        .movie-info {
            padding: 12px;
        }

        .movie-title {
            font-size: 14px;
            font-weight: bold;
        }

        footer {
            padding: 50px;
            background-color: #000;
            text-align: center;
            color: #757575;
            border-top: 1px solid #333;
        }

        @media (max-width: 768px) {
            .hero h1 {
                font-size: 40px;
            }

            header {
                padding: 15px 20px;
            }

            .movies-section {
                padding: 40px 20px;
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

    <div class="hero" id="hero-slider">
        <img id="slider-image" src="https://upload.wikimedia.org/wikipedia/en/4/4a/Oppenheimer_%28film%29.jpg"
            alt="Hero Image">
        <div class="hero-content" id="hero-content">
            <span class="featured-tag">FEATURED MOVIE</span>
            <h1 id="movie-title">OPPENHEIMER</h1>
            <p id="movie-desc">The world is changing. Christopher Nolan's cinematic masterpiece about the man who moved
                the world. Experience it now on MOVIE HUB.</p>
            <div class="hero-buttons">
                <a href="#" class="btn btn-white">Watch Trailer</a>
                <a href="#" class="btn btn-trans">Details</a>
            </div>
        </div>
    </div>

    <section class="movies-section">
        <h2 class="section-title">Primetime movies for you</h2>
        <div class="movie-grid">
            <!-- Movie 1 -->
            <div class="movie-card">
                <img src="https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTfE_qrYMBZ_JB8om-34WGaZARhpX26yWRttqIDvn4_7l--UzX8mxKcPrc59IcvTpEA_G8gPA&s=10"
                    alt="The Dark Knight">
                <div class="movie-info">
                    <div class="movie-title">The Dark Knight</div>
                </div>
            </div>

            <!-- Movie 2 -->
            <div class="movie-card">
                <img src="https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQAY2xsJVIZxm3K0gNtOMr9CSCvLdr5kdo3V3pv2HMuUkTBhFzRe5-b8NDRmO1mt5S5Xp_YyQ&s=10"
                    alt="The Godfather">
                <div class="movie-info">
                    <div class="movie-title">The Godfather</div>
                </div>
            </div>

            <!-- Movie 3 -->
            <div class="movie-card">
                <img src="https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRRyuWmayVBvqjd1MxTKpRgauq2cCtUzb7Q9QvaFTkAuxAU_EYMoCE3wBuJeftxIzf0grreIw&s=10"
                    alt="Inception">
                <div class="movie-info">
                    <div class="movie-title">Inception</div>
                </div>
            </div>

            <!-- Movie 4 -->
            <div class="movie-card">
                <img src="https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQCWXVvfvZR3oe7PCMM0exwV0dObOTKvLfSM-bjvKpQ1VegKXuCtq6aBrxqbIgUNxMbfavy&s=10"
                    alt="The Matrix">
                <div class="movie-info">
                    <div class="movie-title">The Matrix</div>
                </div>
            </div>

            <!-- Movie 5 -->
            <div class="movie-card">
                <img src="https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSjzT2Ev_J0xtCX_zOC56YPL9zwt4PhFu79jO171BhtfCNYUI4SFo9dmwqJkw1753NUYvMuKg&s=10"
                    alt="Gladiator">
                <div class="movie-info">
                    <div class="movie-title">Gladiator</div>
                </div>
            </div>

            <!-- Movie 6: Oppenheimer -->
            <div class="movie-card">
                <img src="https://upload.wikimedia.org/wikipedia/en/4/4a/Oppenheimer_%28film%29.jpg" alt="Oppenheimer">
                <div class="movie-info">
                    <div class="movie-title">Oppenheimer</div>
                </div>
            </div>

            <!-- Movie 7 -->
            <div class="movie-card">
                <img src="https://m.media-amazon.com/images/M/MV5BZDRkODJhOTgtOTc1OC00NTgzLTk4NjItNDgxZDY4YjlmNDY2XkEyXkFqcGc@._V1_FMjpg_UX1000_.jpg"
                    alt="Mad Max: Fury Road">
                <div class="movie-info">
                    <div class="movie-title">Mad Max: Fury Road</div>
                </div>
            </div>

            <!-- Movie 8 -->
            <div class="movie-card">
                <img src="https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRgd58aVW4D5CtpshdTW1v5gmcUxQ-kO3qwIPD9psodG8w9VEbbCsWsCUjSwlixgObUMjWe&s=10"
                    alt="Abraham Lincoln: Vampire Hunter">
                <div class="movie-info">
                    <div class="movie-title">Abraham Lincoln: VH</div>
                </div>
            </div>

            <!-- Movie 9 -->
            <div class="movie-card">
                <img src="https://upload.wikimedia.org/wikipedia/en/2/21/Pirates_of_the_Caribbean%2C_Dead_Men_Tell_No_Tales.jpg"
                    alt="Pirates">
                <div class="movie-info">
                    <div class="movie-title">Pirates of the Caribbean</div>
                </div>
            </div>

            <!-- Movie 10 -->
            <div class="movie-card">
                <img src="https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTpSwGWFxfSujUu97oK_SlpmV5JtsponDIO41yYoWW4v61X_2fSfjte9z5KB6x2nj-Zz85J&s=10"
                    alt="The Beekeeper">
                <div class="movie-info">
                    <div class="movie-title">The Beekeeper</div>
                </div>
            </div>

            <!-- Movie 11 -->
            <div class="movie-card">
                <img src="https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRbKYS1crF5LMXqSBSVTt7ESmlCQmzngcnVCISjRLXz322IHPoSdAEsNFST1-2hOlwwgJiE&s=10"
                    alt="Road House">
                <div class="movie-info">
                    <div class="movie-title">Road House</div>
                </div>
            </div>

            <!-- Movie 12 -->
            <div class="movie-card">
                <img src="https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSpw6csm4FjHgisRGQEOsB7MQcU6kgihUIOu9hivK5hb4DKN9MBvLadSPFKZDqhRSJ1qdLYbg&s=10"
                    alt="Fate of the Furious">
                <div class="movie-info">
                    <div class="movie-title">The Fate of the Furious</div>
                </div>
            </div>
        </div>
    </section>

    <footer>
        <div class="footer-links">
            <a href="about.jsp">About Us</a>
            <a href="#">Terms of Use</a>
            <a href="#">Privacy Policy</a>
            <a href="InqInsert.jsp">Contact Us</a>
        </div>
        <p>&copy; 2024 Movie Hub. All Rights Reserved.</p>
    </footer>

    <script>
        const sliderImage = document.getElementById('slider-image');
        const heroContent = document.getElementById('hero-content');
        const movieTitle = document.getElementById('movie-title');
        const movieDesc = document.getElementById('movie-desc');

        const slides = [
            {
                image: "https://upload.wikimedia.org/wikipedia/en/4/4a/Oppenheimer_%28film%29.jpg",
                title: "OPPENHEIMER",
                desc: "The world is changing. Christopher Nolan's cinematic masterpiece about the man who moved the world."
            },
            {
                image: "https://m.media-amazon.com/images/M/MV5BZDRkODJhOTgtOTc1OC00NTgzLTk4NjItNDgxZDY4YjlmNDY2XkEyXkFqcGc@._V1_FMjpg_UX1000_.jpg",
                title: "MAD MAX: FURY ROAD",
                desc: "In a post-apocalyptic wasteland, a woman rebels against a tyrannical ruler in a search for her homeland."
            },
            {
                image: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTfE_qrYMBZ_JB8om-34WGaZARhpX26yWRttqIDvn4_7l--UzX8mxKcPrc59IcvTpEA_G8gPA&s=10",
                title: "THE DARK KNIGHT",
                desc: "When the menace known as the Joker wreaks havoc and chaos on the people of Gotham, Batman must accept his greatest test."
            },
            {
                image: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQAY2xsJVIZxm3K0gNtOMr9CSCvLdr5kdo3V3pv2HMuUkTBhFzRe5-b8NDRmO1mt5S5Xp_YyQ&s=10",
                title: "THE GODFATHER",
                desc: "The aging patriarch of an organized crime dynasty transfers control of his clandestine empire to his reluctant son."
            },
            {
                image: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRRyuWmayVBvqjd1MxTKpRgauq2cCtUzb7Q9QvaFTkAuxAU_EYMoCE3wBuJeftxIzf0grreIw&s=10",
                title: "INCEPTION",
                desc: "A thief who steals corporate secrets through the use of dream-sharing technology is given the inverse task of planting an idea into the mind of a C.E.O."
            },
            {
                image: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQCWXVvfvZR3oe7PCMM0exwV0dObOTKvLfSM-bjvKpQ1VegKXuCtq6aBrxqbIgUNxMbfavy&s=10",
                title: "THE MATRIX",
                desc: "A computer hacker learns from mysterious rebels about the true nature of his reality and his role in the war against its controllers."
            },
            {
                image: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSjzT2Ev_J0xtCX_zOC56YPL9zwt4PhFu79jO171BhtfCNYUI4SFo9dmwqJkw1753NUYvMuKg&s=10",
                title: "GLADIATOR",
                desc: "A former Roman General sets out to exact vengeance against the corrupt emperor who murdered his family and sent him into slavery."
            },
            {
                image: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRgd58aVW4D5CtpshdTW1v5gmcUxQ-kO3qwIPD9psodG8w9VEbbCsWsCUjSwlixgObUMjWe&s=10",
                title: "ABRAHAM LINCOLN: VAMPIRE HUNTER",
                desc: "Abraham Lincoln discovers vampires are planning to take over the United States, and makes it his mission to eliminate them."
            },
            {
                image: "https://upload.wikimedia.org/wikipedia/en/2/21/Pirates_of_the_Caribbean%2C_Dead_Men_Tell_No_Tales.jpg",
                title: "PIRATES OF THE CARIBBEAN",
                desc: "Captain Jack Sparrow searches for the trident of Poseidon while being pursued by an undead sea captain and his crew."
            },
            {
                image: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTpSwGWFxfSujUu97oK_SlpmV5JtsponDIO41yYoWW4v61X_2fSfjte9z5KB6x2nj-Zz85J&s=10",
                title: "THE BEEKEEPER",
                desc: "One man's brutal campaign for vengeance takes on national stakes after he is revealed to be a former operative of a powerful and clandestine organization."
            },
            {
                image: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRbKYS1crF5LMXqSBSVTt7ESmlCQmzngcnVCISjRLXz322IHPoSdAEsNFST1-2hOlwwgJiE&s=10",
                title: "ROAD HOUSE",
                desc: "A bouncer is hired to clean up the dirtiest, loudest, and wildest bar in Missouri."
            },
            {
                image: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSpw6csm4FjHgisRGQEOsB7MQcU6kgihUIOu9hivK5hb4DKN9MBvLadSPFKZDqhRSJ1qdLYbg&s=10",
                title: "THE FATE OF THE FURIOUS",
                desc: "When a mysterious woman seduces Dom into the world of terrorism and a betrayal of those closest to him, the crew face trials that will test them as never before."
            }
        ];

        let currentSlide = 0;

        function changeSlide() {
            // Calculate next slide index
            currentSlide = (currentSlide + 1) % slides.length;
            const nextSlide = slides[currentSlide];

            // 1. Fade OUT the current image
            const fadeOut = sliderImage.animate([
                { opacity: 1 },
                { opacity: 0 }
            ], {
                duration: 500,
                easing: 'ease-in-out',
                fill: 'forwards'
            });

            // 2. Fade OUT the text
            const textFadeOut = heroContent.animate([
                { opacity: 1, transform: 'translateX(0)' },
                { opacity: 0, transform: 'translateX(-20px)' }
            ], {
                duration: 500,
                easing: 'ease-in-out',
                fill: 'forwards'
            });

            // When fade OUT finishes...
            Promise.all([fadeOut.finished, textFadeOut.finished]).then(() => {
                // Update content
                sliderImage.src = nextSlide.image;
                movieTitle.innerText = nextSlide.title;
                movieDesc.innerText = nextSlide.desc;

                // 3. Fade IN the new image
                sliderImage.animate([
                    { opacity: 0 },
                    { opacity: 1 }
                ], {
                    duration: 500,
                    easing: 'ease-in-out',
                    fill: 'forwards'
                });

                // 4. Fade IN the text
                heroContent.animate([
                    { opacity: 0, transform: 'translateX(0)' },
                    { opacity: 1, transform: 'translateX(0)' }
                ], {
                    duration: 500,
                    easing: 'ease-in-out',
                    fill: 'forwards'
                });
            });
        }

        // Interval set to 5 seconds (5000ms)
        setInterval(changeSlide, 5000);
    </script>

</body>

</html>