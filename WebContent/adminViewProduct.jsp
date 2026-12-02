<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page import="com.shailmart.service.impl.*,
                 com.shailmart.service.*,
                 com.shailmart.beans.*,
                 java.util.*,
                 javax.servlet.ServletOutputStream,
                 java.io.*"%>
<!DOCTYPE html>
<html>
<head>
    <title>View Products</title>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/css/bootstrap.min.css">
    <link rel="stylesheet" href="css/changes.css">
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.4.1/jquery.min.js"></script>
    <script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/js/bootstrap.min.js"></script>
    <style>
        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background-color: #e0f2fe;
        }
        
        .content {
            margin-left: 250px;
            padding: 20px 30px 20px 30px !important;
            transition: margin-left 0.3s;
        }
        
        .sidebar.collapsed ~ .content {
            margin-left: 100px;
        }
        
        .product-container {
            background-color: #bae6fd;
            padding: 10px 10px 10px 10px;
            border-radius: 6px;
            box-sizing: border-box;
        }
        
    .product-container .row {
    margin-left: -9px !important;
    margin-right: -9px !important;
    }

    .product-container .col-sm-4 {
    padding-left: 9px !important;
    padding-right: 9px !important;
    }
    
    .table-container, 
div[class*="container"] {
    background-color: #bae6fd;
    padding: 10px 19px 0px 19px !important;  /* Order: Top (15px), Right (50px), Bottom (20px), Left (50px) */
    border-radius: 6px;
    box-sizing: border-box;
}
    
        .product-name {
            font-weight: bold;
        }
        
        .thumbnail {
            height: 350px;
            padding: 15px;
            margin-bottom: 20px;
            background-color: #ffffff;
            border-radius: 6px;
        }
        
        .footer {
            position: relative;
            left: 250px;
            bottom: 0;
            width: calc(100% - 250px);
            background-color: #092540;
            color: white;
            text-align: center;
            padding: 10px;
            margin-top: 20px;
            transition: left 0.3s, width 0.3s;
        }
        
        .sidebar.collapsed ~ .footer {
            left: 60px;
            width: calc(100% - 60px);
        }
    </style>
</head>
<body>

    <%@ include file="adminheader.jsp" %>
        
    <div class="content">
        <!-- Start of Product Items List -->
        <div class="container-fluid product-container">
            <%
                String userName = (String) session.getAttribute("username");
                String password = (String) session.getAttribute("password");
                if (userName == null || password == null) {
                    response.sendRedirect("login.jsp?message=Session Expired, Login Again!!");
                }

                ProductServiceImpl prodDao = new ProductServiceImpl();
                List<ProductBean> products = new ArrayList<ProductBean>();
                String search = request.getParameter("search");
                String type = request.getParameter("type");
                String message = "All Products";
                
                if (search != null) {
                    products = prodDao.searchAllProducts(search);
                    message = "Showing Results for '" + search + "'";
                } else if (type != null) {
                    products = prodDao.getAllProductsByType(type);
                    message = "Showing Results for '" + type + "'";
                } else {
                    products = prodDao.getAllProducts();
                }
                
                if (products.isEmpty()) {
                    message = "No items found for the search '" + (search != null ? search : type) + "'";
                    products = prodDao.getAllProducts();
                }
            %>

            <!-- Heading Black Color & Compact Margins -->
            <h3 class="text-center" style="color: #000000; font-weight: bold; margin-top: 3px; margin-bottom: 10px;">
                <%= message %>
            </h3>

            <div class="row text-center">
                <% for (ProductBean product : products) { %>
                    <div class="col-sm-4">
                        <div class="thumbnail">
                            <img src="./ShowImage?pid=<%= product.getProdId() %>" alt="Product" style="height: 150px; max-width: 180px;">
                            <p class="productname"><%= product.getProdName() %> (<%= product.getProdId() %>)</p>
                            <p class="productinfo"><%= product.getProdInfo() %></p>
                            <p class="price">Rs <%= product.getProdPrice() %></p>
                            <form method="post">
                                <button type="submit" formaction="./RemoveProductSrv?prodid=<%= product.getProdId() %>" class="btn btn-danger">
                                    Remove Product
                                </button>
                                <button type="submit" formaction="updateProduct.jsp?prodid=<%= product.getProdId() %>" class="btn btn-primary">
                                    Update Product
                                </button>
                            </form>
                        </div>
                    </div>
                <% } %>
            </div>
        </div>
        <!-- End of Product Items List -->
    </div>

    <div class="footer">
        <p style="margin: 0;">ShailMart &copy; 2026. All Rights Reserved.</p>
    </div>

</body>
</html>