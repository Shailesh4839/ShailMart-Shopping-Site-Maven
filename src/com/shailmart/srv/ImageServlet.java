package com.shailmart.srv;

import com.shailmart.utility.DBUtil;

import java.io.IOException;
import java.io.InputStream;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/ImageServlet")
public class ImageServlet extends HttpServlet 
{
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException 
	{
        String email = request.getParameter("email");
        if (email == null) 
		{
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Missing email parameter");
            return;
        }

        try (Connection con = DBUtil.provideConnection();
             PreparedStatement ps = con.prepareStatement("SELECT userimage FROM user WHERE email = ?")) 
		{
            ps.setString(1, email);
            try (ResultSet rs = ps.executeQuery()) 
			{
                if (rs.next()) 
				{
                    byte[] imgData = rs.getBytes("userimage");
                    response.setContentType("userimage/jpg");
                    response.getOutputStream().write(imgData);
                } 
				else 
				{
                    response.sendError(HttpServletResponse.SC_NOT_FOUND, "User not found");
                }
            }
        } 
		catch (SQLException e) 
		{
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Database error");
            e.printStackTrace();
        }
    }
}