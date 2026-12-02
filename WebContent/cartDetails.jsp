<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="ISO-8859-1"%>
<%@ page import="com.shailmart.service.impl.*,
                 com.shailmart.service.*,
				 com.shailmart.beans.*,
				 java.util.*,
				 javax.servlet.ServletOutputStream,
				 java.io.*"%>
<!DOCTYPE html>
<html>
<head>
    <title>Cart Details</title>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/css/bootstrap.min.css">
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.4.1/jquery.min.js"></script>
    <script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/js/bootstrap.min.js"></script>
    <link rel="stylesheet" href="css/changes.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
</head>

<style>
    .table>tbody>tr>td, .table>tbody>tr>th, .table>tfoot>tr>td, .table>tfoot>tr>th,
	.table>thead>tr>td, .table>thead>tr>th {
        border: 1px solid black !important;
    }
</style>

<body>
    <%
    // Checking the user credentials
    String userName = (String) session.getAttribute("username");
    String password = (String) session.getAttribute("password");
    
    if (userName == null || password == null) {
        response.sendRedirect("login.jsp?message=Session Expired, Login Again!!");
    }
    
    String addS = request.getParameter("add");
    if (addS != null) {
        int add = Integer.parseInt(addS);
        String uid = request.getParameter("uid");
        String pid = request.getParameter("pid");
        int avail = Integer.parseInt(request.getParameter("avail"));
        int cartQty = Integer.parseInt(request.getParameter("qty"));
        CartServiceImpl cart = new CartServiceImpl();
        
        if (add == 1) {
            //Add Product into the cart
            cartQty += 1;
            if (cartQty <= avail) {
                cart.addProductToCart(uid, pid, 1);
            } else {
                response.sendRedirect("./AddtoCart?pid=" + pid + "&pqty=" + cartQty);
            }
        } else if (add == 0) {
            //Remove Product from the cart
            cart.removeProductFromCart(uid, pid);
        }
    }
    %>

    <jsp:include page="header.jsp" />

<div class="text-center" style="color: #092540; font-size: 24px; font-weight: bold; margin-top: 10px; margin-bottom: 5px;">
    Cart Items
</div>
    
    <!-- Start of Product Items List -->
    <div class="container">
        <table class="table table-hover">
            <thead style="background-color: #0284c7; color: white; font-size: 16px; font-weight: bold;">
                <tr>
                    <th class="text-center">Picture</th>
                    <th class="text-center">Products</th>
                    <th class="text-center">Price</th>
                    <th class="text-center">Quantity</th>
                    <th class="text-center">Add</th>
                    <th class="text-center">Remove</th>
                    <th class="text-center">Amount</th>
                </tr>
            </thead>
            <tbody style="background-color: #bae6fd; font-size: 15px; font-weight: bold;">
                <%
                CartServiceImpl cart = new CartServiceImpl();
                List<CartBean> cartItems = new ArrayList<CartBean>();
                cartItems = cart.getAllCartItems(userName);
                double totAmount = 0;
                
                for (CartBean item : cartItems) {
                    String prodId = item.getProdId();
                    int prodQuantity = item.getQuantity();
                    ProductBean product = new ProductServiceImpl().getProductDetails(prodId);
                    double currAmount = product.getProdPrice() * prodQuantity;
                    totAmount += currAmount;
                    
                    if (prodQuantity > 0) {
                %>
                <tr>
                  <td class="text-center" style="vertical-align: middle;"><img src="./ShowImage?pid=<%=product.getProdId()%>" style="width: 50px; height: 50px;"></td>
                  <td class="text-center" style="vertical-align: middle;"><%=product.getProdName()%></td>
                  <td class="text-center" style="vertical-align: middle;">Rs <%=product.getProdPrice()%></td>
                   
<td class="text-center" style="vertical-align: middle;">
    <form method="post" action="./UpdateToCart" style="display: flex; align-items: center; justify-content: center; gap: 6px;">
        <input type="number" name="pqty" value="<%=prodQuantity%>" class="form-control input-sm" style="width: 55px; text-align: center; display: inline-block;" min="0">
        <input type="hidden" name="pid" value="<%=product.getProdId()%>">
        <button type="submit" name="Update" class="btn btn-sm btn-primary" style="font-weight: bold;">Update</button>
    </form>
     
<td class="text-center" style="vertical-align: middle;">
    <a href="cartDetails.jsp?add=1&uid=<%=userName%>&pid=<%=product.getProdId()%>&avail=<%=product.getProdQuantity()%>&qty=<%=prodQuantity%>" 
       class="btn btn-sm btn-success" 
       style="font-weight: bold; width: 80px; padding: 6px 12px;">
        Add
    </a>
</td>

<td class="text-center" style="vertical-align: middle;">
    <a href="cartDetails.jsp?add=0&uid=<%=userName%>&pid=<%=product.getProdId()%>&avail=<%=product.getProdQuantity()%>&qty=<%=prodQuantity%>" 
       class="btn btn-sm btn-danger" 
       style="font-weight: bold; width: 80px; padding: 6px 12px;">
        Remove
    </a>
</td>
                <td class="text-center" style="vertical-align: middle;">Rs <%=currAmount%></td>
                </tr>
                <%
                }
                }
                %>
                
                <tr style="background-color: #0284c7; color: white;">
                    <td colspan="6" style="text-align: center;">Total Amount to Pay (in Rupees)</td>
                    <td>Rs <%=totAmount%></td>
                </tr>
                
                <%
                if (totAmount != 0) {
                %>
                    <tr style="background-color: #0284c7; color: white;">
                        <td colspan="4" style="text-align: center;">
							<form method="post">
                                <button formaction="userHome.jsp" style="background-color: red; color: white;">Cancel</button>
                            </form>
						</td>	
                        <td colspan="3" align="center">
                            <form method="post">
                                <button style="background-color: rgb(7, 178, 7); color: white;" formaction="payment.jsp?amount=<%=totAmount%>">Pay Now</button>
                            </form>
                        </td>
                    </tr>
                <%
                }
                %>
            </tbody>
        </table>
    </div>
	<!-- End of Product Item List -->

    <%@ include file="footer.html" %>
</body>
</html>