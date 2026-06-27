<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>NexusShop · modern e‑commerce</title>

  <!-- Google Fonts & Font Awesome -->
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Inter:opsz,wght@14..32,400;14..32,500;14..32,600;14..32,700&family=Space+Grotesk:wght@500;600;700&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">

  <style>
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
    }

    :root {
      --bg: #fafcff;
      --surface: #ffffff;
      --primary: #0b1a33;
      --primary-soft: #1e2f4b;
      --accent: #4f9cf7;
      --accent-glow: #6aa9ff;
      --muted: #5b6f87;
      --muted-light: #b0c4db;
      --radius-xl: 28px;
      --radius-lg: 20px;
      --radius-md: 14px;
      --shadow-soft: 0 12px 40px rgba(10, 30, 60, 0.08);
      --shadow-hover: 0 24px 56px rgba(10, 30, 60, 0.14);
      --transition: all 0.25s cubic-bezier(0.25, 0.46, 0.45, 0.94);
    }

    body {
      font-family: 'Inter', -apple-system, system-ui, sans-serif;
      background: var(--bg);
      color: var(--primary);
      line-height: 1.5;
      -webkit-font-smoothing: antialiased;
    }

    a { text-decoration: none; color: inherit; }
    img { display: block; max-width: 100%; }
    .container {
      max-width: 1280px;
      margin: 0 auto;
      padding: 0 24px;
    }

    /* header – glassmorphism */
    header {
      position: sticky;
      top: 0;
      z-index: 50;
      background: rgba(255, 255, 255, 0.75);
      backdrop-filter: blur(14px) saturate(180%);
      -webkit-backdrop-filter: blur(14px) saturate(180%);
      border-bottom: 1px solid rgba(255, 255, 255, 0.5);
      box-shadow: 0 4px 20px rgba(0, 0, 0, 0.02);
    }

    .header-inner {
      display: flex;
      align-items: center;
      justify-content: space-between;
      gap: 20px;
      padding: 14px 0;
    }

    .brand {
      display: flex;
      align-items: center;
      gap: 8px;
      font-family: 'Space Grotesk', sans-serif;
      font-weight: 700;
      font-size: 24px;
      letter-spacing: -0.02em;
    }
    .brand .accent {
      color: var(--accent);
      background: linear-gradient(145deg, #4f9cf7, #7aadff);
      -webkit-background-clip: text;
      -webkit-text-fill-color: transparent;
      background-clip: text;
    }

    nav.main-nav ul {
      display: flex;
      gap: 6px;
      list-style: none;
      align-items: center;
    }
    nav.main-nav li a {
      display: flex;
      align-items: center;
      gap: 8px;
      padding: 8px 16px;
      border-radius: 60px;
      font-weight: 500;
      font-size: 0.95rem;
      color: var(--primary-soft);
      transition: var(--transition);
    }
    nav.main-nav li a i {
      font-size: 1rem;
      opacity: 0.7;
    }
    nav.main-nav li a:hover {
      background: white;
      box-shadow: var(--shadow-soft);
      color: var(--accent);
    }

    .search-wrap {
      display: flex;
      align-items: center;
      background: white;
      padding: 6px 6px 6px 18px;
      border-radius: 60px;
      box-shadow: 0 4px 12px rgba(0,0,0,0.02);
      border: 1px solid rgba(0,0,0,0.04);
      transition: var(--transition);
      min-width: 220px;
    }
    .search-wrap:focus-within {
      border-color: var(--accent);
      box-shadow: 0 4px 20px rgba(79, 156, 247, 0.15);
    }
    .search-wrap input {
      border: none;
      background: transparent;
      outline: none;
      width: 100%;
      font-size: 0.9rem;
      padding: 8px 0;
    }
    .search-wrap button {
      background: var(--accent);
      border: none;
      color: white;
      padding: 10px 16px;
      border-radius: 40px;
      font-size: 0.9rem;
      cursor: pointer;
      transition: var(--transition);
      display: flex;
      align-items: center;
      gap: 4px;
    }
    .search-wrap button:hover {
      background: #2c7be0;
      transform: scale(0.97);
    }

    .header-actions {
      display: flex;
      align-items: center;
      gap: 12px;
    }
    .icon-btn {
      background: transparent;
      border: none;
      font-size: 1.2rem;
      color: var(--primary-soft);
      padding: 6px;
      border-radius: 40px;
      transition: var(--transition);
      width: 42px;
      height: 42px;
      display: grid;
      place-items: center;
      cursor: pointer;
    }
    .icon-btn:hover {
      background: white;
      box-shadow: var(--shadow-soft);
      color: var(--accent);
    }
    .cart {
      position: relative;
      background: white;
      padding: 6px 14px 6px 10px;
      border-radius: 60px;
      display: flex;
      align-items: center;
      gap: 6px;
      box-shadow: var(--shadow-soft);
      font-weight: 600;
    }
    .cart i { font-size: 1.2rem; }
    .cart-count {
      background: var(--accent);
      color: white;
      font-size: 0.7rem;
      font-weight: 700;
      padding: 2px 8px;
      border-radius: 30px;
      margin-left: 2px;
    }

    .mobile-toggle {
      display: none;
      background: transparent;
      border: none;
      font-size: 1.5rem;
      padding: 6px;
    }

    /* hero – modern gradient */
    .hero {
      display: flex;
      align-items: center;
      justify-content: center;
      text-align: center;
      background: linear-gradient(145deg, #0b1a33 0%, #1b3150 100%);
      color: white;
      padding: 70px 20px 60px;
      border-radius: var(--radius-xl);
      margin: 18px 0 24px;
      position: relative;
      overflow: hidden;
      box-shadow: 0 20px 60px rgba(11, 26, 51, 0.2);
    }
    .hero::after {
      content: '';
      position: absolute;
      inset: 0;
      background: radial-gradient(circle at 80% 20%, rgba(79, 156, 247, 0.2), transparent 60%);
      pointer-events: none;
    }
    .hero .container { position: relative; z-index: 2; }
    .hero h1 {
      font-family: 'Space Grotesk', sans-serif;
      font-size: 3.2rem;
      font-weight: 700;
      letter-spacing: -0.02em;
      margin-bottom: 16px;
      background: linear-gradient(to right, #fff, #b0d0ff);
      -webkit-background-clip: text;
      -webkit-text-fill-color: transparent;
      background-clip: text;
    }
    .hero p {
      font-size: 1.15rem;
      opacity: 0.8;
      max-width: 600px;
      margin: 0 auto 28px;
    }
    .btn-group { display: flex; gap: 12px; justify-content: center; flex-wrap: wrap; }
    .btn {
      display: inline-flex;
      align-items: center;
      gap: 10px;
      padding: 12px 28px;
      border-radius: 60px;
      font-weight: 600;
      border: none;
      cursor: pointer;
      transition: var(--transition);
      font-size: 1rem;
    }
    .btn-primary {
      background: white;
      color: #0b1a33;
      box-shadow: 0 8px 20px rgba(0,0,0,0.1);
    }
    .btn-primary:hover { background: var(--accent); color: white; transform: translateY(-2px); }
    .btn-ghost {
      background: rgba(255,255,255,0.1);
      backdrop-filter: blur(4px);
      border: 1px solid rgba(255,255,255,0.2);
      color: white;
    }
    .btn-ghost:hover { background: rgba(255,255,255,0.2); }

    /* section titles */
    .section {
      padding: 48px 0 32px;
    }
    .section-header {
      display: flex;
      align-items: baseline;
      justify-content: space-between;
      margin-bottom: 24px;
      flex-wrap: wrap;
    }
    .section-header h2 {
      font-family: 'Space Grotesk', sans-serif;
      font-size: 2rem;
      font-weight: 600;
      letter-spacing: -0.02em;
    }
    .section-header .muted { color: var(--muted); font-size: 0.95rem; }

    /* categories grid */
    .grid-categories {
      display: grid;
      grid-template-columns: repeat(6, 1fr);
      gap: 20px;
    }
    .cat-card {
      background: white;
      padding: 22px 12px;
      border-radius: var(--radius-lg);
      text-align: center;
      box-shadow: var(--shadow-soft);
      transition: var(--transition);
      border: 1px solid rgba(255,255,255,0.6);
      cursor: pointer;
    }
    .cat-card:hover {
      transform: translateY(-8px);
      box-shadow: var(--shadow-hover);
      border-color: var(--accent);
    }
    .cat-card .icon {
      font-size: 2rem;
      color: var(--accent);
      margin-bottom: 8px;
      display: block;
    }
    .cat-card h4 { font-size: 0.95rem; font-weight: 600; margin-top: 4px; }

    /* product grid */
    .grid-products {
      display: grid;
      grid-template-columns: repeat(4, 1fr);
      gap: 24px;
    }
    .product {
      background: white;
      border-radius: var(--radius-lg);
      overflow: hidden;
      box-shadow: var(--shadow-soft);
      transition: var(--transition);
      display: flex;
      flex-direction: column;
      border: 1px solid rgba(0,0,0,0.02);
    }
    .product:hover {
      transform: translateY(-6px);
      box-shadow: var(--shadow-hover);
    }
    .product .img-wrap {
      height: 200px;
      background: #f0f5fe;
      overflow: hidden;
      position: relative;
    }
    .product .img-wrap img {
      width: 100%;
      height: 100%;
      object-fit: cover;
      transition: 0.5s ease;
    }
    .product:hover .img-wrap img { transform: scale(1.04); }
    .product .badge {
      position: absolute;
      top: 14px;
      left: 14px;
      background: var(--accent);
      color: white;
      padding: 4px 14px;
      border-radius: 40px;
      font-size: 0.7rem;
      font-weight: 700;
      text-transform: uppercase;
      letter-spacing: 0.02em;
    }
    .product-body {
      padding: 16px 18px 10px;
      flex: 1;
    }
    .product-body h5 {
      font-weight: 600;
      font-size: 1rem;
      margin-bottom: 4px;
    }
    .product-body .category-tag {
      font-size: 0.7rem;
      color: var(--muted);
      text-transform: uppercase;
      letter-spacing: 0.03em;
    }
    .price-row {
      display: flex;
      align-items: center;
      gap: 10px;
      margin-top: 10px;
    }
    .price {
      font-weight: 700;
      font-size: 1.1rem;
    }
    .old-price {
      color: var(--muted);
      text-decoration: line-through;
      font-size: 0.9rem;
    }
    .rating {
      color: #f8b84a;
      font-size: 0.85rem;
      display: flex;
      align-items: center;
      gap: 4px;
    }
    .rating span { color: var(--muted); font-size: 0.7rem; }
    .product-footer {
      display: flex;
      gap: 8px;
      padding: 12px 18px 18px;
    }
    .add-btn {
      flex: 1;
      background: var(--primary);
      color: white;
      border: none;
      padding: 10px 0;
      border-radius: 60px;
      font-weight: 600;
      cursor: pointer;
      transition: var(--transition);
      display: flex;
      align-items: center;
      justify-content: center;
      gap: 6px;
    }
    .add-btn:hover { background: var(--accent); }
    .wish-btn {
      background: transparent;
      border: 1px solid #eef3f9;
      padding: 0 14px;
      border-radius: 40px;
      cursor: pointer;
      transition: var(--transition);
      font-size: 1rem;
    }
    .wish-btn:hover { background: #fef0f0; border-color: #f8b4b4; }

    /* deal section */
    .deal-card {
      display: flex;
      background: white;
      border-radius: var(--radius-xl);
      overflow: hidden;
      box-shadow: var(--shadow-soft);
      align-items: stretch;
      border: 1px solid rgba(0,0,0,0.02);
    }
    .deal-card .deal-img {
      width: 45%;
      background: #e3edfa;
      min-height: 300px;
      object-fit: cover;
    }
    .deal-card .deal-content {
      padding: 36px 40px;
      flex: 1;
      display: flex;
      flex-direction: column;
      justify-content: center;
    }
    .deal-content h3 {
      font-family: 'Space Grotesk', sans-serif;
      font-size: 2rem;
      font-weight: 600;
    }
    .timer {
      display: flex;
      gap: 14px;
      margin: 18px 0;
    }
    .time-box {
      background: var(--primary);
      color: white;
      padding: 10px 16px;
      border-radius: var(--radius-md);
      text-align: center;
      min-width: 70px;
    }
    .time-box div:first-child { font-size: 1.6rem; font-weight: 700; line-height: 1; }
    .time-box div:last-child { font-size: 0.65rem; opacity: 0.7; text-transform: uppercase; letter-spacing: 0.04em; }
    .deal-discount {
      background: #ff4d6d;
      color: white;
      padding: 4px 14px;
      border-radius: 40px;
      font-weight: 700;
      font-size: 0.8rem;
    }

    /* testimonials */
    .testimonials-scroll {
      display: flex;
      gap: 20px;
      overflow-x: auto;
      padding: 8px 4px 16px;
    }
    .testimonial {
      min-width: 320px;
      background: white;
      border-radius: var(--radius-lg);
      padding: 24px;
      box-shadow: var(--shadow-soft);
      border: 1px solid rgba(0,0,0,0.02);
    }
    .testimonial .stars { color: #f8b84a; margin-bottom: 10px; }

    /* newsletter */
    .newsletter-card {
      background: linear-gradient(145deg, #0b1a33, #1b3150);
      color: white;
      padding: 48px 36px;
      border-radius: var(--radius-xl);
      text-align: center;
      box-shadow: 0 20px 60px rgba(11, 26, 51, 0.2);
    }
    .newsletter-card input {
      padding: 14px 20px;
      border: none;
      border-radius: 60px;
      width: 320px;
      max-width: 80%;
      margin-right: 8px;
      font-size: 0.95rem;
    }
    .newsletter-card .btn-primary {
      background: var(--accent);
      color: white;
      box-shadow: 0 6px 18px rgba(79, 156, 247, 0.3);
    }
    .newsletter-card .btn-primary:hover { background: #2c7be0; }

    /* footer */
    footer {
      padding: 40px 0 24px;
      border-top: 1px solid rgba(0,0,0,0.04);
      color: var(--muted);
    }

    /* responsive */
    @media (max-width: 1100px) {
      .grid-categories { grid-template-columns: repeat(3, 1fr); }
      .grid-products { grid-template-columns: repeat(3, 1fr); }
    }
    @media (max-width: 820px) {
      nav.main-nav, .search-wrap { display: none; }
      .mobile-toggle { display: inline-block; }
      .grid-products { grid-template-columns: repeat(2, 1fr); }
      .grid-categories { grid-template-columns: repeat(2, 1fr); }
      .deal-card { flex-direction: column; }
      .deal-card .deal-img { width: 100%; height: 220px; }
      .hero h1 { font-size: 2.4rem; }
    }
    @media (max-width: 500px) {
      .grid-products { grid-template-columns: 1fr; }
      .grid-categories { grid-template-columns: 1fr; }
      .deal-content h3 { font-size: 1.4rem; }
      .hero { padding: 40px 12px; border-radius: var(--radius-lg); }
    }

    /* utilities */
    .muted { color: var(--muted); }
    .flex-center { display: flex; align-items: center; gap: 12px; flex-wrap: wrap; }
  </style>
</head>
<body>

<header>
  <div class="container header-inner">
    <div style="display:flex;align-items:center;gap:12px;">
      <button class="mobile-toggle" id="mobileToggle"><i class="fas fa-bars"></i></button>
      <a class="brand" href="#">Nexus<span class="accent">Shop</span></a>
    </div>

    <nav class="main-nav" id="mainNav">
      <ul>
        <li><a href="#"><i class="fas fa-home"></i> Home</a></li>
        <li><a href="#" id="catMenuBtn"><i class="fas fa-th-large"></i> Categories</a></li>
        <li><a href="#"><i class="fas fa-fire"></i> Trending</a></li>
        <li><a href="#deals"><i class="fas fa-tag"></i> Deals</a></li>
      </ul>
    </nav>

    <div style="display:flex;align-items:center;gap:12px;">
      <div class="search-wrap">
        <input type="search" id="searchInput" placeholder="Search items..." />
        <button id="searchBtn"><i class="fas fa-arrow-right"></i></button>
      </div>
      <div class="header-actions">
        <button class="icon-btn"><i class="far fa-user"></i></button>
        <button class="icon-btn"><i class="far fa-heart"></i></button>
        <a class="cart" href="#">
          <i class="fas fa-shopping-bag"></i>
          <span class="cart-count" id="cartCount">0</span>
        </a>
      </div>
    </div>
  </div>

  <!-- mobile menu -->
  <div id="mobileMenu" style="display:none; background:white; border-top:1px solid #eef3f9; padding:16px 24px;">
    <ul style="list-style:none; display:flex; flex-direction:column; gap:12px;">
      <li><a href="#">Home</a></li>
      <li><a href="#">Categories</a></li>
      <li><a href="#">Trending</a></li>
      <li><a href="#deals">Deals</a></li>
    </ul>
  </div>
</header>

<main>
  <!-- hero -->
  <section class="container hero">
    <div class="container">
      <h1>Next‑gen style starts here</h1>
      <p>Curated tech, fashion & accessories — all with a modern twist. Limited drops, free shipping.</p>
      <div class="btn-group">
        <button class="btn btn-primary" id="shopNow">Shop now <i class="fas fa-arrow-right"></i></button>
        <button class="btn btn-ghost" id="exploreDeals">Explore deals</button>
      </div>
    </div>
  </section>

  <!-- categories -->
  <section class="section container">
    <div class="section-header">
      <h2>Shop by category</h2>
      <span class="muted">Browse inspiration</span>
    </div>
    <div class="grid-categories" id="categoriesGrid"></div>
  </section>

  <!-- products -->
  <section class="section container" id="productsSection">
    <div class="section-header">
      <h2>Trending now</h2>
      <span class="muted">Most loved this week</span>
    </div>
    <div class="grid-products" id="productsGrid"></div>
  </section>

  <!-- deal -->
  <section id="deals" class="section container">
    <div class="section-header">
      <h2>Flash sale</h2>
      <span class="muted">⏳ limited time</span>
    </div>
    <div class="deal-card">
      <img class="deal-img" src="https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=800&q=80" alt="MacBook Air">
      <div class="deal-content">
        <h3>MacBook Air M2</h3>
        <p class="muted">Supercharged by the M2 chip — thin, light, and legendary.</p>
        <div class="timer">
          <div class="time-box"><div id="dealDays">0</div><div>Days</div></div>
          <div class="time-box"><div id="dealHours">00</div><div>Hours</div></div>
          <div class="time-box"><div id="dealMinutes">00</div><div>Min</div></div>
          <div class="time-box"><div id="dealSeconds">00</div><div>Sec</div></div>
        </div>
        <div class="flex-center">
          <span class="price" style="font-size:1.8rem;font-weight:700;">$999</span>
          <span class="old-price">$1,199</span>
          <span class="deal-discount">−17%</span>
        </div>
        <p style="margin:8px 0 16px;font-size:0.9rem;">Only <strong>12</strong> left — grab yours!</p>
        <button class="btn btn-primary" id="buyDeal" style="background:var(--accent);color:white;box-shadow:0 8px 24px rgba(79,156,247,0.3);">
          <i class="fas fa-bolt"></i> Buy now
        </button>
      </div>
    </div>
  </section>

  <!-- testimonials -->
  <section class="section container">
    <div class="section-header">
      <h2>Real voices</h2>
      <span class="muted">what our community says</span>
    </div>
    <div class="testimonials-scroll" id="testimonials">
      <div class="testimonial">
        <div class="stars"><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i></div>
        <p style="font-weight:500;">“Effortless experience, delivery was lightning fast. The product is flawless.”</p>
        <div style="display:flex;align-items:center;gap:12px;margin-top:12px;">
          <img src="https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&w=60&h=60&q=80" alt="avatar" style="width:44px;height:44px;border-radius:40px;object-fit:cover;">
          <div><strong>Ava Martin</strong><div class="muted" style="font-size:0.75rem;">Verified buyer</div></div>
        </div>
      </div>
      <div class="testimonial">
        <div class="stars"><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star-half-alt"></i></div>
        <p style="font-weight:500;">“Great selection, easy checkout, and the packaging was premium. Will order again.”</p>
        <div style="display:flex;align-items:center;gap:12px;margin-top:12px;">
          <img src="https://images.unsplash.com/photo-1546456073-6712f79251bb?auto=format&fit=crop&w=60&h=60&q=80" alt="avatar" style="width:44px;height:44px;border-radius:40px;object-fit:cover;">
          <div><strong>Michael Lee</strong><div class="muted" style="font-size:0.75rem;">Frequent buyer</div></div>
        </div>
      </div>
      <div class="testimonial">
        <div class="stars"><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i></div>
        <p style="font-weight:500;">“Best customer support I’ve experienced. The quality exceeded my expectations.”</p>
        <div style="display:flex;align-items:center;gap:12px;margin-top:12px;">
          <img src="https://images.unsplash.com/photo-1580489944761-15a19d654956?auto=format&fit=crop&w=60&h=60&q=80" alt="avatar" style="width:44px;height:44px;border-radius:40px;object-fit:cover;">
          <div><strong>Sophia Chen</strong><div class="muted" style="font-size:0.75rem;">Top reviewer</div></div>
        </div>
      </div>
    </div>
  </section>

  <!-- newsletter -->
  <section class="section container">
    <div class="newsletter-card">
      <h3 style="font-family:'Space Grotesk',sans-serif;font-size:1.8rem;">Stay in the loop</h3>
      <p style="opacity:0.8;margin-bottom:20px;">Get first dibs on drops & exclusive offers</p>
      <form id="newsletterForm" style="display:flex;justify-content:center;flex-wrap:wrap;gap:10px;">
        <input type="email" id="newsletterEmail" placeholder="Enter your email" required>
        <button class="btn btn-primary" id="subscribeBtn">Subscribe</button>
      </form>
      <div id="newsletterMsg" style="margin-top:12px;font-weight:500;display:none;"></div>
    </div>
  </section>
</main>

<footer>
  <div class="container" style="display:flex;flex-wrap:wrap;justify-content:space-between;gap:30px;">
    <div style="max-width:300px;">
      <div style="font-family:'Space Grotesk',sans-serif;font-weight:700;font-size:1.5rem;">Nexus<span style="color:var(--accent);">Shop</span></div>
      <p class="muted" style="margin:6px 0 14px;">Modern e‑commerce demo with a fresh vibe.</p>
      <div style="display:flex;gap:12px;">
        <a href="#" class="icon-btn" style="background:#eef3f9;border-radius:40px;"><i class="fab fa-twitter"></i></a>
        <a href="#" class="icon-btn" style="background:#eef3f9;border-radius:40px;"><i class="fab fa-instagram"></i></a>
        <a href="#" class="icon-btn" style="background:#eef3f9;border-radius:40px;"><i class="fab fa-github"></i></a>
      </div>
    </div>
    <div style="display:flex;gap:48px;flex-wrap:wrap;">
      <div><div style="font-weight:600;margin-bottom:6px;">Company</div><div class="muted" style="line-height:2;">About<br>Careers<br>Press</div></div>
      <div><div style="font-weight:600;margin-bottom:6px;">Support</div><div class="muted" style="line-height:2;">Help<br>Returns<br>Contact</div></div>
    </div>
  </div>
  <div style="text-align:center;margin-top:24px;color:var(--muted);font-size:0.8rem;">© <span id="year"></span> NexusShop — all rights reserved</div>
</footer>

<script>
  // ---------- DATA ----------
  const CATEGORIES = [
    { id:'phones', name:'Smartphones', icon:'fa-mobile-alt' },
    { id:'laptops', name:'Laptops', icon:'fa-laptop' },
    { id:'clothing', name:'Clothing', icon:'fa-tshirt' },
    { id:'gadgets', name:'Gadgets', icon:'fa-headphones' },
    { id:'footwear', name:'Footwear', icon:'fa-shoe-prints' },
    { id:'accessories', name:'Accessories', icon:'fa-watch' }
  ];

  const PRODUCTS = [
    { id:1, title:'iPhone 14 Pro Max', price:1099, oldPrice:1199, rating:5, reviews:128, badge:'New', img:'https://images.unsplash.com/photo-1601784551446-20c9e07cdbdb?auto=format&fit=crop&w=400&q=80', category:'phones' },
    { id:2, title:'MacBook Pro 14"', price:1999, rating:4, reviews:86, img:'https://images.unsplash.com/photo-1593642632823-8f785ba67e45?auto=format&fit=crop&w=400&q=80', category:'laptops' },
    { id:3, title:'Apple Watch Series 8', price:349, oldPrice:399, rating:5, reviews:214, badge:'−25%', img:'https://images.unsplash.com/photo-1529374255404-311a2a4f1fd9?auto=format&fit=crop&w=400&q=80', category:'accessories' },
    { id:4, title:'Nike Air Max 270', price:150, rating:4, reviews:53, img:'https://images.unsplash.com/photo-1542272604-787c3835535d?auto=format&fit=crop&w=400&q=80', category:'footwear' },
    { id:5, title:'Sony A7 IV', price:2499, rating:5, reviews:42, img:'https://images.unsplash.com/photo-1526170375885-4d8ecf77b99f?auto=format&fit=crop&w=400&q=80', category:'gadgets' },
    { id:6, title:'Chanel No. 5', price:120, rating:5, reviews:189, img:'https://images.unsplash.com/photo-1585386959984-a4155224a1ad?auto=format&fit=crop&w=400&q=80', category:'accessories' },
    { id:7, title:'Travel Backpack', price:79, oldPrice:99, rating:4, reviews:67, img:'https://images.unsplash.com/photo-1551232864-3f0890e580d9?auto=format&fit=crop&w=400&q=80', category:'accessories' },
    { id:8, title:'Sony WH-1000XM5', price:399, rating:5, reviews:156, img:'https://images.unsplash.com/photo-1600185365483-26d7a4cc7519?auto=format&fit=crop&w=400&q=80', category:'gadgets' }
  ];

  // ---------- RENDER ----------
  const categoriesGrid = document.getElementById('categoriesGrid');
  const productsGrid = document.getElementById('productsGrid');
  const cartCountEl = document.getElementById('cartCount');
  const searchInput = document.getElementById('searchInput');
  let cartCount = 0;

  function renderCategories() {
    categoriesGrid.innerHTML = CATEGORIES.map(c => `
      <div class
