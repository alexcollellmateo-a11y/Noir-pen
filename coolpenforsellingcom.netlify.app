<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>NOIR — The Pen</title>
  <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:ital,wght@0,400;0,600;1,400&family=Inter:wght@300;400;500&display=swap" rel="stylesheet" />
  <style>
    *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }

    :root {
      --bg: #0a0a0a;
      --surface: #111111;
      --border: #1e1e1e;
      --gold: #c9a84c;
      --gold-light: #e2c47a;
      --text: #e8e8e8;
      --muted: #666666;
      --white: #ffffff;
    }

    html { scroll-behavior: smooth; }

    body {
      background: var(--bg);
      color: var(--text);
      font-family: 'Inter', sans-serif;
      font-weight: 300;
      line-height: 1.6;
      overflow-x: hidden;
    }

    /* NAV */
    nav {
      position: fixed;
      top: 0; left: 0; right: 0;
      z-index: 100;
      display: flex;
      align-items: center;
      justify-content: space-between;
      padding: 24px 60px;
      background: rgba(10,10,10,0.85);
      backdrop-filter: blur(12px);
      border-bottom: 1px solid var(--border);
    }

    .nav-logo {
      font-family: 'Playfair Display', serif;
      font-size: 1.4rem;
      letter-spacing: 0.3em;
      color: var(--gold);
      text-transform: uppercase;
    }

    .nav-cart {
      display: flex;
      align-items: center;
      gap: 8px;
      cursor: pointer;
      font-size: 0.85rem;
      letter-spacing: 0.15em;
      text-transform: uppercase;
      color: var(--text);
      transition: color 0.2s;
    }

    .nav-cart:hover { color: var(--gold); }

    .cart-count {
      background: var(--gold);
      color: #000;
      font-size: 0.7rem;
      font-weight: 500;
      width: 20px; height: 20px;
      border-radius: 50%;
      display: flex;
      align-items: center;
      justify-content: center;
    }

    /* HERO */
    .hero {
      min-height: 100vh;
      display: flex;
      align-items: center;
      justify-content: center;
      padding: 120px 60px 80px;
      position: relative;
      overflow: hidden;
    }

    .hero::before {
      content: '';
      position: absolute;
      top: 50%; left: 50%;
      transform: translate(-50%, -50%);
      width: 600px; height: 600px;
      background: radial-gradient(circle, rgba(201,168,76,0.07) 0%, transparent 70%);
      pointer-events: none;
    }

    .hero-inner {
      display: grid;
      grid-template-columns: 1fr 1fr;
      gap: 80px;
      align-items: center;
      max-width: 1100px;
      width: 100%;
    }

    .hero-visual {
      display: flex;
      align-items: center;
      justify-content: center;
      position: relative;
    }

    .pen-wrapper {
      position: relative;
      display: flex;
      align-items: center;
      justify-content: center;
      width: 320px;
      height: 320px;
    }

    .pen-glow {
      position: absolute;
      width: 200px; height: 200px;
      background: radial-gradient(circle, rgba(201,168,76,0.15) 0%, transparent 70%);
      border-radius: 50%;
      animation: pulse 3s ease-in-out infinite;
    }

    @keyframes pulse {
      0%, 100% { transform: scale(1); opacity: 0.6; }
      50% { transform: scale(1.15); opacity: 1; }
    }

    /* SVG Pen */
    .pen-svg {
      position: relative;
      z-index: 1;
      filter: drop-shadow(0 20px 60px rgba(201,168,76,0.25));
      transform: rotate(-30deg);
      animation: float 4s ease-in-out infinite;
    }

    @keyframes float {
      0%, 100% { transform: rotate(-30deg) translateY(0px); }
      50% { transform: rotate(-30deg) translateY(-12px); }
    }

    .hero-content { padding: 20px 0; }

    .hero-eyebrow {
      font-size: 0.75rem;
      letter-spacing: 0.4em;
      text-transform: uppercase;
      color: var(--gold);
      margin-bottom: 20px;
    }

    .hero-title {
      font-family: 'Playfair Display', serif;
      font-size: clamp(2.8rem, 5vw, 4.2rem);
      line-height: 1.1;
      margin-bottom: 24px;
      color: var(--white);
    }

    .hero-title em {
      font-style: italic;
      color: var(--gold);
    }

    .hero-desc {
      font-size: 1rem;
      color: var(--muted);
      line-height: 1.8;
      margin-bottom: 40px;
      max-width: 420px;
    }

    .hero-price {
      font-family: 'Playfair Display', serif;
      font-size: 2rem;
      color: var(--white);
      margin-bottom: 32px;
    }

    .hero-price span {
      font-size: 0.9rem;
      font-family: 'Inter', sans-serif;
      color: var(--muted);
      margin-left: 8px;
      font-weight: 300;
    }

    .btn-add {
      display: inline-flex;
      align-items: center;
      gap: 12px;
      background: var(--gold);
      color: #000;
      border: none;
      padding: 16px 40px;
      font-family: 'Inter', sans-serif;
      font-size: 0.85rem;
      font-weight: 500;
      letter-spacing: 0.2em;
      text-transform: uppercase;
      cursor: pointer;
      transition: background 0.25s, transform 0.2s;
      position: relative;
      overflow: hidden;
    }

    .btn-add::after {
      content: '';
      position: absolute;
      inset: 0;
      background: rgba(255,255,255,0.15);
      opacity: 0;
      transition: opacity 0.2s;
    }

    .btn-add:hover { background: var(--gold-light); transform: translateY(-2px); }
    .btn-add:hover::after { opacity: 1; }
    .btn-add:active { transform: translateY(0); }

    .btn-add.added {
      background: #2a7a4b;
      color: #fff;
    }

    /* FEATURES */
    .features {
      padding: 100px 60px;
      max-width: 1100px;
      margin: 0 auto;
    }

    .section-label {
      text-align: center;
      font-size: 0.75rem;
      letter-spacing: 0.4em;
      text-transform: uppercase;
      color: var(--gold);
      margin-bottom: 16px;
    }

    .section-title {
      text-align: center;
      font-family: 'Playfair Display', serif;
      font-size: clamp(1.8rem, 3vw, 2.6rem);
      color: var(--white);
      margin-bottom: 64px;
    }

    .features-grid {
      display: grid;
      grid-template-columns: repeat(3, 1fr);
      gap: 2px;
      background: var(--border);
    }

    .feature-card {
      background: var(--surface);
      padding: 48px 36px;
      transition: background 0.25s;
    }

    .feature-card:hover { background: #161616; }

    .feature-icon {
      width: 40px; height: 40px;
      margin-bottom: 24px;
      color: var(--gold);
    }

    .feature-name {
      font-family: 'Playfair Display', serif;
      font-size: 1.15rem;
      color: var(--white);
      margin-bottom: 12px;
    }

    .feature-desc {
      font-size: 0.9rem;
      color: var(--muted);
      line-height: 1.7;
    }

    /* SPECS */
    .specs {
      padding: 100px 60px;
      border-top: 1px solid var(--border);
    }

    .specs-inner {
      max-width: 1100px;
      margin: 0 auto;
      display: grid;
      grid-template-columns: 1fr 1fr;
      gap: 80px;
      align-items: center;
    }

    .specs-list { list-style: none; }

    .specs-list li {
      display: flex;
      justify-content: space-between;
      padding: 18px 0;
      border-bottom: 1px solid var(--border);
      font-size: 0.9rem;
    }

    .specs-list li:first-child { border-top: 1px solid var(--border); }

    .spec-key { color: var(--muted); letter-spacing: 0.05em; }
    .spec-val { color: var(--text); font-weight: 400; }

    /* FOOTER */
    footer {
      border-top: 1px solid var(--border);
      padding: 40px 60px;
      display: flex;
      align-items: center;
      justify-content: space-between;
    }

    .footer-logo {
      font-family: 'Playfair Display', serif;
      font-size: 1rem;
      letter-spacing: 0.3em;
      color: var(--gold);
      text-transform: uppercase;
    }

    .footer-copy {
      font-size: 0.8rem;
      color: var(--muted);
    }

    /* TOAST */
    .toast {
      position: fixed;
      bottom: 40px;
      right: 40px;
      background: var(--surface);
      border: 1px solid var(--gold);
      color: var(--text);
      padding: 16px 24px;
      font-size: 0.85rem;
      letter-spacing: 0.05em;
      transform: translateY(80px);
      opacity: 0;
      transition: all 0.35s cubic-bezier(0.34, 1.56, 0.64, 1);
      z-index: 200;
    }

    .toast.show {
      transform: translateY(0);
      opacity: 1;
    }

    /* CART DRAWER */
    .cart-overlay {
      position: fixed;
      inset: 0;
      background: rgba(0,0,0,0.6);
      z-index: 150;
      opacity: 0;
      pointer-events: none;
      transition: opacity 0.3s;
    }

    .cart-overlay.open { opacity: 1; pointer-events: all; }

    .cart-drawer {
      position: fixed;
      top: 0; right: 0; bottom: 0;
      width: 380px;
      background: var(--surface);
      border-left: 1px solid var(--border);
      z-index: 160;
      transform: translateX(100%);
      transition: transform 0.35s cubic-bezier(0.25, 0.46, 0.45, 0.94);
      display: flex;
      flex-direction: column;
    }

    .cart-drawer.open { transform: translateX(0); }

    .cart-header {
      padding: 32px 32px 24px;
      border-bottom: 1px solid var(--border);
      display: flex;
      align-items: center;
      justify-content: space-between;
    }

    .cart-header h2 {
      font-family: 'Playfair Display', serif;
      font-size: 1.3rem;
      color: var(--white);
      letter-spacing: 0.05em;
    }

    .cart-close {
      background: none;
      border: none;
      color: var(--muted);
      cursor: pointer;
      font-size: 1.4rem;
      line-height: 1;
      transition: color 0.2s;
    }

    .cart-close:hover { color: var(--white); }

    .cart-body {
      flex: 1;
      overflow-y: auto;
      padding: 32px;
    }

    .cart-empty {
      color: var(--muted);
      font-size: 0.9rem;
      text-align: center;
      margin-top: 60px;
    }

    .cart-item {
      display: flex;
      align-items: center;
      gap: 16px;
      padding: 16px 0;
      border-bottom: 1px solid var(--border);
    }

    .cart-item-icon {
      width: 48px; height: 48px;
      background: var(--bg);
      border: 1px solid var(--border);
      display: flex;
      align-items: center;
      justify-content: center;
      flex-shrink: 0;
    }

    .cart-item-info { flex: 1; }

    .cart-item-name {
      font-size: 0.9rem;
      color: var(--white);
      margin-bottom: 4px;
    }

    .cart-item-price {
      font-size: 0.85rem;
      color: var(--gold);
    }

    .cart-item-qty {
      display: flex;
      align-items: center;
      gap: 10px;
    }

    .qty-btn {
      background: none;
      border: 1px solid var(--border);
      color: var(--text);
      width: 28px; height: 28px;
      cursor: pointer;
      font-size: 1rem;
      display: flex;
      align-items: center;
      justify-content: center;
      transition: border-color 0.2s;
    }

    .qty-btn:hover { border-color: var(--gold); color: var(--gold); }

    .qty-num { font-size: 0.9rem; min-width: 16px; text-align: center; }

    .cart-footer {
      padding: 24px 32px 32px;
      border-top: 1px solid var(--border);
    }

    .cart-total {
      display: flex;
      justify-content: space-between;
      margin-bottom: 20px;
      font-size: 0.9rem;
      color: var(--muted);
    }

    .cart-total strong { color: var(--white); font-size: 1.1rem; }

    .btn-checkout {
      width: 100%;
      background: var(--gold);
      color: #000;
      border: none;
      padding: 16px;
      font-family: 'Inter', sans-serif;
      font-size: 0.85rem;
      font-weight: 500;
      letter-spacing: 0.2em;
      text-transform: uppercase;
      cursor: pointer;
      transition: background 0.2s;
    }

    .btn-checkout:hover { background: var(--gold-light); }

    @media (max-width: 768px) {
      nav { padding: 20px 24px; }
      .hero { padding: 100px 24px 60px; }
      .hero-inner { grid-template-columns: 1fr; gap: 40px; text-align: center; }
      .hero-desc { margin: 0 auto 40px; }
      .hero-visual { order: -1; }
      .features { padding: 60px 24px; }
      .features-grid { grid-template-columns: 1fr; }
      .specs { padding: 60px 24px; }
      .specs-inner { grid-template-columns: 1fr; gap: 40px; }
      footer { padding: 32px 24px; flex-direction: column; gap: 12px; text-align: center; }
      .cart-drawer { width: 100%; }
    }
  </style>
</head>
<body>

  <!-- NAV -->
  <nav>
    <div class="nav-logo">Noir</div>
    <div class="nav-cart" onclick="openCart()">
      <svg width="18" height="18" fill="none" stroke="currentColor" stroke-width="1.5" viewBox="0 0 24 24">
        <path d="M6 2L3 6v14a2 2 0 002 2h14a2 2 0 002-2V6l-3-4z"/><line x1="3" y1="6" x2="21" y2="6"/><path d="M16 10a4 4 0 01-8 0"/>
      </svg>
      Cart
      <div class="cart-count" id="cartCount">0</div>
    </div>
  </nav>

  <!-- HERO -->
  <section class="hero">
    <div class="hero-inner">
      <div class="hero-visual">
        <div class="pen-wrapper">
          <div class="pen-glow"></div>
          <svg class="pen-svg" width="220" height="220" viewBox="0 0 220 220" fill="none" xmlns="http://www.w3.org/2000/svg">
            <!-- Pen body -->
            <rect x="80" y="30" width="30" height="140" rx="6" fill="url(#penBody)" />
            <!-- Clip -->
            <rect x="103" y="28" width="5" height="100" rx="2.5" fill="url(#clipGrad)" />
            <!-- Cap top -->
            <rect x="80" y="24" width="30" height="14" rx="6" fill="url(#capTop)" />
            <!-- Grip section -->
            <rect x="80" y="148" width="30" height="20" rx="3" fill="url(#grip)" />
            <!-- Nib base -->
            <rect x="85" y="168" width="20" height="10" rx="2" fill="url(#nibBase)" />
            <!-- Nib tip -->
            <polygon points="95,200 87,178 103,178" fill="url(#nibTip)" />
            <!-- Nib slit -->
            <line x1="95" y1="180" x2="95" y2="198" stroke="rgba(0,0,0,0.3)" stroke-width="1" />
            <!-- Ink window -->
            <rect x="86" y="80" width="5" height="30" rx="2" fill="rgba(30,60,100,0.6)" />
            <!-- Ring accents -->
            <rect x="80" y="36" width="30" height="3" rx="1" fill="url(#ring)" />
            <rect x="80" y="145" width="30" height="3" rx="1" fill="url(#ring)" />
            <rect x="80" y="165" width="30" height="3" rx="1" fill="url(#ring)" />

            <defs>
              <linearGradient id="penBody" x1="80" y1="0" x2="110" y2="0" gradientUnits="userSpaceOnUse">
                <stop offset="0%" stop-color="#1a1a1a"/>
                <stop offset="40%" stop-color="#2e2e2e"/>
                <stop offset="100%" stop-color="#111111"/>
              </linearGradient>
              <linearGradient id="clipGrad" x1="0" y1="0" x2="0" y2="1" gradientUnits="objectBoundingBox">
                <stop offset="0%" stop-color="#c9a84c"/>
                <stop offset="100%" stop-color="#8a6d28"/>
              </linearGradient>
              <linearGradient id="capTop" x1="80" y1="0" x2="110" y2="0" gradientUnits="userSpaceOnUse">
                <stop offset="0%" stop-color="#222222"/>
                <stop offset="50%" stop-color="#3a3a3a"/>
                <stop offset="100%" stop-color="#1a1a1a"/>
              </linearGradient>
              <linearGradient id="grip" x1="80" y1="0" x2="110" y2="0" gradientUnits="userSpaceOnUse">
                <stop offset="0%" stop-color="#151515"/>
                <stop offset="50%" stop-color="#252525"/>
                <stop offset="100%" stop-color="#101010"/>
              </linearGradient>
              <linearGradient id="nibBase" x1="80" y1="0" x2="110" y2="0" gradientUnits="userSpaceOnUse">
                <stop offset="0%" stop-color="#b8962e"/>
                <stop offset="50%" stop-color="#e2c47a"/>
                <stop offset="100%" stop-color="#9a7a24"/>
              </linearGradient>
              <linearGradient id="nibTip" x1="87" y1="178" x2="103" y2="178" gradientUnits="userSpaceOnUse">
                <stop offset="0%" stop-color="#a07820"/>
                <stop offset="50%" stop-color="#d4a83c"/>
                <stop offset="100%" stop-color="#8a6418"/>
              </linearGradient>
              <linearGradient id="ring" x1="80" y1="0" x2="110" y2="0" gradientUnits="userSpaceOnUse">
                <stop offset="0%" stop-color="#9a7a24"/>
                <stop offset="50%" stop-color="#e2c47a"/>
                <stop offset="100%" stop-color="#9a7a24"/>
              </linearGradient>
            </defs>
          </svg>
        </div>
      </div>

      <div class="hero-content">
        <p class="hero-eyebrow">Limited Edition · Handcrafted</p>
        <h1 class="hero-title">The Art of<br/><em>Writing</em></h1>
        <p class="hero-desc">
          Precision-engineered for those who believe every word deserves to be written beautifully.
          The Noir pen pairs a matte obsidian body with a 24k gold-plated nib — a tool as enduring as your ideas.
        </p>
        <div class="hero-price">$129 <span>Free worldwide shipping</span></div>
        <button class="btn-add" id="addBtn" onclick="addToCart()">
          <svg width="16" height="16" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
            <circle cx="9" cy="21" r="1"/><circle cx="20" cy="21" r="1"/>
            <path d="M1 1h4l2.68 13.39a2 2 0 001.99 1.61h9.72a2 2 0 001.98-1.71L23 6H6"/>
          </svg>
          Add to Cart
        </button>
      </div>
    </div>
  </section>

  <!-- FEATURES -->
  <section class="features">
    <p class="section-label">Craftsmanship</p>
    <h2 class="section-title">Built Without Compromise</h2>
    <div class="features-grid">
      <div class="feature-card">
        <svg class="feature-icon" fill="none" stroke="currentColor" stroke-width="1.5" viewBox="0 0 24 24">
          <path d="M12 2l3.09 6.26L22 9.27l-5 4.87 1.18 6.88L12 17.77l-6.18 3.25L7 14.14 2 9.27l6.91-1.01L12 2z"/>
        </svg>
        <h3 class="feature-name">24k Gold Nib</h3>
        <p class="feature-desc">A hand-tuned nib in 24-karat gold. Glides with precisely the right resistance — responsive to pressure, consistent in line.</p>
      </div>
      <div class="feature-card">
        <svg class="feature-icon" fill="none" stroke="currentColor" stroke-width="1.5" viewBox="0 0 24 24">
          <circle cx="12" cy="12" r="10"/><path d="M12 6v6l4 2"/>
        </svg>
        <h3 class="feature-name">Lifetime Guarantee</h3>
        <p class="feature-desc">Every Noir pen is made to outlast trends. If anything ever fails, we repair or replace it — no questions, no deadline.</p>
      </div>
      <div class="feature-card">
        <svg class="feature-icon" fill="none" stroke="currentColor" stroke-width="1.5" viewBox="0 0 24 24">
          <path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"/>
        </svg>
        <h3 class="feature-name">Matte Obsidian Body</h3>
        <p class="feature-desc">CNC-machined resin in a deep matte black finish. Weighted for balance. Smooth enough for hours of writing without fatigue.</p>
      </div>
    </div>
  </section>

  <!-- SPECS -->
  <section class="specs">
    <div class="specs-inner">
      <div>
        <p class="section-label">Details</p>
        <h2 class="section-title" style="text-align:left">Specifications</h2>
        <ul class="specs-list">
          <li><span class="spec-key">Material</span><span class="spec-val">Machined resin + brass</span></li>
          <li><span class="spec-key">Nib</span><span class="spec-val">24k gold-plated, medium</span></li>
          <li><span class="spec-key">Length (capped)</span><span class="spec-val">143 mm</span></li>
          <li><span class="spec-key">Weight</span><span class="spec-val">28g</span></li>
          <li><span class="spec-key">Fill system</span><span class="spec-val">Cartridge / converter</span></li>
          <li><span class="spec-key">Ink window</span><span class="spec-val">Yes</span></li>
          <li><span class="spec-key">Origin</span><span class="spec-val">Handcrafted in Paris</span></li>
        </ul>
      </div>
      <div>
        <p class="section-label">In the Box</p>
        <h2 class="section-title" style="text-align:left">What You Receive</h2>
        <ul class="specs-list">
          <li><span class="spec-key">Noir Fountain Pen</span><span class="spec-val">×1</span></li>
          <li><span class="spec-key">Ink converter</span><span class="spec-val">×1</span></li>
          <li><span class="spec-key">Ink cartridges (black)</span><span class="spec-val">×3</span></li>
          <li><span class="spec-key">Microfiber cloth</span><span class="spec-val">×1</span></li>
          <li><span class="spec-key">Magnetic gift box</span><span class="spec-val">×1</span></li>
          <li><span class="spec-key">Certificate of authenticity</span><span class="spec-val">×1</span></li>
        </ul>
      </div>
    </div>
  </section>

  <!-- FOOTER -->
  <footer>
    <div class="footer-logo">Noir</div>
    <div class="footer-copy">© 2026 Noir. All rights reserved.</div>
  </footer>

  <!-- TOAST -->
  <div class="toast" id="toast">Added to cart — 1 × Noir Pen</div>

  <!-- CART OVERLAY -->
  <div class="cart-overlay" id="cartOverlay" onclick="closeCart()"></div>

  <!-- CART DRAWER -->
  <div class="cart-drawer" id="cartDrawer">
    <div class="cart-header">
      <h2>Your Cart</h2>
      <button class="cart-close" onclick="closeCart()">×</button>
    </div>
    <div class="cart-body" id="cartBody">
      <p class="cart-empty">Your cart is empty.</p>
    </div>
    <div class="cart-footer" id="cartFooter" style="display:none">
      <div class="cart-total">
        <span>Total</span>
        <strong id="cartTotal">$0</strong>
      </div>
      <button class="btn-checkout">Proceed to Checkout</button>
    </div>
  </div>

  <script>
    const PRICE = 129;
    let qty = 0;

    function addToCart() {
      qty++;
      updateCart();
      showToast();
      const btn = document.getElementById('addBtn');
      btn.textContent = '✓  Added';
      btn.classList.add('added');
      setTimeout(() => {
        btn.innerHTML = `<svg width="16" height="16" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><circle cx="9" cy="21" r="1"/><circle cx="20" cy="21" r="1"/><path d="M1 1h4l2.68 13.39a2 2 0 001.99 1.61h9.72a2 2 0 001.98-1.71L23 6H6"/></svg> Add to Cart`;
        btn.classList.remove('added');
      }, 1800);
    }

    function updateCart() {
      document.getElementById('cartCount').textContent = qty;

      const body = document.getElementById('cartBody');
      const footer = document.getElementById('cartFooter');

      if (qty === 0) {
        body.innerHTML = '<p class="cart-empty">Your cart is empty.</p>';
        footer.style.display = 'none';
        return;
      }

      body.innerHTML = `
        <div class="cart-item">
          <div class="cart-item-icon">
            <svg width="24" height="24" viewBox="0 0 220 220" fill="none">
              <rect x="80" y="30" width="30" height="140" rx="6" fill="#2e2e2e"/>
              <rect x="103" y="28" width="5" height="100" rx="2.5" fill="#c9a84c"/>
              <polygon points="95,200 87,178 103,178" fill="#d4a83c"/>
              <rect x="80" y="36" width="30" height="3" rx="1" fill="#c9a84c"/>
            </svg>
          </div>
          <div class="cart-item-info">
            <div class="cart-item-name">Noir Fountain Pen</div>
            <div class="cart-item-price">$${PRICE}</div>
          </div>
          <div class="cart-item-qty">
            <button class="qty-btn" onclick="changeQty(-1)">−</button>
            <span class="qty-num" id="qtyNum">${qty}</span>
            <button class="qty-btn" onclick="changeQty(1)">+</button>
          </div>
        </div>`;

      footer.style.display = 'block';
      document.getElementById('cartTotal').textContent = `$${qty * PRICE}`;
    }

    function changeQty(delta) {
      qty = Math.max(0, qty + delta);
      updateCart();
    }

    function openCart() {
      document.getElementById('cartDrawer').classList.add('open');
      document.getElementById('cartOverlay').classList.add('open');
      document.body.style.overflow = 'hidden';
    }

    function closeCart() {
      document.getElementById('cartDrawer').classList.remove('open');
      document.getElementById('cartOverlay').classList.remove('open');
      document.body.style.overflow = '';
    }

    function showToast() {
      const t = document.getElementById('toast');
      t.textContent = `Added to cart — ${qty} × Noir Pen`;
      t.classList.add('show');
      setTimeout(() => t.classList.remove('show'), 2800);
    }
  </script>
</body>
</html>
