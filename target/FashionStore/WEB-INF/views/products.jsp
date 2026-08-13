<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="java.util.List,com.fashionstore.model.Product,com.fashionstore.model.Category" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Shop Premium Collections - Fashion Store</title>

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
            min-height: 100vh;
        }

        .main-layout {
            display: grid;
            grid-template-columns: 300px 1fr;
            gap: 40px;
            max-width: 1400px;
            margin: 40px auto;
            padding: 0 40px;
        }

        @media (max-width: 992px) {
            .main-layout { grid-template-columns: 1fr; }
        }

        /* SIDEBAR FILTERS */
        .sidebar {
            background: var(--card-bg);
            backdrop-filter: blur(12px);
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 24px;
            padding: 30px;
            height: fit-content;
            position: sticky;
            top: 100px;
        }

        .sidebar h3 {
            font-size: 24px;
            margin-bottom: 24px;
            font-weight: 700;
        }

        .filter-group {
            margin-bottom: 24px;
        }

        .filter-group label {
            display: block;
            font-size: 14px;
            color: #94a3b8;
            margin-bottom: 10px;
            font-weight: 600;
        }

        .filter-group input, .filter-group select {
            width: 100%;
            padding: 12px 16px;
            background: rgba(255, 255, 255, 0.03);
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 12px;
            color: #fff;
            outline: none;
            transition: 0.3s cubic-bezier(0.4, 0, 0.2, 1);
            appearance: none;
            background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' fill='none' viewBox='0 0 24 24' stroke='%236366f1'%3E%3Cpath stroke-linecap='round' stroke-linejoin='round' stroke-width='2' d='M19 9l-7 7-7-7'%3E%3C/path%3E%3C/svg%3E");
            background-repeat: no-repeat;
            background-position: right 12px center;
            background-size: 18px;
        }

        .filter-group select option {
            background: #0f172a;
            color: #fff;
        }

        .filter-group input:focus, .filter-group select:focus {
            border-color: var(--primary);
            background: rgba(255, 255, 255, 0.06);
            box-shadow: 0 0 20px rgba(99, 102, 241, 0.1);
        }



        .btn-apply {
            width: 100%;
            padding: 15px;
            background: linear-gradient(135deg, var(--primary), var(--secondary));
            color: #fff;
            border: none;
            border-radius: 12px;
            font-weight: 700;
            cursor: pointer;
            transition: 0.3s;
        }

        .btn-apply:hover {
            transform: translateY(-3px);
            filter: brightness(1.1);
            box-shadow: 0 10px 20px rgba(99, 102, 241, 0.3);
        }

        /* PRODUCT GRID */
        .products-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
            gap: 30px;
        }

        .product-card {
            background: var(--card-bg);
            border-radius: 24px;
            padding: 20px;
            border: 1px solid rgba(255, 255, 255, 0.1);
            transition: 0.4s;
            display: flex;
            flex-direction: column;
        }

        .product-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 30px 60px -20px rgba(0, 0, 0, 0.5);
            border-color: rgba(255, 255, 255, 0.2);
        }

        .product-img {
            width: 100%;
            height: 375px; /* Maintaining 4:5 ratio for a 300px wide card */
            border-radius: 18px;
            overflow: hidden;
            background: rgba(255, 255, 255, 0.02);
            margin-bottom: 20px;
        }

        .product-img img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: 0.5s;
        }

        .product-card:hover .product-img img {
            transform: scale(1.1);
        }

        .brand-tag {
            font-size: 12px;
            color: var(--accent);
            text-transform: uppercase;
            font-weight: 700;
            letter-spacing: 1px;
            margin-bottom: 8px;
        }

        .product-card h3 {
            font-size: 18px;
            margin-bottom: 12px;
            font-weight: 600;
        }

        .price-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-top: auto;
        }

        .price {
            font-size: 22px;
            font-weight: 700;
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

<div class="main-layout">
    
    <!-- FILTERS -->
    <aside class="sidebar">
        <h3>Filters</h3>
        <form method="get" action="${pageContext.request.contextPath}/products">
            <div class="filter-group">
                <label>Search</label>
                <input type="text" name="keyword" placeholder="What are you looking for?" value="<%= request.getParameter("keyword") != null ? request.getParameter("keyword") : "" %>">
            </div>

            <div class="filter-group">
                <label>Category</label>
                <select name="categoryId">
                    <option value="">All Collections</option>
                    <%
                        java.util.List<com.fashionstore.model.Category> categories = (java.util.List<com.fashionstore.model.Category>) request.getAttribute("categories");
                        String selectedCat = request.getParameter("categoryId");
                        if (categories != null) {
                            for (com.fashionstore.model.Category cat : categories) {
                                boolean isSelected = String.valueOf(cat.getCategoryId()).equals(selectedCat);
                    %>
                        <option value="<%= cat.getCategoryId() %>" <%= isSelected ? "selected" : "" %>><%= cat.getCategoryName() %></option>
                    <%
                            }
                        }
                    %>
                </select>
            </div>

            <div class="filter-group">
                <label>Price Range</label>
                <div style="display: flex; gap: 10px;">
                    <input type="number" name="min" placeholder="Min" value="<%= request.getParameter("min") != null ? request.getParameter("min") : "" %>">
                    <input type="number" name="max" placeholder="Max" value="<%= request.getParameter("max") != null ? request.getParameter("max") : "" %>">
                </div>
            </div>

            <div class="filter-group">
                <label>Sort By</label>
                <select name="sort">
                    <option value="default" <%= "default".equals(request.getParameter("sort")) ? "selected" : "" %>>Featured</option>
                    <option value="low" <%= "low".equals(request.getParameter("sort")) ? "selected" : "" %>>Price: Low to High</option>
                    <option value="high" <%= "high".equals(request.getParameter("sort")) ? "selected" : "" %>>Price: High to Low</option>
                </select>
            </div>

            <button type="submit" class="btn-apply">Apply Filters</button>
        </form>
    </aside>

    <!-- CONTENT -->
    <main class="content">
        <div class="products-grid">
            <%
                List<Product> productsList = (List<Product>) request.getAttribute("products");
                if (productsList != null && !productsList.isEmpty()) {
                    for (Product p : productsList) {
            %>
                <div class="product-card">
                    <div class="product-img">
                        <img src="<%= p.getImageUrl().startsWith("http") ? p.getImageUrl() : request.getContextPath() + "/" + p.getImageUrl() %>" 
                             alt="<%= p.getProductName() %>"
                             onerror="this.src='https://placehold.co/400x500/1e293b/f8fafc?text=<%= p.getProductName() %>'">
                    </div>
                    <div class="brand-tag"><%= p.getBrand() != null ? p.getBrand() : "Trending" %></div>
                    <h3><%= p.getProductName() %></h3>
                    <div class="price-row" style="margin-top: 15px;">
                        <div class="price">₹ <%= p.getPrice() %></div>
                    </div>
                    <a href="${pageContext.request.contextPath}/product-details?id=<%= p.getProductId() %>" class="btn-view-shop" style="margin-top: 15px; display: block; text-align: center; background: rgba(255,255,255,0.05); border: 1px solid rgba(255,255,255,0.1); border-radius: 12px; padding: 12px; color: #fff; text-decoration: none; font-weight: 600; transition: 0.3s;">
                        View & Shop
                    </a>
                </div>
            <%
                    }
                } else {
            %>
                <div style="grid-column: span 3; text-align: center; padding: 100px 0;">
                    <h2 style="color: #94a3b8;">No products found matching your filters.</h2>
                    <a href="${pageContext.request.contextPath}/products" style="color: var(--primary); text-decoration: none; font-weight: 600;">Clear All Filters</a>
                </div>
            <% } %>
        </div>
    </main>

</div>

<%@ include file="partials/footer.jsp" %>

</body>
</html>
