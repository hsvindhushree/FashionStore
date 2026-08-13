<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Manage Coupons | FashionStore</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600&display=swap" rel="stylesheet">
    <style>
        :root { --primary: #6366f1; --bg: #0f172a; --card-bg: rgba(30, 41, 59, 0.7); --text: #f8fafc; }
        body { font-family: 'Outfit', sans-serif; background: #0f172a; color: var(--text); margin: 0; display: flex; }
        .sidebar { width: 260px; background: rgba(15, 23, 42, 0.8); height: 100vh; padding: 2rem 1rem; border-right: 1px solid rgba(255,255,255,0.1); }
        .main-content { flex: 1; padding: 2rem; }
        .nav-link { display: flex; align-items: center; padding: 1rem; color: #94a3b8; text-decoration: none; border-radius: 12px; margin-bottom: 0.5rem; transition: 0.3s; }
        .nav-link:hover, .nav-link.active { background: var(--primary); color: white; }
        .nav-link i { margin-right: 1rem; }
        
        .card { background: var(--card-bg); border-radius: 20px; padding: 1.5rem; border: 1px solid rgba(255,255,255,0.1); margin-bottom: 2rem; }
        input, select { width: 100%; padding: 0.75rem; background: rgba(15, 23, 42, 0.5); border: 1px solid rgba(255,255,255,0.1); border-radius: 10px; color: white; margin-bottom: 1rem; }
        .btn { background: var(--primary); color: white; border: none; padding: 0.75rem 1.5rem; border-radius: 10px; cursor: pointer; }
        
        table { width: 100%; border-collapse: collapse; }
        th { text-align: left; padding: 1rem; color: #94a3b8; border-bottom: 1px solid rgba(255,255,255,0.1); }
        td { padding: 1rem; border-bottom: 1px solid rgba(255,255,255,0.05); }
    </style>
</head>
<body>
    <div class="sidebar">
        <h2 style="padding: 0 1rem; margin-bottom: 2rem;">Fashion<span style="color: var(--primary);">Store</span></h2>
        <a href="admin-dashboard" class="nav-link"><i class="fas fa-chart-line"></i> Dashboard</a>
        <a href="admin-products" class="nav-link"><i class="fas fa-tshirt"></i> Products</a>
        <a href="admin-orders" class="nav-link"><i class="fas fa-shopping-bag"></i> Orders</a>
        <a href="admin-coupons" class="nav-link active"><i class="fas fa-ticket-alt"></i> Coupons</a>
        <a href="refund?action=admin-list" class="nav-link"><i class="fas fa-undo"></i> Refunds</a>
    </div>

    <div class="main-content">
        <h1>Manage Coupons</h1>

        <c:if test="${not empty param.success}">
            <div style="background: rgba(34, 197, 94, 0.2); color: #4ade80; padding: 1rem; border-radius: 10px; margin-bottom: 1rem; border: 1px solid rgba(34, 197, 94, 0.4);">
                <i class="fas fa-check-circle"></i> ${param.success}
            </div>
        </c:if>
        <c:if test="${not empty param.error}">
            <div style="background: rgba(239, 68, 68, 0.2); color: #f87171; padding: 1rem; border-radius: 10px; margin-bottom: 1rem; border: 1px solid rgba(239, 68, 68, 0.4);">
                <i class="fas fa-exclamation-circle"></i> ${param.error}
            </div>
        </c:if>

        <div class="card">
            <h3>Create New Coupon</h3>
            <form action="admin-coupons" method="post">
                <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 1rem;">
                    <input type="text" name="code" placeholder="Coupon Code (e.g. SAVE20)" required>
                    <select name="type">
                        <option value="PERCENTAGE">Percentage (%)</option>
                        <option value="FLAT">Flat Amount ($)</option>
                    </select>
                    <input type="number" step="0.01" name="value" placeholder="Discount Value" required>
                    <input type="date" name="expiry" required title="Expiry Date">
                    <input type="number" name="limit" placeholder="Usage Limit" required>
                </div>
                <button type="submit" class="btn">Create Coupon</button>
            </form>
        </div>

        <div class="card">
            <table>
                <thead>
                    <tr>
                        <th>Code</th>
                        <th>Type</th>
                        <th>Value</th>
                        <th>Expiry</th>
                        <th>Usage</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="c" items="${coupons}">
                        <tr>
                            <td><strong>${c.code}</strong></td>
                            <td>${c.discountType}</td>
                            <td>${c.discountValue}${c.discountType == 'PERCENTAGE' ? '%' : '$'}</td>
                            <td>${c.expiryDate}</td>
                            <td>${c.usedCount} / ${c.usageLimit}</td>
                            <td>
                                <a href="admin-coupons?action=delete&id=${c.couponId}" style="color: #ef4444;"><i class="fas fa-trash"></i></a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>
