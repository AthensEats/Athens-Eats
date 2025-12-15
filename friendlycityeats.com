<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Athens Eats | The Trusted Dining Guide for Athens, TN</title>
  <style>
    body {
      font-family: Arial, Helvetica, sans-serif;
      margin: 0;
      background: #f5f7fa;
      color: #1f2937;
    }
    header {
      background: #111827;
      color: #ffffff;
      padding: 24px;
      text-align: center;
    }
    header h1 {
      margin: 0;
      font-size: 2rem;
    }
    header p {
      margin-top: 8px;
      color: #d1d5db;
    }
    .container {
      max-width: 1100px;
      margin: 0 auto;
      padding: 24px;
    }
    .search-bar {
      margin-bottom: 24px;
    }
    .search-bar input {
      width: 100%;
      padding: 14px;
      font-size: 1rem;
      border-radius: 8px;
      border: 1px solid #d1d5db;
    }
    .grid {
      display: grid;
      grid-template-columns: repeat(auto-fill, minmax(260px, 1fr));
      gap: 20px;
    }
    .card {
      background: #ffffff;
      border-radius: 14px;
      padding: 20px;
      box-shadow: 0 6px 18px rgba(0,0,0,0.08);
      transition: transform 0.2s ease;
    }
    .card:hover {
      transform: translateY(-4px);
    }
    .card h3 {
      margin-top: 0;
      margin-bottom: 6px;
    }
    .tag {
      display: inline-block;
      background: #e5e7eb;
      color: #374151;
      padding: 4px 10px;
      border-radius: 999px;
      font-size: 0.75rem;
      margin-bottom: 10px;
    }
    .card p {
      font-size: 0.9rem;
      color: #4b5563;
    }
    .card a {
      display: inline-block;
      margin-top: 12px;
      text-decoration: none;
      font-weight: bold;
      color: #2563eb;
    }
    footer {
      text-align: center;
      padding: 24px;
      color: #6b7280;
      font-size: 0.85rem;
    }
  </style>
</head>
<body>

<header>
  <h1>Athens Eats</h1>
  <p>The trusted dining guide for Athens, Tennessee</p>
</header>

<div class="container">

  <!-- FEATURED SECTION -->
  <h2 style="margin-bottom:12px;">Featured Restaurants</h2>
  <p style="margin-top:0;color:#4b5563;">Premium placements for top visibility across Athens Eats.</p>

  <div class="grid" style="margin-bottom:40px;">
    <div class="card" style="border:2px solid #2563eb;" data-name="Featured Placement">
      <span class="tag" style="background:#2563eb;color:#fff;">Featured</span>
      <h3>Your Restaurant Here</h3>
      <p>Be the first restaurant locals see when searching where to eat in Athens.</p>
      <a href="#">Claim This Featured Spot</a>
    </div>
  </div>


  <div class="search-bar">
    <input type="text" id="searchInput" placeholder="Search restaurants or cuisine..." onkeyup="filterRestaurants()" />
  </div>

  <div class="grid" id="restaurantGrid">

    <div class="card" data-name="Angela's Miami Grill Cuban">
      <span class="tag">Cuban</span>
      <h3>Angela's Miami Grill</h3>
      <p>Casual Cuban-inspired dining with bold flavors and local favorites.</p>
      <a href="#">View Details</a>
    </div>

    <div class="card" data-name="Michael's Casual Dining American">
      <span class="tag">American</span>
      <h3>Michael's Casual Dining</h3>
      <p>Comfort food, steaks, burgers, and BBQ in a relaxed atmosphere.</p>
      <a href="#">View Details</a>
    </div>

    <div class="card" data-name="Gondolier Pizza Italian">
      <span class="tag">Pizza & Italian</span>
      <h3>Gondolier Pizza & Steak House</h3>
      <p>Long-standing local favorite serving pizza, pasta, and steaks.</p>
      <a href="#">View Details</a>
    </div>

    <div class="card" data-name="Mama Bertha's Taqueria Mexican">
      <span class="tag">Mexican</span>
      <h3>Mama Bertha's Taqueria</h3>
      <p>Authentic Mexican street food with fresh tacos and burritos.</p>
      <a href="#">View Details</a>
    </div>

    <div class="card" data-name="Thai House Asian">
      <span class="tag">Thai</span>
      <h3>Thai House</h3>
      <p>Classic Thai dishes with traditional flavors and friendly service.</p>
      <a href="#">View Details</a>
    </div>

    <div class="card" data-name="Maddi Mae's Cafe Breakfast">
      <span class="tag">Cafe & Breakfast</span>
      <h3>Maddi Mae’s Cafe</h3>
      <p>Popular breakfast and brunch destination loved by locals.</p>
      <a href="#">View Details</a>
    </div>

  </div>
</div>

<footer>
  © 2025 Athens Eats · Built to spotlight the best dining in Athens, TN
</footer>

<script>
  function filterRestaurants() {
    const input = document.getElementById('searchInput').value.toLowerCase();
    const cards = document.querySelectorAll('.card');

    cards.forEach(card => {
      const name = card.getAttribute('data-name').toLowerCase();
      card.style.display = name.includes(input) ? 'block' : 'none';
    });
  }
</script>

</body>
</html>
