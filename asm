<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Subramani | MBA Finance Portfolio</title>
  <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;700;900&family=Inter:wght@300;400;500;600&family=Space+Mono&display=swap" rel="stylesheet"/>
  <style>
    *, *::before, *::after { margin: 0; padding: 0; box-sizing: border-box; }
 
    :root {
      --navy:    #0B1F3A;
      --teal:    #0E6B6B;
      --gold:    #C9A84C;
      --cream:   #F5F0E8;
      --smoke:   #E8EDF2;
      --text:    #1A2B3C;
      --muted:   #6B7A8D;
    }
 
    html { scroll-behavior: smooth; }
 
    body {
      font-family: 'Inter', sans-serif;
      background: var(--cream);
      color: var(--text);
      overflow-x: hidden;
    }
 
    /* ── NAV ── */
    nav {
      position: fixed; top: 0; width: 100%; z-index: 100;
      display: flex; align-items: center; justify-content: space-between;
      padding: 1.1rem 5vw;
      background: rgba(11,31,58,0.95);
      backdrop-filter: blur(10px);
      border-bottom: 1px solid rgba(201,168,76,0.25);
    }
    .nav-logo {
      font-family: 'Playfair Display', serif;
      font-size: 1.3rem; color: var(--gold); letter-spacing: .04em;
    }
    .nav-links { display: flex; gap: 2rem; list-style: none; }
    .nav-links a {
      color: var(--smoke); font-size: .85rem; letter-spacing: .08em;
      text-transform: uppercase; text-decoration: none;
      transition: color .25s;
    }
    .nav-links a:hover { color: var(--gold); }
 
    /* ── HERO ── */
    #hero {
      min-height: 100vh;
      display: flex; align-items: center; justify-content: center;
      position: relative; overflow: hidden;
      background: var(--navy);
    }
 
    /* SVG financial grid background */
    .hero-bg {
      position: absolute; inset: 0;
      background-image:
        url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='80' height='80'%3E%3Crect width='80' height='80' fill='none'/%3E%3Cpath d='M80 0L0 80M0 0l80 80' stroke='%230E6B6B' stroke-width='.3' opacity='.4'/%3E%3Cline x1='40' y1='0' x2='40' y2='80' stroke='%23C9A84C' stroke-width='.2' opacity='.2'/%3E%3Cline x1='0' y1='40' x2='80' y2='40' stroke='%23C9A84C' stroke-width='.2' opacity='.2'/%3E%3C/svg%3E");
      opacity: .6;
    }
 
    /* Candlestick chart illustration */
    .chart-art {
      position: absolute; right: 5vw; bottom: 8vh;
      opacity: .08;
    }
 
    /* Globe silhouette */
    .globe-art {
      position: absolute; left: -80px; top: 50%;
      transform: translateY(-50%);
      width: 420px; height: 420px;
      border-radius: 50%;
      border: 1px solid rgba(201,168,76,.3);
      box-shadow: 0 0 0 40px rgba(14,107,107,.04),
                  0 0 0 80px rgba(14,107,107,.03),
                  0 0 0 120px rgba(14,107,107,.02);
    }
 
    .hero-content {
      position: relative; z-index: 2;
      text-align: center; padding: 2rem;
    }
    .hero-eyebrow {
      font-family: 'Space Mono', monospace;
      font-size: .78rem; color: var(--teal);
      letter-spacing: .18em; text-transform: uppercase;
      margin-bottom: 1.2rem;
    }
    .hero-name {
      font-family: 'Playfair Display', serif;
      font-size: clamp(3.5rem, 9vw, 7rem);
      color: #fff;
      line-height: 1; letter-spacing: -.02em;
      margin-bottom: .4rem;
    }
    .hero-name span { color: var(--gold); }
    .hero-title {
      font-size: clamp(1rem, 2.5vw, 1.4rem);
      color: var(--smoke); font-weight: 300; letter-spacing: .06em;
      margin-bottom: 2.2rem;
    }
    .hero-cta {
      display: inline-flex; gap: 1rem; flex-wrap: wrap; justify-content: center;
    }
    .btn {
      padding: .75rem 2rem; border-radius: 3px;
      font-size: .85rem; font-weight: 600; letter-spacing: .08em;
      text-decoration: none; text-transform: uppercase;
      transition: all .25s;
    }
    .btn-gold {
      background: var(--gold); color: var(--navy);
    }
    .btn-gold:hover { background: #e0bc5a; transform: translateY(-2px); }
    .btn-outline {
      border: 1px solid rgba(255,255,255,.4); color: #fff;
    }
    .btn-outline:hover { border-color: var(--gold); color: var(--gold); transform: translateY(-2px); }
 
    /* Scroll indicator */
    .scroll-hint {
      position: absolute; bottom: 2.5rem; left: 50%; transform: translateX(-50%);
      display: flex; flex-direction: column; align-items: center; gap: .4rem;
      color: var(--muted); font-size: .7rem; letter-spacing: .12em; text-transform: uppercase;
      animation: bounce 2s infinite;
    }
    .scroll-hint::after {
      content: ''; display: block; width: 1px; height: 40px;
      background: linear-gradient(to bottom, var(--gold), transparent);
    }
    @keyframes bounce {
      0%,100% { transform: translateX(-50%) translateY(0); }
      50%      { transform: translateX(-50%) translateY(6px); }
    }
 
    /* ── SECTION BASE ── */
    section { padding: 7rem 5vw; }
    .section-label {
      font-family: 'Space Mono', monospace;
      font-size: .72rem; color: var(--teal);
      letter-spacing: .18em; text-transform: uppercase;
      margin-bottom: .8rem;
    }
    .section-heading {
      font-family: 'Playfair Display', serif;
      font-size: clamp(2rem, 4vw, 3rem);
      color: var(--navy); line-height: 1.15;
      margin-bottom: 1rem;
    }
    .divider {
      width: 48px; height: 3px;
      background: linear-gradient(90deg, var(--gold), var(--teal));
      margin-bottom: 2.5rem;
    }
    .two-col {
      display: grid; grid-template-columns: 1fr 1fr; gap: 4rem;
      align-items: start;
    }
 
    /* ── ABOUT ── */
    #about { background: #fff; }
    .about-text p {
      font-size: 1.05rem; line-height: 1.85;
      color: var(--text); margin-bottom: 1.2rem;
    }
    .about-text p strong { color: var(--teal); }
 
    /* Stats strip */
    .stats-strip {
      display: flex; gap: 1.5rem; flex-wrap: wrap; margin-top: 2rem;
    }
    .stat-box {
      flex: 1; min-width: 110px;
      padding: 1.4rem 1rem;
      background: var(--navy);
      border-bottom: 3px solid var(--gold);
      text-align: center;
    }
    .stat-number {
      font-family: 'Playfair Display', serif;
      font-size: 2rem; color: var(--gold);
    }
    .stat-label {
      font-size: .72rem; color: var(--smoke);
      letter-spacing: .1em; text-transform: uppercase;
      margin-top: .3rem;
    }
 
    /* Finance illustration right side */
    .about-visual {
      position: relative;
    }
    .about-card {
      background: var(--navy);
      border: 1px solid rgba(201,168,76,.25);
      border-radius: 4px;
      padding: 2rem;
      position: relative;
      overflow: hidden;
    }
    .about-card::before {
      content: '';
      position: absolute; top: -40px; right: -40px;
      width: 180px; height: 180px;
      border-radius: 50%;
      background: radial-gradient(circle, rgba(14,107,107,.35), transparent 70%);
    }
    .about-card-label {
      font-family: 'Space Mono', monospace;
      font-size: .68rem; color: var(--gold);
      letter-spacing: .15em; text-transform: uppercase;
      margin-bottom: 1.2rem;
    }
    .ticker-row {
      display: flex; justify-content: space-between; align-items: center;
      padding: .6rem 0; border-bottom: 1px solid rgba(255,255,255,.07);
    }
    .ticker-name { color: var(--smoke); font-size: .88rem; }
    .ticker-val  { font-family: 'Space Mono', monospace; font-size: .88rem; }
    .green { color: #4ECB71; }
    .red   { color: #E05C5C; }
 
    /* objective box */
    .objective-box {
      margin-top: 1.5rem;
      padding: 1.5rem;
      background: rgba(14,107,107,.08);
      border-left: 3px solid var(--teal);
      font-style: italic;
      line-height: 1.8;
      color: var(--text);
      font-size: .95rem;
    }
 
    /* ── EDUCATION ── */
    #education { background: var(--smoke); }
    .timeline { position: relative; padding-left: 2.5rem; }
    .timeline::before {
      content: ''; position: absolute;
      left: 0; top: 4px; bottom: 0; width: 2px;
      background: linear-gradient(to bottom, var(--gold), var(--teal), transparent);
    }
    .timeline-item {
      position: relative; margin-bottom: 3rem;
    }
    .timeline-dot {
      position: absolute; left: -2.8rem; top: 4px;
      width: 14px; height: 14px; border-radius: 50%;
      background: var(--gold); border: 2px solid var(--navy);
      box-shadow: 0 0 0 4px rgba(201,168,76,.2);
    }
    .timeline-year {
      font-family: 'Space Mono', monospace;
      font-size: .72rem; color: var(--teal);
      letter-spacing: .1em; margin-bottom: .4rem;
    }
    .timeline-degree {
      font-family: 'Playfair Display', serif;
      font-size: 1.2rem; color: var(--navy);
      margin-bottom: .2rem;
    }
    .timeline-school { color: var(--muted); font-size: .9rem; }
    .timeline-pct {
      display: inline-block; margin-top: .6rem;
      padding: .25rem .8rem;
      background: var(--navy); color: var(--gold);
      font-family: 'Space Mono', monospace; font-size: .78rem;
      border-radius: 2px;
    }
 
    /* ── SKILLS ── */
    #skills { background: var(--navy); }
    #skills .section-heading { color: var(--cream); }
    #skills .section-label { color: var(--teal); }
 
    .skills-grid {
      display: grid; grid-template-columns: repeat(auto-fill, minmax(240px, 1fr));
      gap: 1.5rem;
    }
    .skill-card {
      background: rgba(255,255,255,.04);
      border: 1px solid rgba(201,168,76,.15);
      border-radius: 4px; padding: 1.5rem;
      transition: border-color .25s, transform .25s;
    }
    .skill-card:hover { border-color: var(--gold); transform: translateY(-4px); }
    .skill-card-icon { font-size: 1.8rem; margin-bottom: .8rem; }
    .skill-card-title {
      font-family: 'Playfair Display', serif;
      color: var(--cream); font-size: 1rem; margin-bottom: .6rem;
    }
    .skill-card p { color: var(--muted); font-size: .85rem; line-height: 1.7; }
 
    /* Bar skills */
    .bar-skills { margin-top: 2.5rem; }
    .bar-item { margin-bottom: 1.4rem; }
    .bar-top { display: flex; justify-content: space-between; margin-bottom: .4rem; }
    .bar-name { color: var(--smoke); font-size: .88rem; }
    .bar-pct  { font-family: 'Space Mono', monospace; color: var(--gold); font-size: .78rem; }
    .bar-track {
      height: 4px; background: rgba(255,255,255,.1); border-radius: 2px; overflow: hidden;
    }
    .bar-fill {
      height: 100%;
      background: linear-gradient(90deg, var(--teal), var(--gold));
      border-radius: 2px;
    }
 
    /* ── EXPERIENCE ── */
    #experience { background: #fff; }
    .exp-card {
      background: var(--cream); border-left: 4px solid var(--gold);
      padding: 2rem; margin-bottom: 2rem; border-radius: 0 4px 4px 0;
      position: relative;
    }
    .exp-company {
      font-family: 'Playfair Display', serif;
      font-size: 1.3rem; color: var(--navy); margin-bottom: .3rem;
    }
    .exp-role { color: var(--teal); font-size: .9rem; font-weight: 500; margin-bottom: .8rem; }
    .exp-card ul { padding-left: 1.2rem; }
    .exp-card li { font-size: .92rem; line-height: 1.8; color: var(--text); margin-bottom: .3rem; }
 
    /* Research highlight */
    .research-card {
      background: var(--navy); color: var(--smoke);
      padding: 2rem; border-radius: 4px;
      border-top: 3px solid var(--teal);
    }
    .research-card h3 {
      font-family: 'Playfair Display', serif;
      font-size: 1.15rem; color: var(--gold); margin-bottom: .8rem;
    }
    .research-card p { font-size: .92rem; line-height: 1.8; }
 
    /* ── CERTIFICATIONS ── */
    #certifications { background: var(--smoke); }
    .cert-grid {
      display: grid; grid-template-columns: repeat(auto-fill, minmax(220px, 1fr));
      gap: 1.2rem;
    }
    .cert-item {
      background: #fff; border-radius: 4px; padding: 1.4rem;
      display: flex; align-items: flex-start; gap: 1rem;
      border-bottom: 3px solid transparent;
      transition: border-color .25s, transform .25s;
      box-shadow: 0 1px 4px rgba(0,0,0,.06);
    }
    .cert-item:hover { border-color: var(--teal); transform: translateY(-3px); }
    .cert-icon { font-size: 1.6rem; flex-shrink: 0; }
    .cert-name { font-weight: 600; font-size: .9rem; color: var(--navy); line-height: 1.4; }
    .cert-year { font-family: 'Space Mono', monospace; font-size: .72rem; color: var(--muted); margin-top: .3rem; }
 
    /* ── ACHIEVEMENTS ── */
    #achievements { background: #fff; }
    .ach-list { display: flex; flex-direction: column; gap: 1.2rem; }
    .ach-item {
      display: flex; gap: 1.2rem; align-items: flex-start;
      padding: 1.2rem 1.4rem;
      background: var(--cream); border-radius: 4px;
      border-right: 3px solid var(--gold);
    }
    .ach-badge {
      width: 42px; height: 42px; border-radius: 50%;
      background: var(--navy); color: var(--gold);
      display: flex; align-items: center; justify-content: center;
      font-size: 1.1rem; flex-shrink: 0;
    }
    .ach-text { font-size: .95rem; line-height: 1.7; color: var(--text); }
 
    /* ── CONTACT ── */
    #contact {
      background: var(--navy);
      position: relative; overflow: hidden;
    }
    #contact::before {
      content: '';
      position: absolute; inset: 0;
      background-image:
        url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='100' height='100'%3E%3Ccircle cx='50' cy='50' r='40' fill='none' stroke='%230E6B6B' stroke-width='.4' opacity='.3'/%3E%3Ccircle cx='50' cy='50' r='25' fill='none' stroke='%23C9A84C' stroke-width='.3' opacity='.2'/%3E%3C/svg%3E");
      background-size: 160px 160px;
      opacity: .4;
    }
    #contact .section-heading { color: var(--cream); }
    #contact .divider { margin-left: 0; }
 
    .contact-wrap {
      position: relative; z-index: 2;
      display: grid; grid-template-columns: 1fr 1fr; gap: 4rem; align-items: center;
    }
    .contact-intro p {
      color: rgba(245,240,232,.75); font-size: 1rem; line-height: 1.85;
      margin-bottom: 1.5rem;
    }
    .contact-details { display: flex; flex-direction: column; gap: 1rem; }
    .contact-row {
      display: flex; align-items: center; gap: 1rem;
      color: var(--smoke); font-size: .92rem;
    }
    .contact-row-icon {
      width: 38px; height: 38px;
      background: rgba(201,168,76,.12);
      border: 1px solid rgba(201,168,76,.3);
      border-radius: 3px;
      display: flex; align-items: center; justify-content: center;
      font-size: 1rem; flex-shrink: 0;
    }
    .contact-row a { color: var(--smoke); text-decoration: none; transition: color .2s; }
    .contact-row a:hover { color: var(--gold); }
 
    /* Email CTA card */
    .email-cta-card {
      background: rgba(255,255,255,.04);
      border: 1px solid rgba(201,168,76,.2);
      border-radius: 4px; padding: 2.5rem;
      text-align: center;
    }
    .email-cta-card p {
      color: rgba(245,240,232,.65); font-size: .9rem;
      margin-bottom: 1.8rem; line-height: 1.7;
    }
    .email-cta-card .btn-gold { display: inline-block; font-size: .9rem; }
    .email-cta-heading {
      font-family: 'Playfair Display', serif;
      color: var(--cream); font-size: 1.5rem;
      margin-bottom: .8rem;
    }
 
    /* ── FOOTER ── */
    footer {
      background: #060f1c;
      text-align: center; padding: 1.8rem 5vw;
      color: var(--muted); font-size: .8rem; letter-spacing: .05em;
    }
    footer span { color: var(--gold); }
 
    /* ── RESPONSIVE ── */
    @media (max-width: 768px) {
      .two-col, .contact-wrap { grid-template-columns: 1fr; gap: 2.5rem; }
      .nav-links { display: none; }
    }
  </style>
</head>
<body>
 
<!-- NAV -->
<nav>
  <div class="nav-logo">S. Subramani</div>
  <ul class="nav-links">
    <li><a href="#about">About</a></li>
    <li><a href="#education">Education</a></li>
    <li><a href="#skills">Skills</a></li>
    <li><a href="#experience">Experience</a></li>
    <li><a href="#certifications">Certifications</a></li>
    <li><a href="#contact">Contact</a></li>
  </ul>
</nav>
 
<!-- HERO -->
<section id="hero">
  <div class="hero-bg"></div>
  <div class="globe-art"></div>
 
  <!-- Candlestick SVG art -->
  <svg class="chart-art" width="320" height="260" viewBox="0 0 320 260" xmlns="http://www.w3.org/2000/svg">
    <line x1="0" y1="200" x2="320" y2="200" stroke="#C9A84C" stroke-width="1"/>
    <!-- candles -->
    <line x1="30"  y1="80"  x2="30"  y2="170" stroke="#C9A84C" stroke-width="1.5"/>
    <rect x="22" y="100" width="16" height="50" fill="#4ECB71"/>
    <line x1="70"  y1="70"  x2="70"  y2="165" stroke="#C9A84C" stroke-width="1.5"/>
    <rect x="62" y="90"  width="16" height="60" fill="#E05C5C"/>
    <line x1="110" y1="60"  x2="110" y2="155" stroke="#C9A84C" stroke-width="1.5"/>
    <rect x="102" y="80" width="16" height="55" fill="#4ECB71"/>
    <line x1="150" y1="50"  x2="150" y2="150" stroke="#C9A84C" stroke-width="1.5"/>
    <rect x="142" y="70" width="16" height="60" fill="#4ECB71"/>
    <line x1="190" y1="65"  x2="190" y2="160" stroke="#C9A84C" stroke-width="1.5"/>
    <rect x="182" y="85" width="16" height="50" fill="#E05C5C"/>
    <line x1="230" y1="45"  x2="230" y2="145" stroke="#C9A84C" stroke-width="1.5"/>
    <rect x="222" y="60" width="16" height="60" fill="#4ECB71"/>
    <line x1="270" y1="35"  x2="270" y2="135" stroke="#C9A84C" stroke-width="1.5"/>
    <rect x="262" y="50" width="16" height="65" fill="#4ECB71"/>
    <!-- trend line -->
    <polyline points="30,125 70,120 110,107 150,100 190,110 230,85 270,75"
      fill="none" stroke="#C9A84C" stroke-width="1.5" stroke-dasharray="4 2"/>
  </svg>
 
  <div class="hero-content">
    <div class="hero-eyebrow">MBA · Finance · Capital Markets</div>
    <h1 class="hero-name">S. <span>Subramani</span></h1>
    <p class="hero-title">Master of Business Administration — Pursuing</p>
    <div class="hero-cta">
      <a href="#about" class="btn btn-gold">Explore Portfolio</a>
      <a href="mailto:Subramani.asm.2003@gmail.com" class="btn btn-outline">Email Me</a>
    </div>
  </div>
  <div class="scroll-hint">Scroll</div>
</section>
 
<!-- ABOUT -->
<section id="about">
  <div class="two-col">
    <div>
      <p class="section-label">Who I Am</p>
      <h2 class="section-heading">Finance-Driven<br/>MBA Candidate</h2>
      <div class="divider"></div>
      <div class="about-text">
        <p>I'm <strong>Subramani</strong>, a passionate MBA student at <strong>Vivekananda Institute of Management Studies</strong>, specialising in finance, trading operations, and investment management.</p>
        <p>With a strong academic foundation in <strong>Commerce</strong> and hands-on exposure through internships in investment and stock market operations, I bridge theoretical knowledge with real-world financial acumen.</p>
        <p>My goal is to leverage market knowledge and client service skills to optimise trading operations and drive organisational growth in a fast-paced environment.</p>
      </div>
      <div class="stats-strip">
        <div class="stat-box"><div class="stat-number">70.2%</div><div class="stat-label">MBA Score</div></div>
        <div class="stat-box"><div class="stat-number">77.7%</div><div class="stat-label">B.Com Score</div></div>
        <div class="stat-box"><div class="stat-number">6+</div><div class="stat-label">Certifications</div></div>
        <div class="stat-box"><div class="stat-number">2026</div><div class="stat-label">Graduating</div></div>
      </div>
    </div>
    <div class="about-visual">
      <div class="about-card">
        <div class="about-card-label">Market Watch · Live Tracker</div>
        <div class="ticker-row"><span class="ticker-name">NIFTY 50</span><span class="ticker-val green">▲ 24,561</span></div>
        <div class="ticker-row"><span class="ticker-name">SENSEX</span><span class="ticker-val green">▲ 80,342</span></div>
        <div class="ticker-row"><span class="ticker-name">BANK NIFTY</span><span class="ticker-val red">▼ 51,210</span></div>
        <div class="ticker-row"><span class="ticker-name">MIDCAP 100</span><span class="ticker-val green">▲ 56,980</span></div>
      </div>
      <div class="objective-box">
        "To leverage my finance background, market knowledge, and client service skills to optimise trading operations and drive organisational growth in a fast-paced environment."
      </div>
    </div>
  </div>
</section>
 
<!-- EDUCATION -->
<section id="education">
  <p class="section-label">Academic Background</p>
  <h2 class="section-heading">Educational Journey</h2>
  <div class="divider"></div>
  <div class="timeline">
    <div class="timeline-item">
      <div class="timeline-dot"></div>
      <div class="timeline-year">2024 – 2026 (Pursuing)</div>
      <div class="timeline-degree">Master of Business Administration</div>
      <div class="timeline-school">Vivekananda Institute of Management Studies</div>
      <span class="timeline-pct">70.2%</span>
    </div>
    <div class="timeline-item">
      <div class="timeline-dot"></div>
      <div class="timeline-year">2021 – 2024</div>
      <div class="timeline-degree">Bachelor of Commerce (B.Com)</div>
      <div class="timeline-school">Kamaraj College</div>
      <span class="timeline-pct">77.7%</span>
    </div>
    <div class="timeline-item">
      <div class="timeline-dot"></div>
      <div class="timeline-year">2021 · Class XII</div>
      <div class="timeline-degree">Higher Secondary Education</div>
      <div class="timeline-school">B.M.C Matric Higher Secondary School</div>
      <span class="timeline-pct">74.8%</span>
    </div>
    <div class="timeline-item">
      <div class="timeline-dot"></div>
      <div class="timeline-year">2019 · Class X</div>
      <div class="timeline-degree">Secondary Education</div>
      <div class="timeline-school">B.M.C Matric Higher Secondary School</div>
      <span class="timeline-pct">64%</span>
    </div>
  </div>
</section>
 
<!-- SKILLS -->
<section id="skills">
  <p class="section-label">Capabilities</p>
  <h2 class="section-heading">Skills & Expertise</h2>
  <div class="divider"></div>
  <div class="skills-grid">
    <div class="skill-card">
      <div class="skill-card-icon">📊</div>
      <div class="skill-card-title">Financial Analysis</div>
      <p>Investment research, stock market operations, and financial services with exposure through KK Investments internship.</p>
    </div>
    <div class="skill-card">
      <div class="skill-card-icon">🧾</div>
      <div class="skill-card-title">Tally & MS Office</div>
      <p>Proficient in accounting software Tally and the Microsoft Office suite for business reporting and analysis.</p>
    </div>
    <div class="skill-card">
      <div class="skill-card-icon">📈</div>
      <div class="skill-card-title">IBM SPSS</div>
      <p>Statistical analysis and data interpretation for academic research and business decision-making.</p>
    </div>
    <div class="skill-card">
      <div class="skill-card-icon">🌐</div>
      <div class="skill-card-title">Digital Marketing</div>
      <p>Understanding of online marketing strategies including SEO, social media, and digital campaign management.</p>
    </div>
    <div class="skill-card">
      <div class="skill-card-icon">⌨️</div>
      <div class="skill-card-title">Typewriting</div>
      <p>Certified typewriting in both English and Tamil at Higher grade, demonstrating technical proficiency.</p>
    </div>
    <div class="skill-card">
      <div class="skill-card-icon">🤝</div>
      <div class="skill-card-title">Leadership & Teamwork</div>
      <p>Proven leadership as NSS Volunteer Leader. Strong communication, time management, and problem-solving skills.</p>
    </div>
  </div>
  <div class="bar-skills" style="max-width:480px; margin-top:3rem;">
    <div class="bar-item">
      <div class="bar-top"><span class="bar-name">Financial Markets Knowledge</span><span class="bar-pct">88%</span></div>
      <div class="bar-track"><div class="bar-fill" style="width:88%"></div></div>
    </div>
    <div class="bar-item">
      <div class="bar-top"><span class="bar-name">MS Office & Tally</span><span class="bar-pct">85%</span></div>
      <div class="bar-track"><div class="bar-fill" style="width:85%"></div></div>
    </div>
    <div class="bar-item">
      <div class="bar-top"><span class="bar-name">Communication Skills</span><span class="bar-pct">90%</span></div>
      <div class="bar-track"><div class="bar-fill" style="width:90%"></div></div>
    </div>
    <div class="bar-item">
      <div class="bar-top"><span class="bar-name">IBM SPSS / Research</span><span class="bar-pct">78%</span></div>
      <div class="bar-track"><div class="bar-fill" style="width:78%"></div></div>
    </div>
    <div class="bar-item">
      <div class="bar-top"><span class="bar-name">Leadership</span><span class="bar-pct">92%</span></div>
      <div class="bar-track"><div class="bar-fill" style="width:92%"></div></div>
    </div>
  </div>
</section>
 
<!-- EXPERIENCE -->
<section id="experience">
  <p class="section-label">Practical Exposure</p>
  <h2 class="section-heading">Internship & Research</h2>
  <div class="divider"></div>
  <div class="two-col">
    <div>
      <div class="exp-card">
        <div class="exp-company">KK Investments, Tuticorin</div>
        <div class="exp-role">Finance & Investment Intern</div>
        <ul>
          <li>Assisted in investment and stock market-related activities.</li>
          <li>Gained practical exposure to customer handling and financial services.</li>
          <li>Developed analytical and communication skills in finance operations.</li>
        </ul>
      </div>
    </div>
    <div>
      <div class="research-card">
        <h3>📝 Research Study</h3>
        <p>Conducted a comprehensive study on <strong>barriers faced by working women in Thoothukudi</strong>, identifying key challenges experienced by participants and recommending actionable solutions for workplace equity and policy improvement.</p>
      </div>
    </div>
  </div>
</section>
 
<!-- CERTIFICATIONS -->
<section id="certifications">
  <p class="section-label">Credentials</p>
  <h2 class="section-heading">Certifications</h2>
  <div class="divider"></div>
  <div class="cert-grid">
    <div class="cert-item">
      <div class="cert-icon">🏦</div>
      <div><div class="cert-name">Retail Banking & Wealth Management</div><div class="cert-year">Certified</div></div>
    </div>
    <div class="cert-item">
      <div class="cert-icon">📜</div>
      <div><div class="cert-name">NISM VA (AMFI)</div><div class="cert-year">2025</div></div>
    </div>
    <div class="cert-item">
      <div class="cert-icon">🤖</div>
      <div><div class="cert-name">Artificial Intelligence</div><div class="cert-year">2025</div></div>
    </div>
    <div class="cert-item">
      <div class="cert-icon">📉</div>
      <div><div class="cert-name">Online Share Trading</div><div class="cert-year">Certified</div></div>
    </div>
    <div class="cert-item">
      <div class="cert-icon">💻</div>
      <div><div class="cert-name">Microsoft Office Fundamentals</div><div class="cert-year">Certified</div></div>
    </div>
    <div class="cert-item">
      <div class="cert-icon">📣</div>
      <div><div class="cert-name">Digital Marketing</div><div class="cert-year">Certified</div></div>
    </div>
  </div>
</section>
 
<!-- ACHIEVEMENTS -->
<section id="achievements">
  <p class="section-label">Milestones</p>
  <h2 class="section-heading">Achievements & Activities</h2>
  <div class="divider"></div>
  <div class="ach-list">
    <div class="ach-item">
      <div class="ach-badge">🏅</div>
      <div class="ach-text"><strong>Best NSS Volunteer Leader</strong> — Recognised for outstanding community service and leadership within the National Service Scheme.</div>
    </div>
    <div class="ach-item">
      <div class="ach-badge">🌐</div>
      <div class="ach-text"><strong>State Level English Proficiency Test — Distinction</strong> — Demonstrated exceptional command of English communication at state level.</div>
    </div>
    <div class="ach-item">
      <div class="ach-badge">🥋</div>
      <div class="ach-text"><strong>Yellow & Orange Belt in Karate</strong> — Achieved dual belt progression, reflecting discipline, perseverance, and physical excellence.</div>
    </div>
  </div>
</section>
 
<!-- CONTACT -->
<section id="contact">
  <div class="contact-wrap">
    <div class="contact-intro">
      <p class="section-label">Get in Touch</p>
      <h2 class="section-heading" style="color:var(--cream)">Let's Connect</h2>
      <div class="divider"></div>
      <p>I'm actively seeking opportunities in finance, investment management, and business development. Whether you're a recruiter, a fellow student, or someone who shares a passion for markets — I'd love to hear from you.</p>
      <div class="contact-details">
        <div class="contact-row">
          <div class="contact-row-icon">📧</div>
          <a href="mailto:Subramani.asm.2003@gmail.com">Subramani.asm.2003@gmail.com</a>
        </div>
        <div class="contact-row">
          <div class="contact-row-icon">📞</div>
          <span>+91 90252 91226</span>
        </div>
        <div class="contact-row">
          <div class="contact-row-icon">📍</div>
          <span>K.V.K Nagar, Tuticorin, Tamil Nadu</span>
        </div>
        <div class="contact-row">
          <div class="contact-row-icon">🎓</div>
          <span>Vivekananda Institute of Management Studies</span>
        </div>
      </div>
    </div>
    <div class="email-cta-card">
      <div class="email-cta-heading">Send Me a Message</div>
      <p>Click below to open your email client and send Subramani a direct message. Looking forward to connecting!</p>
      <a href="mailto:Subramani.asm.2003@gmail.com?subject=Hello%20Subramani%20–%20Portfolio%20Enquiry&body=Hi%20Subramani%2C%0A%0AI%20came%20across%20your%20portfolio%20and%20would%20love%20to%20connect.%0A%0ABest%20regards%2C"
         class="btn btn-gold">
        ✉ Email Me
      </a>
    </div>
  </div>
</section>
 
<!-- FOOTER -->
<footer>
  <p>© 2025 <span>A. Subramani</span> · MBA Candidate · Tuticorin, Tamil Nadu · Built with purpose.</p>
</footer>
 
</body>
</html>
