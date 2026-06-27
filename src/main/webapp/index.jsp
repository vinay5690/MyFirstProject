:root {
    --bg: #f8fafc;
    --primary: #0f172a;
    --accent: #3b82f6;
    --text: #334155;
    --card: #ffffff;
    --radius: 16px;
    --shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1), 0 2px 4px -1px rgba(0, 0, 0, 0.06);
}

body {
    margin: 0;
    font-family: 'Inter', system-ui, sans-serif;
    color: var(--text);
    background: var(--bg);
    line-height: 1.6;
}

header {
    background: rgba(255, 255, 255, 0.9);
    backdrop-filter: blur(12px);
    border-bottom: 1px solid #e2e8f0;
}

.hero {
    background: linear-gradient(135deg, #0f172a, #1e293b);
    padding: 80px 20px;
    border-radius: 0 0 40px 40px;
}

.product {
    background: var(--card);
    border-radius: var(--radius);
    padding: 16px;
    box-shadow: var(--shadow);
    transition: transform 0.3s ease, box-shadow 0.3s ease;
    border: 1px solid #f1f5f9;
}

.product:hover {
    transform: translateY(-8px);
    box-shadow: 0 20px 25px -5px rgba(0, 0, 0, 0.1);
}

.product img {
    border-radius: 12px;
    height: 220px;
}

.btn {
    padding: 12px 28px;
    border-radius: 999px;
    font-weight: 600;
    transition: transform 0.2s ease, opacity 0.2s ease;
}

.btn:hover {
    transform: translateY(-2px);
}

.btn-primary { background: var(--accent); color: white; }
.btn-ghost { border: 2px solid rgba(255, 255, 255, 0.3); color: white; }

.cat-card {
    background: white;
    border-radius: var(--radius);
    padding: 24px;
    text-align: center;
    transition: all 0.3s ease;
    border: 1px solid #e2e8f0;
}

.cat-card:hover { border-color: var(--accent); transform: scale(1.05); }
