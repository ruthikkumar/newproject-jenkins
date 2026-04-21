<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, viewport-fit=cover">
    <title>NexusShop | Modern E‑commerce</title>
    <!-- Google Fonts + Font Awesome -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:opsz,wght@14..32,300;14..32,400;14..32,500;14..32,600;14..32,700&family=Space+Grotesk:wght@400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            background: #fefefe;
            font-family: 'Inter', sans-serif;
            color: #121826;
            scroll-behavior: smooth;
        }

        :root {
            --primary-dark: #0B1120;
            --primary: #1E2A47;
            --accent: #FF5A5F;
            --accent-glow: #FF8A8F;
            --surface: #FFFFFF;
            --gray-100: #F3F4F6;
            --gray-200: #E5E7EB;
            --gray-500: #6B7280;
            --shadow-sm: 0 10px 25px -5px rgba(0, 0, 0, 0.02), 0 8px 10px -6px rgba(0, 0, 0, 0.02);
            --shadow-md: 0 20px 25px -12px rgba(0, 0, 0, 0.05);
            --radius-xl: 28px;
            --radius-lg: 20px;
            --radius-md: 16px;
        }

        .container {
            max-width: 1280px;
            margin: 0 auto;
            padding: 0 24px;
        }

        /* modern header */
        .glass-header {
            position: sticky;
            top: 0;
            z-index: 100;
            background: rgba(255, 255, 255, 0.92);
            backdrop-filter: blur(12px);
            border-bottom: 1px solid rgba(0, 0, 0, 0.05);
        }

        .header-flex {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 24px;
            padding: 14px 0;
        }

        .logo {
            font-family: 'Space Grotesk', monospace;
            font-weight: 700;
            font-size: 26px;
            letter-spacing: -0.02em;
            background: linear-gradient(135deg, #0B1120 0%, #2C3E66 100%);
            background-clip: text;
            -webkit-background-clip: text;
            color: transparent;
        }

        .logo span {
            background: linear-gradient(135deg, #FF5A5F, #FF8C42);
            background-clip: text;
            -webkit-background-clip: text;
        }

        .nav-links {
            display: flex;
            gap: 28px;
            align-items: center;
        }

        .nav-links a {
            text-decoration: none;
            font-weight: 500;
            color: #1f2937;
            transition: 0.2s;
            font-size: 0.95rem;
        }

        .nav-links a:hover {
            color: var(--accent);
        }

        .search-bar {
            background: var(--gray-100);
            border-radius: 60px;
            padding: 8px 16px;
            display: flex;
            align-items: center;
            gap: 12px;
            width: 280px;
            transition: all 0.2s;
            border: 1px solid transparent;
        }

        .search-bar:focus-within {
            background: white;
            border-color: var(--accent);
            box-shadow: 0 0 0 3px rgba(255, 90, 95, 0.1);
        }

        .search-bar input {
            background: transparent;
            border: none;
            outline: none;
            flex: 1;
            font-size: 0.9rem;
        }

        .icon-group {
            display: flex;
            gap: 18px;
            align-items: center;
        }

        .cart-icon {
            position: relative;
            cursor: pointer;
            font-size: 1.3rem;
        }

        .cart-count {
            position: absolute;
            top: -8px;
            right: -12px;
            background: var(--accent);
            color: white;
            font-size: 11px;
            font-weight: bold;
            width: 18px;
            height: 18px;
            border-radius: 30px;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .mobile-toggle {
            display: none;
            background: none;
            border: none;
            font-size: 1.6rem;
            cursor: pointer;
        }

        /* Hero section — vibrant */
        .hero-vibrant {
            background: linear-gradient(125deg, #0B1120 0%, #16213E 100%);
            border-radius: 0 0 48px 48px;
            margin-bottom: 32px;
            position: relative;
            overflow: hidden;
        }

        .hero-vibrant::before {
            content: "";
            position: absolute;
            top: -30%;
            right: -10%;
            width: 400px;
            height: 400px;
            background: radial-gradient(circle, rgba(255,90,95,0.25) 0%, rgba(255,90,95,0) 70%);
            border-radius: 50%;
        }

        .hero-content {
            padding: 72px 0 80px;
            position: relative;
            z-index: 2;
            color: white;
            text-align: center;
        }

        .hero-badge {
            background: rgba(255,255,240,0.15);
            backdrop-filter: blur(4px);
            padding: 6px 16px;
            border-radius: 60px;
            display: inline-block;
            font-size: 0.8rem;
            font-weight: 500;
            margin-bottom: 24px;
        }

        .hero-content h1 {
            font-size: 3.8rem;
            font-family: 'Space Grotesk', sans-serif;
            font-weight: 700;
            letter-spacing: -0.02em;
            max-width: 800px;
            margin: 0 auto 20px;
        }

        .hero-highlight {
            background: linear-gradient(120deg, #FF5A5F, #FFA25B);
            background-clip: text;
            -webkit-background-clip: text;
            color: transparent;
        }

        .btn-group {
            display: flex;
            gap: 18px;
            justify-content: center;
            margin-top: 32px;
        }

        .btn-primary {
            background: var(--accent);
            border: none;
            padding: 12px 32px;
            border-radius: 40px;
            font-weight: 600;
            color: white;
            cursor: pointer;
            transition: 0.2s;
            box-shadow: 0 8px 18px rgba(255,90,95,0.3);
        }

        .btn-outline {
            background: transparent;
            border: 1.5px solid rgba(255,255,255,0.5);
            padding: 12px 32px;
            border-radius: 40px;
            font-weight: 500;
            color: white;
            cursor: pointer;
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            background: #e14b50;
            box-shadow: 0 12px 22px rgba(255,90,95,0.4);
        }

        /* Section titles */
        .section-header {
            text-align: center;
            margin-bottom: 42px;
        }

        .section-header h2 {
            font-size: 2.2rem;
            font-weight: 700;
            font-family: 'Space Grotesk';
        }

        .section-header p {
            color: var(--gray-500);
            margin-top: 8px;
        }

        /* Category grid (glassmorphic) */
        .category-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(150px, 1fr));
            gap: 24px;
            margin-bottom: 40px;
        }

        .cat-card-modern {
            background: var(--surface);
            padding: 24px 12px;
            text-align: center;
            border-radius: var(--radius-lg);
            box-shadow: var(--shadow-sm);
            transition: all 0.25s ease;
            cursor: pointer;
            border: 1px solid rgba(0, 0, 0, 0.02);
        }

        .cat-card-modern:hover {
            transform: translateY(-8px);
            background: white;
            box-shadow: 0 25px 35px -12px rgba(0, 0, 0, 0.1);
            border-color: rgba(255,90,95,0.2);
        }

        .cat-icon {
            font-size: 2.4rem;
            color: var(--accent);
            margin-bottom: 12px;
        }

        /* Product grid (modern cards) */
        .products-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(260px, 1fr));
            gap: 28px;
            margin: 40px 0;
        }

        .product-card {
            background: white;
            border-radius: 24px;
            overflow: hidden;
            transition: all 0.3s cubic-bezier(0.2, 0, 0, 1);
            box-shadow: 0 8px 20px rgba(0,0,0,0.02);
            border: 1px solid #f0f0f0;
        }

        .product-card:hover {
            transform: scale(1.01);
            box-shadow: 0 30px 40px -20px rgba(0, 0, 0, 0.12);
            border-color: #e2e8f0;
        }

        .product-img {
            width: 100%;
            height: 220px;
            object-fit: cover;
            transition: 0.3s;
        }

        .product-info {
            padding: 18px 16px 20px;
        }

        .product-title {
            font-weight: 700;
            font-size: 1rem;
            margin-bottom: 6px;
        }

        .price-wrap {
            display: flex;
            align-items: baseline;
            gap: 10px;
            margin: 12px 0;
        }

        .current-price {
            font-weight: 800;
            font-size: 1.4rem;
            color: #0B1120;
        }

        .old-price {
            color: var(--gray-500);
            text-decoration: line-through;
            font-size: 0.85rem;
        }

        .rating {
            color: #fbbf24;
            font-size: 0.8rem;
            margin-bottom: 14px;
        }

        .add-to-cart {
            width: 100%;
            background: #0B1120;
            border: none;
            padding: 12px;
            border-radius: 40px;
            color: white;
            font-weight: 600;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            cursor: pointer;
            transition: 0.2s;
        }

        .add-to-cart:hover {
            background: var(--accent);
        }

        /* flash sale premium block */
        .flash-sale {
            background: linear-gradient(110deg, #FEF6E6 0%, #FFF2E9 100%);
            border-radius: 48px;
            margin: 48px 0;
            overflow: hidden;
        }

        .sale-container {
            display: flex;
            flex-wrap: wrap;
            align-items: center;
            gap: 32px;
        }

        .sale-img {
            flex: 1.2;
            min-width: 240px;
        }

        .sale-img img {
            width: 100%;
            height: 320px;
            object-fit: cover;
            display: block;
        }

        .sale-details {
            flex: 1;
            padding: 28px 24px;
        }

        .timer-modern {
            display: flex;
            gap: 16px;
            margin: 28px 0;
        }

        .time-card {
            background: white;
            border-radius: 20px;
            text-align: center;
            padding: 12px 8px;
            min-width: 70px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.02);
        }

        .time-number {
            font-size: 28px;
            font-weight: 800;
            font-family: monospace;
        }

        /* testimonials carousel style */
        .testimonial-scroll {
            display: flex;
            gap: 28px;
            overflow-x: auto;
            padding: 12px 4px 24px;
            scrollbar-width: thin;
        }

        .testi-card {
            min-width: 320px;
            background: white;
            border-radius: 28px;
            padding: 28px;
            box-shadow: var(--shadow-md);
        }

        /* newsletter */
        .newsletter-premium {
            background: linear-gradient(145deg, #121826, #1f2a3e);
            border-radius: 48px;
            padding: 56px 32px;
            text-align: center;
            color: white;
        }

        .newsletter-form {
            display: flex;
            justify-content: center;
            gap: 12px;
            flex-wrap: wrap;
            margin-top: 24px;
        }

        .newsletter-form input {
            padding: 14px 24px;
            border-radius: 60px;
            border: none;
            width: 320px;
            max-width: 70%;
            font-size: 0.95rem;
        }

        footer {
            margin-top: 64px;
            background: #fafafc;
            border-radius: 48px 48px 0 0;
            padding: 48px 0 32px;
        }

        @media (max-width: 900px) {
            .nav-links, .search-bar {
                display: none;
            }
            .mobile-toggle {
                display: block;
            }
            .hero-content h1 {
                font-size: 2.4rem;
            }
            .products-grid {
                grid-template-columns: repeat(auto-fill, minmax(220px, 1fr));
            }
        }
        @media (max-width: 640px) {
            .container {
                padding: 0 18px;
            }
            .time-card {
                min-width: 55px;
            }
        }
        button {
            font-family: inherit;
        }
        .wishlist-icon {
            background: none;
            border: none;
            font-size: 1.2rem;
            cursor: pointer;
        }
    </style>
</head>
<body>

<header class="glass-header">
    <div class="container header-flex">
        <div style="display: flex; align-items: center; gap: 20px;">
            <button class="mobile-toggle" id="mobileMenuBtn"><i class="fas fa-bars"></i></button>
            <div class="logo">NEXUS<span>SHOP</span></div>
        </div>
        <div class="nav-links">
            <a href="#">Home</a>
            <a href="#" id="catScrollBtn">Categories</a>
            <a href="#flash-deals">Flash Sale</a>
            <a href="#">New Arrivals</a>
        </div>
        <div class="search-bar">
            <i class="fas fa-search" style="color: #aaa;"></i>
            <input type="text" id="searchInput" placeholder="Search for trends...">
        </div>
        <div class="icon-group">
            <i class="far fa-heart" style="font-size: 1.3rem;"></i>
            <div class="cart-icon" id="cartIcon">
                <i class="fas fa-bag-shopping"></i>
                <span class="cart-count" id="cartCountBadge">0</span>
            </div>
        </div>
    </div>
    <!-- mobile drawer -->
    <div id="mobileDrawer" style="display: none; background: white; border-top: 1px solid #eee; padding: 16px 24px;">
        <div style="display: flex; flex-direction: column; gap: 16px;">
            <a href="#">Home</a>
            <a href="#">Categories</a>
            <a href="#flash-deals">Flash Sale</a>
            <a href="#">Support</a>
        </div>
    </div>
</header>

<main>
    <!-- Hero Section -->
    <div class="hero-vibrant">
        <div class="container hero-content">
            <div class="hero-badge"><i class="fas fa-bolt"></i> Next‑gen e‑commerce experience</div>
            <h1>Rampalli Ruthik Kumar · <span class="hero-highlight">DevOps Engineer</span> at Wipro</h1>
            <p style="font-size: 1.1rem; max-width: 680px; margin: 0 auto; opacity: 0.85;">Curated tech, fashion & lifestyle. Elevate your cart with exclusive drops.</p>
            <div class="btn-group">
                <button class="btn-primary" id="shopNowBtn"><i class="fas fa-arrow-right"></i> Shop now</button>
                <button class="btn-outline" id="exploreFlashBtn">Explore deals <i class="fas fa-tag"></i></button>
            </div>
        </div>
    </div>

    <div class="container">
        <!-- Categories section -->
        <div class="section-header" id="categoriesSection">
            <h2>Shop by <span style="color:#FF5A5F;">Vibes</span></h2>
            <p>Explore curated collections tailored for you</p>
        </div>
        <div class="category-grid" id="categoryGridContainer"></div>

        <!-- Trending products -->
        <div class="section-header">
            <h2>🔥 Trending now</h2>
            <p>Most loved by the community</p>
        </div>
        <div class="products-grid" id="productGrid"></div>

        <!-- Flash sale area -->
        <div id="flash-deals"></div>
        <div class="flash-sale">
            <div class="sale-container">
                <div class="sale-img">
                    <img src="https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=800&q=80" alt="Macbook Deal">
                </div>
                <div class="sale-details">
                    <span style="background:#FF5A5F; padding:4px 14px; border-radius:40px; color:white; font-weight:600;">LIMITED OFFER</span>
                    <h2 style="font-size: 2rem; margin: 16px 0 8px;">MacBook Air M2</h2>
                    <p>Powerful, portable, and now at an unbeatable flash price.</p>
                    <div class="timer-modern" id="dealTimer">
                        <div class="time-card"><span class="time-number" id="dealDays">0</span><div>Days</div></div>
                        <div class="time-card"><span class="time-number" id="dealHours">00</span><div>Hrs</div></div>
                        <div class="time-card"><span class="time-number" id="dealMinutes">00</span><div>Min</div></div>
                        <div class="time-card"><span class="time-number" id="dealSeconds">00</span><div>Sec</div></div>
                    </div>
                    <div style="display: flex; gap: 18px; align-items: baseline; margin: 12px 0 24px;">
                        <span style="font-size: 2rem; font-weight:800;">$999</span>
                        <span style="text-decoration: line-through; color: gray;">$1,299</span>
                        <span style="background:#121826; color:white; padding:4px 12px; border-radius: 60px;">-23%</span>
                    </div>
                    <button class="btn-primary" id="flashAddBtn" style="background:#121826; box-shadow: none;"><i class="fas fa-bolt"></i> Grab deal now</button>
                </div>
            </div>
        </div>

        <!-- Testimonials -->
        <div class="section-header">
            <h2>❤️ Trusted by shoppers</h2>
            <p>Real reviews from our community</p>
        </div>
        <div class="testimonial-scroll" id="testimonialsList"></div>

        <!-- Newsletter -->
        <div class="newsletter-premium">
            <i class="fas fa-envelope-open-text" style="font-size: 2rem; margin-bottom: 12px;"></i>
            <h3>Exclusive access</h3>
            <p>Subscribe for early drops & members-only rewards</p>
            <div class="newsletter-form">
                <input type="email" id="newsEmail" placeholder="Your email address">
                <button class="btn-primary" id="subscribeNewsBtn" style="background: white; color:#121826;">Subscribe</button>
            </div>
            <div id="newsMsg" style="margin-top: 16px; font-size: 0.85rem;"></div>
        </div>
    </div>
</main>

<footer>
    <div class="container" style="display: flex; justify-content: space-between; flex-wrap: wrap; gap: 32px;">
        <div><h3 style="font-family: 'Space Grotesk';">NexusShop</h3><p style="color: gray;">Modern minimalism, maximal style.</p></div>
        <div><b>Explore</b><br>About<br>Careers<br>Press</div>
        <div><b>Support</b><br>Help center<br>Returns<br>Contact</div>
        <div><b>Social</b><br><i class="fab fa-instagram"></i>  <i class="fab fa-twitter"></i>  <i class="fab fa-linkedin"></i></div>
    </div>
    <div class="container" style="text-align: center; margin-top: 48px; font-size: 0.8rem; color: gray;">© <span id="yearSpan"></span> NexusShop — crafted with passion</div>
</footer>

<script>
    // -------------------------- DATA ---------------------------------
    const categories = [
        { id: "tech", name: "Gadgets", icon: "fa-microchip" },
        { id: "audio", name: "Audio", icon: "fa-headphones" },
        { id: "fashion", name: "Fashion", icon: "fa-shirt" },
        { id: "accessory", name: "Accessories", icon: "fa-gem" },
        { id: "footwear", name: "Sneakers", icon: "fa-shoe-prints" },
        { id: "lifestyle", name: "Lifestyle", icon: "fa-couch" }
    ];

    const products = [
        { id: 101, title: "AirPods Pro 2", price: 229, oldPrice: 279, rating: 4.9, reviews: 312, img: "https://images.unsplash.com/photo-1606840369805-3c4b81a3a94b?auto=format&fit=crop&w=400&q=80", category: "audio", badge: "HOT" },
        { id: 102, title: "iPhone 15 Pro", price: 1099, oldPrice: 1199, rating: 5, reviews: 420, img: "https://images.unsplash.com/photo-1695048133142-1a20484d2569?auto=format&fit=crop&w=400&q=80", category: "tech", badge: "NEW" },
        { id: 103, title: "UltraBoost 23", price: 159, oldPrice: 199, rating: 4.7, reviews: 88, img: "https://images.unsplash.com/photo-1600185365483-26d7a4cc7519?auto=format&fit=crop&w=400&q=80", category: "footwear" },
        { id: 104, title: "Minimalist Backpack", price: 79, rating: 4.6, reviews: 134, img: "https://images.unsplash.com/photo-1553062407-98eeb64c6a62?auto=format&fit=crop&w=400&q=80", category: "accessory" },
        { id: 105, title: "Studio Monitor Headphones", price: 299, oldPrice: 399, rating: 4.8, reviews: 210, img: "https://images.unsplash.com/photo-1583394838336-acd977736f90?auto=format&fit=crop&w=400&q=80", category: "audio" },
        { id: 106, title: "Smart Watch Ultra", price: 389, rating: 4.5, reviews: 97, img: "https://images.unsplash.com/photo-1529374255404-311a2a4f1fd9?auto=format&fit=crop&w=400&q=80", category: "tech" },
        { id: 107, title: "Oversized Hoodie", price: 89, oldPrice: 129, rating: 4.9, reviews: 64, img: "https://images.unsplash.com/photo-1556905055-8f358a7a47b2?auto=format&fit=crop&w=400&q=80", category: "fashion" },
        { id: 108, title: "Wireless Charger Pad", price: 39, rating: 4.4, reviews: 210, img: "https://images.unsplash.com/photo-1583394838336-acd977736f90?auto=format&fit=crop&w=400&q=80", category: "accessory" }
    ];

    let cartItemCount = 0;
    const cartCountElem = document.getElementById("cartCountBadge");
    const productGrid = document.getElementById("productGrid");
    const categoryContainer = document.getElementById("categoryGridContainer");

    function renderCategories() {
        categoryContainer.innerHTML = "";
        categories.forEach(cat => {
            const card = document.createElement("div");
            card.className = "cat-card-modern";
            card.innerHTML = `<div class="cat-icon"><i class="fas ${cat.icon}"></i></div><h4>${cat.name}</h4><p style="font-size:12px; color:#6B7280;">shop now →</p>`;
            card.addEventListener("click", () => {
                document.getElementById("searchInput").value = cat.name;
                filterProducts(cat.name);
                document.getElementById("productGrid").scrollIntoView({ behavior: "smooth", block: "start" });
            });
            categoryContainer.appendChild(card);
        });
    }

    function renderProducts(productArray) {
        productGrid.innerHTML = "";
        productArray.forEach(p => {
            const card = document.createElement("div");
            card.className = "product-card";
            card.innerHTML = `
                <img class="product-img" src="${p.img}" alt="${p.title}" loading="lazy">
                <div class="product-info">
                    <div class="product-title">${escapeHtml(p.title)}</div>
                    <div class="rating">${'★'.repeat(Math.floor(p.rating))}${p.rating % 1 !== 0 ? '½' : ''} (${p.reviews})</div>
                    <div class="price-wrap">
                        <span class="current-price">$${p.price.toLocaleString()}</span>
                        ${p.oldPrice ? `<span class="old-price">$${p.oldPrice.toLocaleString()}</span>` : ''}
                        ${p.badge ? `<span style="background:#FF5A5F20; color:#FF5A5F; padding:2px 8px; border-radius:20px; font-size:11px;">${p.badge}</span>` : ''}
                    </div>
                    <button class="add-to-cart" data-id="${p.id}"><i class="fas fa-shopping-bag"></i> Add to cart</button>
                </div>
            `;
            productGrid.appendChild(card);
        });
        document.querySelectorAll(".add-to-cart").forEach(btn => {
            btn.addEventListener("click", (e) => {
                const id = parseInt(btn.dataset.id);
                addToCartById(id);
                const originalHtml = btn.innerHTML;
                btn.innerHTML = "<i class='fas fa-check'></i> Added!";
                setTimeout(() => { btn.innerHTML = originalHtml; }, 1200);
            });
        });
    }

    function filterProducts(query) {
        const q = query.trim().toLowerCase();
        if (!q) return renderProducts(products);
        const filtered = products.filter(p => p.title.toLowerCase().includes(q) || p.category.toLowerCase().includes(q));
        renderProducts(filtered);
    }

    function addToCartById(id) {
        cartItemCount++;
        cartCountElem.innerText = cartItemCount;
        // optional animation
        const cartIcon = document.querySelector(".cart-icon");
        cartIcon.style.transform = "scale(1.1)";
        setTimeout(() => cartIcon.style.transform = "", 200);
    }

    function updateCartUI() { cartCountElem.innerText = cartItemCount; }

    // testimonials
    const testimonialsData = [
        { name: "Aarav Mehta", review: "Slick experience, fast delivery, and premium packaging. Will order again!", rating: 5, avatar: "https://randomuser.me/api/portraits/men/32.jpg" },
        { name: "Priya Sharma", review: "The MacBook deal was insane! Love the modern UI and speed.", rating: 5, avatar: "https://randomuser.me/api/portraits/women/68.jpg" },
        { name: "James Carter", review: "Customer support solved my issue within minutes. 10/10", rating: 4, avatar: "https://randomuser.me/api/portraits/men/75.jpg" }
    ];
    function renderTestimonials() {
        const container = document.getElementById("testimonialsList");
        container.innerHTML = testimonialsData.map(t => `
            <div class="testi-card">
                <div style="display:flex; gap:12px; align-items:center;"><img src="${t.avatar}" style="width:44px;height:44px;border-radius:50%;object-fit:cover;"><div><b>${t.name}</b><div class="rating">${'★'.repeat(t.rating)}</div></div></div>
                <p style="margin-top: 16px;">“${t.review}”</p>
            </div>
        `).join("");
    }

    // countdown
    function startFlashTimer() {
        const target = new Date();
        target.setDate(target.getDate() + 1);
        target.setHours(target.getHours() + 3);
        const timer = setInterval(() => {
            const now = new Date();
            const diff = target - now;
            if (diff <= 0) { clearInterval(timer); document.getElementById("dealDays").innerText = "0"; document.getElementById("dealHours").innerText = "00"; document.getElementById("dealMinutes").innerText = "00"; document.getElementById("dealSeconds").innerText = "00"; return; }
            const days = Math.floor(diff / (1000*60*60*24));
            const hrs = Math.floor((diff % (86400000)) / 3600000);
            const mins = Math.floor((diff % 3600000) / 60000);
            const secs = Math.floor((diff % 60000) / 1000);
            document.getElementById("dealDays").innerText = days;
            document.getElementById("dealHours").innerText = String(hrs).padStart(2,'0');
            document.getElementById("dealMinutes").innerText = String(mins).padStart(2,'0');
            document.getElementById("dealSeconds").innerText = String(secs).padStart(2,'0');
        }, 1000);
    }

    function escapeHtml(str) { return String(str).replace(/[&<>]/g, function(m){ if(m === '&') return '&amp;'; if(m === '<') return '&lt;'; if(m === '>') return '&gt;'; return m;}); }

    // event listeners
    document.getElementById("shopNowBtn").addEventListener("click", () => document.getElementById("productGrid").scrollIntoView({ behavior: "smooth" }));
    document.getElementById("exploreFlashBtn").addEventListener("click", () => document.getElementById("flash-deals").scrollIntoView({ behavior: "smooth" }));
    document.getElementById("searchInput").addEventListener("keyup", (e) => filterProducts(e.target.value));
    document.getElementById("subscribeNewsBtn").addEventListener("click", () => {
        const email = document.getElementById("newsEmail").value;
        const msgDiv = document.getElementById("newsMsg");
        if(!email || !email.includes("@")) { msgDiv.innerText = "Valid email please"; msgDiv.style.color="#FFA69E"; } 
        else { msgDiv.innerText = "✨ Subscribed! Enjoy exclusive perks."; msgDiv.style.color="#C6F7D0"; document.getElementById("newsEmail").value = ""; setTimeout(()=> msgDiv.innerText="",3000); }
    });
    document.getElementById("flashAddBtn").addEventListener("click", () => { cartItemCount++; updateCartUI(); alert("🔥 MacBook M2 added to cart (demo)"); });
    document.getElementById("mobileMenuBtn").addEventListener("click", () => { const drawer = document.getElementById("mobileDrawer"); drawer.style.display = drawer.style.display === "none" ? "flex" : "none"; });
    document.getElementById("catScrollBtn").addEventListener("click", (e) => { e.preventDefault(); document.getElementById("categoriesSection").scrollIntoView({ behavior: "smooth" }); });
    
    function init() {
        renderCategories();
        renderProducts(products);
        renderTestimonials();
        startFlashTimer();
        updateCartUI();
        document.getElementById("yearSpan").innerText = new Date().getFullYear();
    }
    init();
</script>
</body>
</html>
