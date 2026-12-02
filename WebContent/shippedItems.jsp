<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="ISO-8859-1"%>
<%@ page import="com.shailmart.service.impl.*, com.shailmart.beans.*, com.shailmart.service.*, java.util.*"%>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Home</title>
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
        }
        .content {
            margin-left: 250px; /* Adjust this margin based on sidebar width */
            padding: 20px 30px 20px 30px !important;
            transition: margin-left 0.3s; /* Smooth transition for margin change */
        }
        .sidebar.collapsed ~ .content {
            margin-left: 100px; /* Adjust margin when sidebar is collapsed */
        }
        .table-container {
            background-color: #bae6fd;
             padding: 5px;
            padding-bottom: 20px;
        }
        
.table-container, 
div[class*="container"] {
    background-color: #bae6fd;
    padding: 3px 15px 7px 15px !important;  /* Order: Top (15px), Right (50px), Bottom (20px), Left (50px) */
    border-radius: 6px;
    box-sizing: border-box;
}
	
        .footer {
            position: absolute;
            left: 250px; /* Adjust this based on sidebar width */
            bottom: 0;
            width: calc(100% - 250px); /* Adjust width based on sidebar width */
            background-color:#092540;
            color: white;
            text-align: center;
            padding: 10px;
            margin-top: 20px;
            transition: left 0.3s, width 0.3s; /* Smooth transition for footer adjustments */
        }
        .sidebar.collapsed ~ .footer {
            left: 60px; /* Adjust position when sidebar is collapsed */
            width: calc(100% - 60px); /* Adjust width when sidebar is collapsed */
        }
        .table>tbody>tr>td, .table>tbody>tr>th, .table>tfoot>tr>td, .table>tfoot>tr>th,
        .table>thead>tr>td, .table>thead>tr>th {
            border: 1px solid black !important;
        }
        .status-cancelled {
            color: red;
            font-weight: bold;
        }
        .status-shipped, .status-placed {
            color: green;
            font-weight: bold;
        }
    </style>
</head>
<body>

    <%
    /* Checking the user credentials */
    String userType = (String) session.getAttribute("usertype");
    String userName = (String) session.getAttribute("username");
    String password = (String) session.getAttribute("password");
    if (userType == null || !userType.equals("admin")) 
	{
        response.sendRedirect("login.jsp?message=Access Denied, Login as admin!!");
    } 
	else if (userName == null || password == null) 
	{
        response.sendRedirect("login.jsp?message=Session Expired, Login Again!!");
    }
    %>

    <%@ include file="adminheader.jsp" %>

    <div class="content">
        <div class="table-container">
            <div class="text-center" style="color: black; font-size: 24px; font-weight: bold; margin-top: 3px; margin-bottom: 8px;">  
                Orders  
            </div>  
            <div class="container-fluid">
                <div class="table-responsive">
                    <table class="table table-hover table-sm">
                        <thead style="background-color: #0284c7; color: white; font-size: 18px;">  
                            <tr>
                                <th>TransactionId</th>
                                <th>ProductId</th>
                                <th>Username</th>
                                <th>Address</th>
                                <th>Quantity</th>
                                <th>Amount</th>
                                <th>Status</th>
                            </tr>
                        </thead>
                        <tbody style="background-color: #bae6fd;">
                            <%
                            OrderServiceImpl orderdao = new OrderServiceImpl();
                            List<OrderBean> orders = orderdao.getAllOrders();  //Retrieve all orders
                            int count = 0;
                            for (OrderBean order : orders) 
							{
                                String transId = order.getTransactionId();
                                String prodId = order.getProductId();
                                int quantity = order.getQuantity();
                                int shipped = order.getShipped();  //Get the shipped status
                                String userId = new TransServiceImpl().getUserId(transId);
                                String userAddr = new UserServiceImpl().getUserAddr(userId);

                                // Determine status and corresponding CSS class based on `shipped` value 
                                String status;
                                String statusClass;
                                if (shipped == 2) 
								{
                                    status = "CANCELLED";
                                    statusClass = "status-cancelled";
                                } 
								else if (shipped == 1) 
								{
                                    status = "SHIPPED";
                                    statusClass = "status-shipped";
                                } 
								else if (shipped == 0) 
								{
                                    status = "ORDER_PLACED";
                                    statusClass = "status-placed";
                                } 
								else 
								{
                                    status = "UNKNOWN";
                                    statusClass = "status-placed"; // Default class 
                                }

                                if (shipped != 0 || shipped == 2) 
								{
                                    count++;
                            %>
                            <tr>
                                <td><%= transId %></td>
                                <td><a href="./updateProduct.jsp?prodid=<%= prodId %>"><%= prodId %></a></td>
                                <td><%= userId %></td>
                                <td><%= userAddr %></td>
                                <td><%= quantity %></td>
                                <td>Rs. <%= order.getAmount() %></td>
                                <td class="<%= statusClass %>"><%= status %></td>
                            </tr>
                            <%
                                }
                            }
							%>
							<%
                            if (count == 0) {
                            %>
                            <tr style="background-color: #b341ab; color: white;">  
                                <td colspan="7" style="text-align: center;">No Items Available</td>
                            </tr>
                            <%
                            }
                            %>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>

    <div class="footer">
        <p>ShailMart &copy; 2025. All Rights Reserved.</p>
    </div>
</body>
</html>