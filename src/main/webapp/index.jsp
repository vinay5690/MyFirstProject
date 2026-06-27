<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1" />
    <title>NexusShop — Premium E‑Commerce</title>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <style>
        :root {
            --primary: #0f172a;
            --accent: #38bdf8; /* Brighter, modern blue */
            --bg: #f8fafc;
            --glass: rgba(255, 255, 255, 0.7);
            --radius: 20px;
        }

        body {
            font-family: 'Outfit', sans-serif;
            background-color: var(--bg);
            color: var(--primary);
            margin: 0;
            line-height: 1.6;
        }

        /* Modern Glassmorphism Header */
        header {
            position: sticky;
            top: 0;
            z-index: 100;
            background: rgba(255, 255, 255, 0.8);
            backdrop-filter: blur(12px);
            border-bottom: 1px solid rgba(0,0,0,0.05);
        }

        /* Hero Section Polish */
        .hero {
            background: linear-gradient(135deg, #0f172a 0%, #1e293b 100%);
            color: white;
            padding: 100px 20px;
            text-align: center;
            border-radius: 0 0 50px 50px;
        }

        .hero h1 {
            font-size: 3.5rem;
            font-weight: 800;
            margin-bottom: 20px;
            background: linear-gradient(to right, #fff, var(--accent));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        /* Product Cards Polish */
        .product {
            border-radius: var(--radius);
            transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
            border: 1px solid rgba(0,0,0,0.05);
            background: white;
            overflow: hidden;
        }

        .product:hover {
            transform: translateY(-10px);
            box-shadow: 0 20px 40px rgba(0,0,0,0.1);
        }

        .product img {
            height: 250px;
            transition: transform 0.5s ease;
        }

        .product:hover img {
            transform: scale(1.05);
        }

        /* Buttons */
        .btn-primary {
            background: var(--accent);
            color: var(--primary);
            padding: 12px 30px;
            border-radius: 50px;
            font-weight: 600;
            transition: 0.3s;
        }

        .btn-primary:hover {
            filter: brightness(1.1);
            transform: scale(1.02);
        }

        /* Micro-interactions */
        .cat-card {
            background: white;
            border: 1px solid rgba(0,0,0,0.05);
            border-radius: var(--radius);
            transition: 0.3s;
        }

        .cat-card:hover {
            border-color: var(--accent);
        }

        .cart-count {
            background: #ef4444;
            animation: pulse 2s infinite;
        }

        @keyframes pulse {
            0% { transform: scale(1); }
            50% { transform: scale(1.1); }
            100% { transform: scale(1); }
        }
    </style>
</head>

<body>
    <div class="product">
        <img src="https://images.unsplash.com/photo-1601784551446-20c9e07cdbdb" alt="Product">
        <div class="product-body">
            <h5>iPhone 14 Pro Max</h5>
            <div class="price" style="font-size: 1.2rem; font-weight: 800;">$1,099</div>
        </div>
        <div class="product-footer">
            <button class="add-btn">Add to Cart</button>
        </div>
    </div>

    <script>
        // Keep your existing JS logic here. 
        // The UI changes above are CSS-based and will automatically improve the look.
    </script>
</body>
</html>
