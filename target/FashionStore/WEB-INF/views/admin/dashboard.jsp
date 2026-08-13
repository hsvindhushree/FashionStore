<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <!DOCTYPE html>
        <html>

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Admin Dashboard | FashionStore</title>
            <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
            <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600&display=swap" rel="stylesheet">
            <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
            <style>
                :root {
                    --primary: #6366f1;
                    --secondary: #a855f7;
                    --bg: #0f172a;
                    --card-bg: rgba(30, 41, 59, 0.7);
                    --text: #f8fafc;
                }

                body {
                    font-family: 'Outfit', sans-serif;
                    background: radial-gradient(circle at top left, #1e1b4b, #0f172a);
                    color: var(--text);
                    margin: 0;
                    display: flex;
                    min-height: 100vh;
                }

                .sidebar {
                    width: 260px;
                    background: rgba(15, 23, 42, 0.8);
                    backdrop-filter: blur(10px);
                    border-right: 1px solid rgba(255, 255, 255, 0.1);
                    padding: 2rem 1rem;
                }

                .main-content {
                    flex: 1;
                    padding: 2rem;
                    overflow-y: auto;
                }

                .nav-link {
                    display: flex;
                    align-items: center;
                    padding: 1rem;
                    color: #94a3b8;
                    text-decoration: none;
                    border-radius: 12px;
                    margin-bottom: 0.5rem;
                    transition: 0.3s;
                }

                .nav-link:hover,
                .nav-link.active {
                    background: var(--primary);
                    color: white;
                    box-shadow: 0 4px 15px rgba(99, 102, 241, 0.4);
                }

                .nav-link i {
                    margin-right: 1rem;
                }

                .stats-grid {
                    display: grid;
                    grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
                    gap: 1.5rem;
                    margin-bottom: 2rem;
                }

                .stat-card {
                    background: var(--card-bg);
                    backdrop-filter: blur(12px);
                    padding: 1.5rem;
                    border-radius: 20px;
                    border: 1px solid rgba(255, 255, 255, 0.1);
                    display: flex;
                    align-items: center;
                }

                .stat-icon {
                    width: 60px;
                    height: 60px;
                    border-radius: 15px;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    font-size: 1.5rem;
                    margin-right: 1.5rem;
                }

                .stat-info h3 {
                    margin: 0;
                    font-size: 0.9rem;
                    color: #94a3b8;
                }

                .stat-info p {
                    margin: 0;
                    font-size: 1.8rem;
                    font-weight: 600;
                }

                .chart-container {
                    background: var(--card-bg);
                    backdrop-filter: blur(12px);
                    padding: 2rem;
                    border-radius: 24px;
                    border: 1px solid rgba(255, 255, 255, 0.1);
                    margin-bottom: 2rem;
                }

                .table-container {
                    background: var(--card-bg);
                    backdrop-filter: blur(12px);
                    padding: 1.5rem;
                    border-radius: 24px;
                    border: 1px solid rgba(255, 255, 255, 0.1);
                }

                table {
                    width: 100%;
                    border-collapse: collapse;
                }

                th {
                    text-align: left;
                    padding: 1rem;
                    color: #94a3b8;
                    font-weight: 400;
                    border-bottom: 1px solid rgba(255, 255, 255, 0.1);
                }

                td {
                    padding: 1rem;
                    border-bottom: 1px solid rgba(255, 255, 255, 0.05);
                }

                .status {
                    padding: 0.25rem 0.75rem;
                    border-radius: 20px;
                    font-size: 0.8rem;
                }

                .status-delivered {
                    background: rgba(34, 197, 94, 0.2);
                    color: #4ade80;
                }

                .status-ordered {
                    background: rgba(59, 130, 246, 0.2);
                    color: #60a5fa;
                }
            </style>
        </head>

        <body>
            <div class="sidebar">
                <h2 style="padding: 0 1rem; margin-bottom: 2rem;">Fashion<span
                        style="color: var(--primary);">Store</span></h2>
                <a href="admin-dashboard" class="nav-link active"><i class="fas fa-chart-line"></i> Dashboard</a>
                <a href="admin-products" class="nav-link"><i class="fas fa-tshirt"></i> Products</a>
                <a href="admin-orders" class="nav-link"><i class="fas fa-shopping-bag"></i> Orders</a>
                <a href="admin-coupons" class="nav-link"><i class="fas fa-ticket-alt"></i> Coupons</a>
                <a href="refund?action=admin-list" class="nav-link"><i class="fas fa-undo"></i> Refunds</a>
                <a href="home" class="nav-link" style="margin-top: 2rem;"><i class="fas fa-external-link-alt"></i> View
                    Store</a>
                <a href="admin-logout" class="nav-link" style="color: #f87171;"><i class="fas fa-sign-out-alt"></i>
                    Logout</a>
            </div>

            <div class="main-content">
                <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 2rem;">
                    <h1>Dashboard Overview</h1>
                    <div class="user-profile"
                        style="background: linear-gradient(135deg, #6366f1, #a855f7); padding: 8px 20px; border-radius: 12px; font-weight: 600;">
                        <i class="fas fa-user-shield" style="margin-right: 8px;"></i> ${admin.fullName}
                    </div>
                </div>

                <div class="stats-grid">
                    <div class="stat-card">
                        <div class="stat-icon" style="background: rgba(99, 102, 241, 0.2); color: #818cf8;"><i
                                class="fas fa-dollar-sign"></i></div>
                        <div class="stat-info">
                            <h3>Total Revenue</h3>
                            <p>₹${totalRevenue}</p>
                        </div>
                    </div>
                    <div class="stat-card">
                        <div class="stat-icon" style="background: rgba(168, 85, 247, 0.2); color: #c084fc;"><i
                                class="fas fa-shopping-cart"></i></div>
                        <div class="stat-info">
                            <h3>Total Orders</h3>
                            <p>${totalOrders}</p>
                        </div>
                    </div>
                    <div class="stat-card">
                        <div class="stat-icon" style="background: rgba(34, 197, 94, 0.2); color: #4ade80;"><i
                                class="fas fa-box"></i></div>
                        <div class="stat-info">
                            <h3>Total Products</h3>
                            <p>${totalProducts}</p>
                        </div>
                    </div>
                    <div class="stat-card">
                        <div class="stat-icon" style="background: rgba(245, 158, 11, 0.2); color: #fbbf24;"><i
                                class="fas fa-users"></i></div>
                        <div class="stat-info">
                            <h3>Customers</h3>
                            <p>${totalUsers}</p>
                        </div>
                    </div>
                </div>

                <div class="chart-container">
                    <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 1rem;">
                        <h3>Sales Analytics</h3>
                        <form action="admin-dashboard" method="GET" style="display: flex; gap: 10px; align-items: center;">
                            <input type="date" name="startDate" value="${startDate}" style="padding: 5px; border-radius: 5px; border: 1px solid rgba(255,255,255,0.2); background: rgba(0,0,0,0.2); color: white; color-scheme: dark;">
                            <span style="color: #94a3b8;">to</span>
                            <input type="date" name="endDate" value="${endDate}" style="padding: 5px; border-radius: 5px; border: 1px solid rgba(255,255,255,0.2); background: rgba(0,0,0,0.2); color: white; color-scheme: dark;">
                            <button type="submit" style="padding: 6px 15px; background: var(--primary); color: white; border: none; border-radius: 5px; cursor: pointer; transition: 0.3s;">Apply</button>
                        </form>
                    </div>
                    <canvas id="salesChart" height="100"></canvas>
                </div>

                <div class="table-container">
                    <h3>Recent Orders</h3>
                    <table>
                        <thead>
                            <tr>
                                <th>Order ID</th>
                                <th>Customer</th>
                                <th>Date</th>
                                <th>Amount</th>
                                <th>Status</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="order" items="${recentOrders}">
                                <tr>
                                    <td>#${order.orderId}</td>
                                    <td>User #${order.userId}</td>
                                    <td>${order.orderDate}</td>
                                    <td>$${order.totalAmount}</td>
                                    <td><span
                                            class="status status-${order.orderStatus.toLowerCase()}">${order.orderStatus}</span>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>

            <script>
                const ctx = document.getElementById('salesChart').getContext('2d');
                new Chart(ctx, {
                    type: 'line',
                    data: {
                        labels: ${chartLabels != null ? chartLabels : '[]'},
                        datasets: [{
                            label: 'Sales ($)',
                            data: ${salesData != null ? salesData : '[0, 0, 0, 0, 0, 0, 0]'},
                            borderColor: '#6366f1',
                            backgroundColor: 'rgba(99, 102, 241, 0.1)',
                            fill: true,
                            tension: 0.4
                        }]
                    },
                    options: {
                        responsive: true,
                        plugins: { legend: { display: false } },
                        scales: {
                            y: { grid: { color: 'rgba(255,255,255,0.05)' } },
                            x: { grid: { display: false } }
                        }
                    }
                });
            </script>
        </body>

        </html>