
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
        <style>
            /* Footer styling */
.footer {
    background: var(--primary-bg);
    color: var(--text-color);
    padding: 40px 20px;
}

.footer-container {
    display: flex;
    justify-content: space-between;
    flex-wrap: wrap;
    gap: 30px;
    max-width: 1200px;
    margin: 0 auto;
}

.footer-section {
    flex: 1 1 220px;
    min-width: 200px;
}

.footer-section h3 {
    margin-bottom: 15px;
    font-size: 1.2rem;
    color: var(--footer-accent);
}

.footer-section p,
.footer-section a {
    font-size: 0.9rem;
    color: var(--text-color);
    line-height: 1.5;
}

.footer-section ul {
    list-style: none;
    padding: 0;
}

.footer-section ul li {
    margin-bottom: 10px;
}

.footer-section ul li a {
    text-decoration: none;
    transition: color 0.3s ease;
}

.footer-section ul li a:hover {
    color: var(--footer-accent);
}

.footer-section.contact p {
    margin-bottom: 8px;
}

.footer-section.newsletter form {
    display: flex;
    gap: 10px;
    margin-top: 10px;
}

.footer-section.newsletter input {
    padding: 10px;
    border: none;
    border-radius: 4px;
    flex: 1;
    outline: none;
}

.footer-section.newsletter button {
    padding: 10px 15px;
    border: none;
    background-color: var(--footer-accent);
    color: #fff;
    border-radius: 4px;
    cursor: pointer;
    transition: background-color 0.3s ease;
}

.footer-section.newsletter button:hover {
    background-color: #e65b50;
}

.social-icons {
    margin-top: 15px;
}

.social-icons a {
    text-decoration: none;
    color: var(--text-color);
    margin-right: 15px;
    font-size: 1rem;
    transition: color 0.3s ease;
}

.social-icons a:hover {
    color: var(--footer-accent);
}

.footer-bottom {
    text-align: center;
    margin-top: 30px;
    border-top: 1px solid #555;
    padding-top: 15px;
    font-size: 0.85rem;
}

/* Responsive Footer */
@media (max-width: 768px) {
    .footer-container {
        flex-direction: column;
        align-items: center;
    }

    .footer-section {
        text-align: center;
    }

    .footer-section.newsletter form {
        flex-direction: column;
    }

    .footer-section.newsletter input,
    .footer-section.newsletter button {
        width: 100%;
    }

    .social-icons {
        justify-content: center;
    }
}

@media (max-width: 480px) {
    .footer-section h3 {
        font-size: 1rem;
    }

    .footer-section p,
    .footer-section a {
        font-size: 0.85rem;
    }
}

        </style>
    </head>
    <body>
       <footer class="footer">
    <div class="footer-container">
        <!-- About Section -->
        <div class="footer-section about">
            <h3>About SMART</h3>
            <p>SMART is your go-to platform for a seamless shopping experience. We offer high-quality products at the best prices with exceptional customer service.</p>
        </div>

        <!-- Quick Links -->
        <div class="footer-section links">
            <h3>Quick Links</h3>
            <ul>
                <li><a href="#">Home</a></li>
                <li><a href="#">Shop</a></li>
                <li><a href="#">About Us</a></li>
                <li><a href="#">Contact</a></li>
                <li><a href="#">FAQ</a></li>
            </ul>
        </div>

        <!-- Contact Info -->
        <div class="footer-section contact">
            <h3>Contact Us</h3>
            <p>Email: support@smart.com</p>
            <p>Phone: +1 234 567 890</p>
            <p>Address: 123 Market Street, City, Country</p>
        </div>

        <!-- Newsletter Subscription -->
        <div class="footer-section newsletter">
            <h3>Subscribe</h3>
            <p>Stay updated with our latest offers and products.</p>
            <form action="#">
                <input type="email" placeholder="Enter your email" required />
                <button type="submit">Subscribe</button>
            </form>
            <div class="social-icons">
                <a href="#" title="Facebook">FB</a>
                <a href="#" title="Twitter">TW</a>
                <a href="#" title="Instagram">IG</a>
                <a href="#" title="LinkedIn">LI</a>
            </div>
        </div>
    </div>

    <div class="footer-bottom">
        <p>&copy; 2025 SMART. All rights reserved.</p>
    </div>
</footer>
    </body>
</html>
