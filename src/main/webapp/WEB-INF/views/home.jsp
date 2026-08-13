<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="java.util.List,com.fashionstore.model.Product,com.fashionstore.model.Category" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Fashion Store - Premium Trends</title>

    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">

    <style>
        :root {
            --primary: #6366f1;
            --secondary: #a855f7;
            --accent: #22d3ee;
            --bg: #0f172a;
            --card-bg: rgba(30, 41, 59, 0.7);
            --text: #f8fafc;
        }

        body {
            font-family: 'Outfit', sans-serif;
            background: radial-gradient(circle at top right, #1e1b4b, #0f172a);
            color: var(--text);
            margin: 0;
            overflow-x: hidden;
        }

        .container {
            max-width: 1300px;
            margin: 0 auto;
            padding: 0 40px;
        }

        /* HERO SECTION */
        .hero {
            display: grid;
            grid-template-columns: 1.2fr 0.8fr;
            align-items: center;
            padding: 80px 0;
            gap: 60px;
        }

        .hero-left h1 {
            font-size: 72px;
            line-height: 1.1;
            font-weight: 800;
            margin-bottom: 24px;
            background: linear-gradient(to right, #fff, #94a3b8);
            background-clip: text;
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;

        }

        .hero-left p {
            font-size: 20px;
            color: #94a3b8;
            margin-bottom: 40px;
            max-width: 500px;
        }

        .btn-primary {
            display: inline-block;
            padding: 18px 40px;
            background: linear-gradient(135deg, var(--primary), var(--secondary));
            color: white;
            text-decoration: none;
            border-radius: 16px;
            font-weight: 700;
            font-size: 18px;
            transition: 0.3s cubic-bezier(0.4, 0, 0.2, 1);
            box-shadow: 0 20px 40px -10px rgba(99, 102, 241, 0.5);
        }

        .btn-primary:hover {
            transform: translateY(-5px) scale(1.02);
            filter: brightness(1.1);
            box-shadow: 0 30px 60px -12px rgba(99, 102, 241, 0.6);
        }

        .hero-right img {
            width: 100%;
            border-radius: 40px;
            box-shadow: 0 40px 100px -20px rgba(0, 0, 0, 0.5);
            border: 1px solid rgba(255, 255, 255, 0.1);
        }

        /* CATEGORIES */
        .section-title {
            font-size: 36px;
            font-weight: 700;
            margin-top: 100px;
            margin-bottom: 40px;
            text-align: center;
        }

        .categories-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 24px;
        }

        @media (max-width: 992px) {
            .categories-grid { grid-template-columns: repeat(2, 1fr); }
        }

        .cat-card {
            background: var(--card-bg);
            backdrop-filter: blur(12px);
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 24px;
            padding: 40px;
            text-align: center;
            text-decoration: none;
            color: inherit;
            transition: 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
        }

        .cat-card:hover {
            transform: translateY(-12px);
            border-color: var(--accent);
            background: rgba(34, 211, 238, 0.05);
            box-shadow: 0 30px 60px -20px rgba(0, 0, 0, 0.4);
        }

        .cat-card .icon {
            font-size: 40px;
            margin-bottom: 20px;
            background: rgba(255, 255, 255, 0.05);
            width: 80px;
            height: 80px;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 20px;
            transition: 0.3s;
        }

        .cat-card:hover .icon {
            background: var(--accent);
            color: var(--bg);
            transform: rotate(10deg);
        }

        .cat-card h3 {
            font-size: 24px;
            margin-bottom: 8px;
        }

        .cat-card p {
            color: #94a3b8;
            font-size: 14px;
        }

        /* LATEST PRODUCTS */
        .products-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
            gap: 32px;
            margin-bottom: 100px;
        }

        .product-card {
            background: var(--card-bg);
            border-radius: 24px;
            padding: 20px;
            border: 1px solid rgba(255, 255, 255, 0.08);
            transition: 0.4s cubic-bezier(0.4, 0, 0.2, 1);
            position: relative;
            overflow: hidden;
            display: flex;
            flex-direction: column;
            height: 100%;
        }

        .product-card:hover {
            transform: translateY(-10px) rotateX(5deg) rotateY(5deg);
            border-color: rgba(255, 255, 255, 0.2);
            box-shadow: 0 40px 80px -25px rgba(0, 0, 0, 0.6);
        }

        .product-img {
            width: 100%;
            height: 375px; /* Maintaining 4:5 ratio for a 300px wide card */
            border-radius: 16px;
            margin-bottom: 20px;
            background: rgba(255, 255, 255, 0.02);
            display: flex;
            align-items: center;
            justify-content: center;
            overflow: hidden;
        }

        .product-img img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: 0.6s;
        }

        .product-card:hover .product-img img {
            transform: scale(1.1);
        }

        .product-card h3 {
            font-size: 20px;
            margin-bottom: 8px;
            font-weight: 600;
        }

        .product-card .brand {
            font-size: 13px;
            color: var(--accent);
            text-transform: uppercase;
            letter-spacing: 1px;
            margin-bottom: 12px;
            display: block;
        }

        .product-price {
            font-size: 24px;
            font-weight: 700;
            margin-top: auto;
            margin-bottom: 20px;
        }

        .btn-view-shop:hover {
            background: #fff !important;
            color: var(--bg) !important;
            transform: translateY(-3px);
        }
    </style>

