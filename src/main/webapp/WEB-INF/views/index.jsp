<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ page contentType="text/html; charset=UTF-8" %>

<html>
<head>
<title>Students</title>

<style>
    body {
        font-family: 'Segoe UI', sans-serif;
        background: #f8fafc;
        padding: 30px;
    }

    .container {
        width: 80%;
        margin: auto;
        background: white;
        padding: 25px;
        border-radius: 12px;
        box-shadow: 0 4px 15px rgba(0,0,0,0.08);
    }

    h2 {
        text-align: center;
        margin-bottom: 20px;
        color: #1f2937;
    }

    .btn {
        display: inline-block;
        padding: 10px 18px;
        background: #16a34a; /* professional green */
        color: white;
        text-decoration: none;
        border-radius: 6px;
        font-weight: 500;
        transition: 0.3s;
    }

    .btn:hover {
        background: #15803d;
    }

    table {
        width: 100%;
        border-collapse: collapse;
        margin-top: 20px;
    }

    th {
        background: #111827;
        color: white;
        padding: 12px;
        text-align: left;
    }

    td {
        padding: 12px;
        border-bottom: 1px solid #e5e7eb;
    }

    tr:hover {
        background: #f1f5f9;
    }
</style>
</head>

<body>

<div class="container">
    <h2>Student Management</h2>

    <a class="btn" href="/addStudent">+ Add Student</a>

    <table>
        <tr>
            <th>Name</th>
            <th>Email</th>
            <th>Course</th>
        </tr>

        <c:forEach var="s" items="${students}">
        <tr>
            <td>${s.name}</td>
            <td>${s.email}</td>
            <td>${s.course.title}</td>
        </tr>
        </c:forEach>

    </table>
</div>

</body>
</html>