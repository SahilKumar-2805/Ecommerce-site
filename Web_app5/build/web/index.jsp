
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
        <style>
        body {
              margin: 0;
    font-family: Arial, sans-serif;
    background: 
        linear-gradient(rgba(248, 249, 250, 0.8), rgba(248, 249, 250, 0.8)),
        url('https://png.pngtree.com/thumb_back/fh260/background/20230613/pngtree-ecommerce-website-with-shopping-cart-with-the-shopping-cart-on-a-image_2975658.jpg') no-repeat center center fixed;
    background-size: cover;
    background-attachment: fixed;
    background-repeat: no-repeat;
    color: #333;
    padding-top: 60px; /* Keep space for the navbar */
        }

        /* Layout */
        .container {
            display: flex;
            flex-wrap: wrap;
            gap: 20px;
            padding: 20px;
        }

        .left-side, .right-side {
            flex: 1;
            min-width: 300px;
        }

        /* Left Side Animation */
        .left-side img {
            width: 100%;
            max-width: 400px;
            margin-bottom: 20px;
            opacity: 0;
            transform: translateY(30px);
            animation: slideIn 1s forwards;
        }

        .left-side img:nth-child(1) {
            animation-delay: 0.2s;
        }
        .left-side img:nth-child(2) {
            animation-delay: 0.4s;
        }
        .left-side img:nth-child(3) {
            animation-delay: 0.6s;
        }

        @keyframes slideIn {
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        /* Right Side Categories */
        .right-side {
            display: flex;
            flex-direction: column;
            align-items: center;
        }

        .categories {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(150px, 1fr));
            gap: 70px;
            width: 100%;
            
        }

        .category {
            background: white;
            border-radius: 10px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
            text-align: center;
            padding: 15px;
            transition: transform 0.3s, box-shadow 0.3s;
        }

        .category img {
            width: 100%;
            max-height: 100px;
            object-fit: cover;
            border-radius: 8px;
        }

        .category:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 16px rgba(0,0,0,0.2);
        }

        .category h3 {
            margin: 10px 0 5px;
            font-size: 1.1rem;
        }

        .category p {
            font-size: 0.9rem;
            color: #555;
        }

        /* Shop Now Button */
        .shop-now {
            margin-top: 20px;
        }

        .shop-now a {
            padding: 10px 20px;
            font-size: 1rem;
            background-color: #3498db;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            transition: background-color 0.3s;
            text-decoration: none;
        }

        .shop-now a:hover {
            background-color: #2980b9;
        }

        /* Responsive */
        @media (max-width: 768px) {
            .container {
                flex-direction: column;
            }
        }
    </style>
    </head>
    <body>
        <%@include file="nav1.jsp" %>
        <div class="container">
            <div class="left-side">
                <img src="https://www.shutterstock.com/image-photo/fashion-woman-shopping-bags-walking-600nw-2479593051.jpg"><br>
                <img  style="margin-left: 200px;"src="https://media.istockphoto.com/id/1193750118/photo/beautiful-asian-woman-carrying-colorful-bags-shopping-online-with-mobile-phone.jpg?s=612x612&w=0&k=20&c=j1SpSX7c3qzBrUT5f7HRoOfxQnPxZY_c6yb3AvXA5f8="><br>
                <img src="https://media.istockphoto.com/id/1155467348/photo/young-african-american-woman-is-holding-shopping-bags.jpg?s=612x612&w=0&k=20&c=vUfn-o4qQ6gIzz-Sexj4Im66XpvJ1FFDvsujlrzrZKU=">
            </div>
        
        <div class="right-side">
            <div class="categories">
                <div class="category">
                    <img src="https://static1.squarespace.com/static/547a3834e4b053a861c4874e/t/62d3fd2d322b06056fa9d007/1733628815074/Sustainably+Chic+%7C+Sustainable+Fashion+Blog+%7C+How+to+Get+More+Wear+Out+of+a+Piece+of+Clothing.jpg?format=1500w" alt="Clothes">
                    <h3>Clothes</h3>
                    <p>Explore latest fashion and styles.</p>
                </div>
                <div class="category">
                    <img src="https://redtape.com/cdn/shop/files/RSO4034_1_40cd841c-11dc-4c78-ab85-bfad034e31fe.jpg?v=1755860331" alt="Shoes">
                    <h3>Shoes</h3>
                    <p>Find footwear for all occasions.</p>
                </div>
                <div class="category">
                    <img src="https://static.wixstatic.com/media/693350_973be1a4f64242d6a52214aadf540c0a~mv2.jpg/v1/fill/w_640,h_472,al_c,q_80,usm_0.66_1.00_0.01,enc_avif,quality_auto/693350_973be1a4f64242d6a52214aadf540c0a~mv2.jpg" alt="Accessories">
                    <h3>Accessories</h3>
                    <p>Stylish accessories to complement you.</p>
                </div>
                <div class="category">
                    <img src="https://www.shutterstock.com/image-illustration/group-home-appliances-consumer-electronics-600nw-2451385301.jpg" alt="Electronics">
                    <h3>Electronics</h3>
                    <p>Latest gadgets and tech products.</p>
                </div>
                <div class="category">
                    <img src="https://images.pexels.com/photos/46710/pexels-photo-46710.jpeg?cs=srgb&dl=pexels-nitin-creative-46710.jpg&fm=jpg" alt="Sunglasses">
                    <h3>Sunglasses</h3>
                    <p>Explore latest styles and fashion.</p>
                </div>
                <div class="category">
                    <img src="https://media.gq-magazine.co.uk/photos/68752b6717016f093f9b4206/16:9/w_1280,c_limit/new%20Best-watch-brands-hp.jpeg%20copy.jpg" alt="Watches">
                    <h3>Watches</h3>
                    <p>Can find watches of all brands.</p>
                </div>
                <div class="category">
                    <img src="https://media.gq.com/photos/626ae800d10cf9b15cec4c54/16:9/w_2560%2Cc_limit/maydropscollage.jpg" alt="Bags">
                    <h3>Bags</h3>
                    <p>Unique and new design Bags.</p>
                </div>
                <div class="category">
                    <img src="https://img500.exportersindia.com/product_images/bc-500/2024/1/12356824/jwellery-1706534745-7269166.jpg" alt="Jwellery">
                    <h3>Jwellery</h3>
                    <p>Shining and beautiful jwelry.</p>
                </div>
                <div class="category">
                    <img src="https://t3.ftcdn.net/jpg/01/70/80/52/360_F_170805293_mP8dwQvg7ip4tFRyXNs7xhIs470dBArn.jpg" alt="Gadgets">
                    <h3>Gadgets</h3>
                    <p>Smart and affordable gadgets.</p>
                </div>
            </div>
            <br><br><br>
            <div class="shop-now">
                <a href="user_dashboard.jsp">Shop now</a>
            </div>
        </div>
    </div>
        <script>
        // Animate the images one after another
        window.onload = () => {
            const images = document.querySelectorAll('.left-images img');
            images.forEach((img, index) => {
                setTimeout(() => {
                    img.classList.add('show');
                }, index * 200); // 0.2s delay between each image
            });
        };
    </script>
        
        <%@include file="footer1.jsp" %>
    </body>
</html>