</head>

<body>

<%@ include file="partials/navbar.jsp" %>

<div class="container">

    <!-- HERO -->
    <div class="hero">
        <div class="hero-left">
            <h1>Elevate Your Style<br>to the Next Level</h1>
            <p>Experience fashion like never before. Premium quality, modern designs, and unbeatable trends tailored just for you.</p>
            <a href="${pageContext.request.contextPath}/products" class="btn-primary">Explore Collection</a>
        </div>
        <div class="hero-right">
            <img src="https://images.unsplash.com/photo-1483985988355-763728e1935b?q=80&w=2070&auto=format&fit=crop" alt="Fashion Hero">
        </div>
    </div>

    <!-- CATEGORIES -->
    <h2 class="section-title" id="categories">Shop by Category</h2>

    <div class="categories-grid">
        <%
            java.util.List<com.fashionstore.model.Category> categories = (java.util.List<com.fashionstore.model.Category>) request.getAttribute("categories");
            if (categories != null) {
                for (Category cat : categories) {
                    String icon = "📦";
                    String name = cat.getCategoryName().toLowerCase();
                    if (name.contains("men")) icon = "👔";
                    else if (name.contains("women")) icon = "👗";
                    else if (name.contains("kid")) icon = "🧸";
                    else if (name.contains("foot") || name.contains("shoe")) icon = "👟";
                    else if (name.contains("belt")) icon = "⛓️";
                    else if (name.contains("accessor")) icon = "👜";
        %>
            <a href="${pageContext.request.contextPath}/products?categoryId=<%= cat.getCategoryId() %>" class="cat-card">
                <div class="icon"><%= icon %></div>
                <h3><%= cat.getCategoryName() %></h3>
                <p><%= cat.getDescription() %></p>
            </a>
        <%
                }
            }
        %>
    </div>

    <!-- LATEST -->
    <h2 class="section-title">Latest Arrivals</h2>
    <div class="products-grid">
        <%
            java.util.List<com.fashionstore.model.Product> products = (java.util.List<com.fashionstore.model.Product>) request.getAttribute("latestProducts");
            if (products != null && !products.isEmpty()) {
                for (Product p : products) {
        %>
            <div class="product-card">
                <div class="product-img">
                    <img src="<%= p.getImageUrl().startsWith("http") ? p.getImageUrl() : request.getContextPath() + "/" + p.getImageUrl() %>" 
                         alt="<%= p.getProductName() %>"
                         onerror="this.src='https://placehold.co/400x500/1e293b/f8fafc?text=<%= p.getProductName() %>'">
                </div>
                <div class="product-info">
                    <span class="brand"><%= p.getBrand() != null ? p.getBrand() : "Premium Edition" %></span>
                    <h3><%= p.getProductName() %></h3>
                    <div class="product-price">₹ <%= p.getPrice() %></div>
                    <a href="${pageContext.request.contextPath}/product-details?id=<%= p.getProductId() %>" class="btn-view-shop" style="display: block; text-align: center; background: rgba(255,255,255,0.05); border: 1px solid rgba(255,255,255,0.1); border-radius: 12px; padding: 12px; color: #fff; text-decoration: none; font-weight: 600; transition: 0.3s;">
                        View & Shop
                    </a>
                </div>
<%-- CSS for btn-view-shop added to style tag --%>

            </div>
        <%
                }
            } else {
        %>
            <div style="grid-column: span 4; text-align: center; padding: 50px; background: rgba(255,255,255,0.02); border-radius: 20px;">
                <p style="color: #94a3b8; font-size: 18px;">New collections are coming soon! Stay tuned.</p>
            </div>
        <% } %>
    </div>

</div>

<%@ include file="partials/footer.jsp" %>

</body>
</html>
