<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Manage Orders | FashionStore</title>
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
        
        .card { background: var(--card-bg); border-radius: 20px; padding: 1.5rem; border: 1px solid rgba(255,255,255,0.1); }
        
        table { width: 100%; border-collapse: collapse; }
        th { text-align: left; padding: 1rem; color: #94a3b8; border-bottom: 1px solid rgba(255,255,255,0.1); }
        td { padding: 1rem; border-bottom: 1px solid rgba(255,255,255,0.05); }

        select { background: rgba(15, 23, 42, 0.5); color: white; border: 1px solid rgba(255,255,255,0.1); padding: 0.5rem; border-radius: 8px; }
        .btn-update { background: var(--primary); color: white; border: none; padding: 0.5rem 1rem; border-radius: 8px; cursor: pointer; }
    </style>
</head>
<body>
    <div class="sidebar">
        <h2 style="padding: 0 1rem; margin-bottom: 2rem;">Fashion<span style="color: var(--primary);">Store</span></h2>
        <a href="admin-dashboard" class="nav-link"><i class="fas fa-chart-line"></i> Dashboard</a>
        <a href="admin-products" class="nav-link"><i class="fas fa-tshirt"></i> Products</a>
        <a href="admin-orders" class="nav-link active"><i class="fas fa-shopping-bag"></i> Orders</a>
        <a href="admin-coupons" class="nav-link"><i class="fas fa-ticket-alt"></i> Coupons</a>
        <a href="refund?action=admin-list" class="nav-link"><i class="fas fa-undo"></i> Refunds</a>
    </div>

    <div class="main-content">
        <h1>Manage Orders</h1>

        <div class="card">
            <table>
                <thead>
                    <tr>
                        <th>Order ID</th>
                        <th>Date</th>
                        <th>Amount</th>
                        <th>Payment</th>
                        <th>Status</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="o" items="${orders}">
                        <tr>
                            <td>#${o.orderId}</td>
                            <td>${o.orderDate}</td>
                            <td>$${o.totalAmount}</td>
                            <td>${o.paymentMethod}</td>
                            <td>
                                <select id="status-${o.orderId}">
                                    <option value="Ordered" ${o.orderStatus == 'Ordered' ? 'selected' : ''}>Ordered</option>
                                    <option value="Packed" ${o.orderStatus == 'Packed' ? 'selected' : ''}>Packed</option>
                                    <option value="Shipped" ${o.orderStatus == 'Shipped' ? 'selected' : ''}>Shipped</option>
                                    <option value="Out for Delivery" ${o.orderStatus == 'Out for Delivery' ? 'selected' : ''}>Out for Delivery</option>
                                    <option value="Delivered" ${o.orderStatus == 'Delivered' ? 'selected' : ''}>Delivered</option>
                                </select>
                            </td>
                            <td>
                                <button class="btn-update" onclick="updateStatus('${o.orderId}')">Update</button>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>

    <script>
        function updateStatus(orderId) {
            const status = document.getElementById('status-' + orderId).value;
            fetch('admin-orders', {
                method: 'POST',
                headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
                body: 'orderId=' + orderId + '&status=' + encodeURIComponent(status)
            }).then(res => res.text()).then(text => {
                if (text === 'SUCCESS') alert('Order status updated!');
                else alert('Failed to update status.');
            });
        }
    </script>
</body>
</html>
