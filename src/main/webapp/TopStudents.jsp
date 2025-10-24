<%@ page import="java.util.*, Codegnan.WeeklyTest.BModel.PerformanceModel" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Performance Reports</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, sans-serif;
            background: #f7f9fc;
            margin: 0;
            padding: 0;
        }

        
        .navbar {
            background: #0a74da;
            color: #fff;
            display: flex;
            align-items: center;
            padding: 12px 20px;
        }
        .navbar h2 {
            flex: 1;
            margin: 0;
            text-align: center;
            font-size: 20px;
        }
        .close-btn {
            background: #dc3545;
            color: #fff;
            border: none;
            border-radius: 5px;
            padding: 6px 14px;
            font-size: 14px;
            cursor: pointer;
            transition: background 0.3s ease;
        }
        .close-btn:hover {
            background: #a71d2a;
        }

      
        .container {
            max-width: 900px;
            margin: 40px auto;
            background: #fff;
            border-radius: 12px;
            padding: 30px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.15);
        }
        .form-inline {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 15px;
            flex-wrap: wrap;
            margin-bottom: 25px;
        }
        select, input[type="date"], .btn {
            padding: 10px;
            font-size: 15px;
            border-radius: 8px;
            border: 1px solid #ccc;
        }
        select, input[type="number"], .btn {
            padding: 10px;
            font-size: 15px;
            border-radius: 8px;
            border: 1px solid #ccc;
        }
        select, input[type="date"] {
            min-width: 180px;
        }
        .btn {
            background: #0a74da;
            color: #fff;
            font-weight: bold;
            border: none;
            cursor: pointer;
            transition: background 0.3s ease;
        }
        .btn:hover {
            background: #084c9e;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 25px;
        }
        th, td {
            padding: 12px;
            border: 1px solid #ccc;
            text-align: center;
        }
        th {
            background: #0a74da;
            color: #fff;
        }
        tr:nth-child(even) {
            background: #f1f5ff;
        }
    </style>
</head>
<body>

<%
    String user = (String) session.getAttribute("mentorname");
    if (user == null) {
        response.sendRedirect("index.jsp");
    }
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
    response.setHeader("Pragma", "no-cache");
    response.setHeader("Expires", "0");
%>
<div class="navbar">
    <button class="close-btn" onclick="window.location.href='MentorLoginDashBoard.jsp'">✖ Close</button>
    <h2>📊 Top Performance Report</h2>
</div>

<div class="container">
    <form method="post" action="topstudents" class="form-inline">
        <!-- Batch Selection -->
        <select name="batch" required>
            <option value="">Select Batch</option>
            <option value="jfs_20">jfs_20</option>
            <option value="jfs_22">jfs_22</option>
            <option value="jfs_24">jfs_24</option>
            <option value="jfs_26">jfs_26</option>
            <option value="jfs_28">jfs_28</option>
        </select>

        <input type="number" name="number" placeholder="no of records" required>

        <button type="submit" class="btn">View Report</button>
    </form>

    <%
        LinkedList<PerformanceModel> topstd = 
            (LinkedList<PerformanceModel>) request.getAttribute("topstd");
        String batch = request.getParameter("batch");
        

        if (topstd != null && !topstd.isEmpty()) {
    %>
        <h3 style="margin-top:30px; color:#333;">Results for <%= batch %> </h3>
        <table>
            <tr>
                <th>Student ID</th>
                <th>Name</th>
                <th>Obtained Score</th>
                <th>Total Score</th>
            </tr>
            <%
                for (PerformanceModel pm : topstd) {
            %>
                <tr>
                    <td><%= pm.getId() %></td>
                    <td><%= pm.getName() %></td>
                    <td><%= pm.getObtainedscore() %></td>
                    <td><%= pm.getTotalscore() %></td>
                </tr>
            <%
                }
            %>
        </table>
    <% } else if (batch != null) { %>
        <p style="color:red; text-align:center;">No records found for this batch and date.</p>
    <% } %>
</div>

</body>
</html>
