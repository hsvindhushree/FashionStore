<%@ taglib prefix="c" uri="jakarta.tags.core" %>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600;700&display=swap" rel="stylesheet">
    <style>
        .navbar {
            position: sticky;
            top: 0;
            z-index: 1000;
            background: rgba(15, 23, 42, 0.85);
            backdrop-filter: blur(16px);
            -webkit-backdrop-filter: blur(16px);
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
            padding: 12px 6%;
            display: flex;
            justify-content: space-between;
            align-items: center;
            font-family: 'Outfit', sans-serif;
            transition: all 0.4s ease;
        }

        .logo a {
            font-size: 28px;
            font-weight: 800;
            color: #fff;
            text-decoration: none;
            background: linear-gradient(135deg, #6366f1, #a855f7);
            background-clip: text;
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            transition: 0.3s;
        }

        .logo a:hover {
            filter: drop-shadow(0 0 8px rgba(168, 85, 247, 0.5));
            transform: scale(1.02);
        }

        .search-bar {
            flex: 0 1 350px;
            display: flex;
            background: rgba(255, 255, 255, 0.04);
            border-radius: 14px;
            padding: 4px 16px;
            border: 1px solid rgba(255, 255, 255, 0.08);
            transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
        }

        .search-bar:focus-within {
            border-color: #6366f1;
            background: rgba(255, 255, 255, 0.07);
            box-shadow: 0 0 20px rgba(99, 102, 241, 0.15);
            transform: translateY(-1px);
        }

        .search-bar input {
            background: transparent;
            border: none;
            color: #fff;
            padding: 10px 0;
            width: 100%;
            outline: none;
            font-size: 14px;
        }

        .search-bar button {
            background: transparent;
            border: none;
            color: #6366f1;
            font-weight: 700;
            cursor: pointer;
            padding-left: 10px;
        }

        .nav-links {
            display: flex;
            gap: 30px;
            align-items: center;
        }

        .nav-link {
            color: #94a3b8;
            text-decoration: none;
            font-weight: 600;
            font-size: 15px;
            transition: 0.3s ease;
            position: relative;
            padding: 5px 0;
        }

        .nav-link::after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 0;
            width: 0;
            height: 2px;
            background: linear-gradient(to right, #6366f1, #a855f7);
            transition: 0.3s ease;
            border-radius: 2px;
        }

        .nav-link:hover {
            color: #fff;
            text-shadow: 0 0 10px rgba(255, 255, 255, 0.2);
        }

        .nav-link:hover::after {
            width: 100%;
        }

        .cart-btn {
            background: linear-gradient(135deg, rgba(99, 102, 241, 0.1), rgba(168, 85, 247, 0.1));
            padding: 10px 22px;
            border-radius: 14px;
            color: #fff !important;
            border: 1px solid rgba(99, 102, 241, 0.25);
            font-weight: 700;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
            transition: 0.4s;
        }

        .cart-btn:hover {
            background: linear-gradient(135deg, #6366f1, #a855f7);
            border-color: transparent;
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(99, 102, 241, 0.4);
        }

        .auth-btn {
            color: #fff;
            text-decoration: none;
            background: rgba(255, 255, 255, 0.05);
            padding: 10px 20px;
            border-radius: 12px;
            font-weight: 600;
            border: 1px solid rgba(255, 255, 255, 0.1);
            transition: 0.3s;
        }

        .auth-btn:hover {
            background: rgba(255, 255, 255, 0.1);
            border-color: rgba(255, 255, 255, 0.2);
        }
    </style>

    <header class="navbar">
        <div class="logo">
            <a href="${pageContext.request.contextPath}/home">Fashion Store</a>
        </div>

        <form class="search-bar" action="${pageContext.request.contextPath}/products" method="get">
            <input type="text" name="keyword" placeholder="Search trends..." />
            <button type="submit">Search</button>
        </form>

        <nav class="nav-links">
            <a href="${pageContext.request.contextPath}/home" class="nav-link">Home</a>
            <a href="${pageContext.request.contextPath}/products" class="nav-link">Explore</a>
            <c:if test="${not empty user}">
                <a href="claim-reward" class="nav-link"><i class="fas fa-gift" style="color: #fbbf24;"></i> Rewards</a>
                <a href="order-history" class="nav-link">My Orders</a>
                <a href="refund?action=view_all" class="nav-link">My Refunds</a>
            </c:if>
            <a href="${pageContext.request.contextPath}/cart" class="cart-btn">Cart</a>
            <% if(session.getAttribute("user")==null) { %>
                <a href="${pageContext.request.contextPath}/login" class="auth-btn">Login</a>
                <% } else { %>
                    <a href="${pageContext.request.contextPath}/logout" class="auth-btn"
                        style="color: #fca5a5;">Logout</a>
                    <% } %>
        </nav>

    </header>