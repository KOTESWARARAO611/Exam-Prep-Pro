<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, Codegnan.WeeklyTest.BModel.FetchUsersModel" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Permission Management System</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f4f7f6;
            color: #333;
        }

        .header {
            background-color: #2c3e50;
            color: #fff;
            padding: 15px 25px;
            text-align: center;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
        }

        .header h1 {
            margin: 0;
            font-size: 24px;
        }

        .container {
            max-width: 1000px;
            margin: 25px auto;
            padding: 25px;
            background-color: #fff;
            border-radius: 10px;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
            position: relative;
        }

        .controls {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 25px;
            padding-bottom: 15px;
            border-bottom: 1px solid #eee;
            flex-wrap: wrap;
        }

        .left-controls {
            display: flex;
            align-items: center;
            flex: 1;
        }

        .search-input-group {
            position: relative;
            width: 250px;
        }

        .search-input-group input {
            width: 100%;
            padding: 10px 15px 10px 40px;
            border: 1px solid #ddd;
            border-radius: 6px;
            font-size: 15px;
        }

        .search-icon {
            position: absolute;
            left: 15px;
            top: 50%;
            transform: translateY(-50%);
            color: #888;
        }

        .right-controls {
            margin-left: auto;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .batch-select {
            padding: 10px;
            font-size: 15px;
            border-radius: 6px;
            border: 1px solid #ddd;
        }

        .action-button {
            background-color: #007bff;
            color: #fff;
            padding: 10px 15px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 14px;
            font-weight: 500;
        }

        .action-button:hover {
            background-color: #0056b3;
        }

        .action-button.cancel {
            background-color: #6c757d;
        }

        .action-button.cancel:hover {
            background-color: #5a6268;
        }

        .close-fixed {
            position: fixed;
            top: 20px;
            left: 20px;
            z-index: 9999;
        }

        h2 {
            font-size: 20px;
            text-align: center;
            margin-bottom: 15px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            background-color: #fff;
            border-radius: 8px;
            overflow: hidden;
            box-shadow: 0 1px 5px rgba(0, 0, 0, 0.05);
        }

        th, td {
            padding: 12px 10px;
            text-align: center;
            border-bottom: 1px solid #eee;
        }

        th {
            background-color: #e9ecef;
            font-weight: 600;
            font-size: 13px;
            text-transform: uppercase;
            color: #555;
        }

        tr:hover {
            background-color: #f8f9fa;
        }

        .checkbox input[type="checkbox"] {
            transform: scale(1.2);
            cursor: pointer;
        }

        .form-buttons {
            text-align: center;
            margin-top: 20px;
        }

        .form-buttons input,
        .form-buttons button {
            margin: 0 10px;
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

<button type="button" class="action-button cancel close-fixed" onclick="window.location.href='MentorLoginDashBoard.jsp'">✖ Close</button>

<div class="header">
    <h1>Permission Management System</h1>
</div>

<div class="container">
    <div class="controls">
        <div class="left-controls">
            <div class="search-input-group">
                <span class="search-icon">🔍</span>
                <input type="text" id="userSearchInput" placeholder="Search users...">
            </div>
        </div>

        <div class="right-controls">
            <form action="fetchusers" method="post" style="display: flex; align-items: center; gap: 10px;">
                <select class="batch-select" name="batch" id="batchSelect">
                    <option value="">Select Batch</option>
                    <option value="jfs_20">jfs_20</option>
                    <option value="jfs_22">jfs_22</option>
                    <option value="jfs_24">jfs_24</option>
                    <option value="jfs_26">jfs_26</option>
                    <option value="jfs_28">jfs_28</option>
                </select>
                <button class="action-button" type="submit">Get Data</button>
            </form>
        </div>
    </div>

    <h2>User Permissions</h2>
    <p style="color: green;">${permissionsaved}</p>
    <form action="savepermission" method="post">
        <table id="userTable">
            <thead>
                <tr>
                    <th>IDno</th>
                    <th>Name</th>
                    <th>Permission</th>
                </tr>
            </thead>
            <tbody>
                <%
                    List<FetchUsersModel> users = (List<FetchUsersModel>) request.getAttribute("userlist");
                    if (users != null && !users.isEmpty()) {
                        for (FetchUsersModel u : users) {
                %>
                <tr>
                    <td><%= u.getIdno() %></td>
                    <td><%= u.getName() %></td>
                    <td class="checkbox"><input type="checkbox" name="userId" value="<%= u.getIdno() %>"></td>
                </tr>
                <%
                        }
                    } else {
                %>
                <tr>
                    <td colspan="3">No users found.</td>
                </tr>
                <%
                    }
                %>
            </tbody>
        </table>

        <div class="form-buttons">
            <input type="submit" value="💾 Save" class="action-button">
        </div>
    </form>
     

</div>

<script>
    document.addEventListener('DOMContentLoaded', function () {
        const searchInput = document.getElementById('userSearchInput');
        const tableRows = document.querySelectorAll('#userTable tbody tr');

        searchInput.addEventListener('keyup', function () {
            const filter = searchInput.value.toUpperCase();
            tableRows.forEach(row => {
                const idCell = row.cells[1]?.textContent.toUpperCase() || "";
                const nameCell = row.cells[2]?.textContent.toUpperCase() || "";
                row.style.display = (idCell.includes(filter) || nameCell.includes(filter)) ? '' : 'none';
            });
        });
    });
</script>

</body>
</html>
