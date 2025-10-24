package Codegnan.WeeklyTest.AController;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import Codegnan.WeeklyTest.BModel.FetchUsersModel;

@WebServlet("/fetchusers")
public class FetchUsersController extends HttpServlet {
    public void doPost(HttpServletRequest req,HttpServletResponse res) throws ServletException, IOException {
        String batch=req.getParameter("batch");
        ArrayList<FetchUsersModel> users = new ArrayList<>();
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection c = DriverManager.getConnection("jdbc:mysql://localhost:3306/codegnan", "root", "Code@123.");
            
            PreparedStatement st = c.prepareStatement("SELECT * FROM registration WHERE batchno = ? ORDER BY idno ASC");
            st.setString(1, batch);
            
            ResultSet rs = st.executeQuery();
            while (rs.next()) {
                users.add(new FetchUsersModel(rs.getString("idno"), rs.getString("username")));
            }
            
            req.setAttribute("userlist", users);
            RequestDispatcher dispatcher = req.getRequestDispatcher("GivePermission.jsp");
            dispatcher.forward(req, res);
            
            rs.close();
            st.close();
            c.close();
            
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
    }
}
