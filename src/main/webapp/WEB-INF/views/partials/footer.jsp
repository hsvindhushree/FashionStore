<%@ page pageEncoding="UTF-8" %>

    <footer
        style="background: rgba(15, 23, 42, 0.9); border-top: 1px solid rgba(255, 255, 255, 0.1); padding: 80px 0 40px; margin-top: 100px;">
        <div
            style="max-width: 1300px; margin: 0 auto; padding: 0 40px; display: grid; grid-template-columns: 2fr 1fr 1fr 1.5fr; gap: 60px;">

            <div>
                <h2
                    style="background: linear-gradient(135deg, #6366f1, #a855f7); -webkit-background-clip: text; background-clip: text; -webkit-text-fill-color: transparent; font-size: 24px; font-weight: 800; margin-bottom: 20px;">
                    Fashion Store</h2>
                <p style="color: #94a3b8; line-height: 1.6; font-size: 15px;">Your ultimate destination for modern,
                    premium fashion. Experience the future of style with our curated collections.</p>
            </div>

            <div>
                <h4 style="color: #fff; margin-bottom: 24px; font-size: 18px;">Shop</h4>
                <ul style="list-style: none; padding: 0; margin: 0;">
                    <li style="margin-bottom: 12px;"><a href="${pageContext.request.contextPath}/products?categoryId=1"
                            style="color: #94a3b8; text-decoration: none; transition: 0.3s;">Men</a></li>
                    <li style="margin-bottom: 12px;"><a href="${pageContext.request.contextPath}/products?categoryId=2"
                            style="color: #94a3b8; text-decoration: none; transition: 0.3s;">Women</a></li>
                    <li style="margin-bottom: 12px;"><a href="${pageContext.request.contextPath}/products?categoryId=3"
                            style="color: #94a3b8; text-decoration: none; transition: 0.3s;">Kids</a></li>
                </ul>
            </div>

            <div>
                <h4 style="color: #fff; margin-bottom: 24px; font-size: 18px;">Support</h4>
                <ul style="list-style: none; padding: 0; margin: 0;">
                    <li style="margin-bottom: 12px;"><a href="#" style="color: #94a3b8; text-decoration: none;">Help
                            Center</a></li>
                    <li style="margin-bottom: 12px;"><a href="#"
                            style="color: #94a3b8; text-decoration: none;">Shipping</a></li>
                    <li style="margin-bottom: 12px;"><a href="#"
                            style="color: #94a3b8; text-decoration: none;">Returns</a></li>
                </ul>
            </div>

            <div>
                <h4 style="color: #fff; margin-bottom: 24px; font-size: 18px;">Join Our Newsletter</h4>
                <p style="color: #94a3b8; font-size: 14px; margin-bottom: 20px;">Get updates on new collections and
                    exclusive offers.</p>
                <div style="display: flex; gap: 10px;">
                    <input type="email" placeholder="Email"
                        style="flex: 1; background: rgba(255,255,255,0.05); border: 1px solid rgba(255,255,255,0.1); border-radius: 10px; padding: 10px; color: #fff; outline: none;">
                    <button
                        style="background: var(--primary); color: #fff; border: none; border-radius: 10px; padding: 10px 20px; font-weight: 600; cursor: pointer;">Join</button>
                </div>
            </div>

        </div>

        <div
            style="max-width: 1300px; margin: 60px auto 0; padding: 40px; border-top: 1px solid rgba(255,255,255,0.05); text-align: center; color: #64748b; font-size: 14px;">
            &copy; 2026 Fashion Store. All rights reserved. Made with ❤️ for Premium Fashion.
        </div>
    </footer>
