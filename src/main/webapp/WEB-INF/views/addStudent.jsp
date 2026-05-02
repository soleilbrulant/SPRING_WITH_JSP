<%@ taglib prefix="c" uri="jakarta.tags.core" %>
    <%@ page contentType="text/html; charset=UTF-8" %>

        <html>

        <head>
            <title>Add Student</title>

            <style>
                body {
                    font-family: 'Segoe UI', sans-serif;
                    background: #f8fafc;
                }

                .form-container {
                    width: 420px;
                    margin: 100px auto;
                    background: white;
                    padding: 25px;
                    border-radius: 12px;
                    box-shadow: 0 4px 15px rgba(0, 0, 0, 0.08);
                }

                h2 {
                    text-align: center;
                    color: #1f2937;
                }

                input,
                select {
                    width: 100%;
                    padding: 12px;
                    margin: 10px 0;
                    border: 1px solid #d1d5db;
                    border-radius: 6px;
                    font-size: 14px;
                    outline: none;
                    transition: 0.2s;
                }

                input:focus,
                select:focus {
                    border-color: #2563eb;
                    box-shadow: 0 0 0 2px rgba(37, 99, 235, 0.2);
                }

                button {
                    width: 100%;
                    padding: 12px;
                    background: #16a34a;
                    color: white;
                    border: none;
                    border-radius: 6px;
                    font-size: 15px;
                    font-weight: 500;
                    cursor: pointer;
                    transition: 0.3s;
                }

                button:hover {
                    background: #15803d;
                }

                a {
                    display: block;
                    margin-top: 12px;
                    text-align: center;
                    text-decoration: none;
                    color: #2563eb;
                    font-weight: 500;
                }

                a:hover {
                    text-decoration: underline;
                }
            </style>
        </head>

        <body>

            <div class="form-container">
                <h2>Add Student</h2>

                <form action="/saveStudent" method="post">
                    <input type="text" name="name" placeholder="Enter Name" required />
                    <input type="email" name="email" placeholder="Enter Email" required />

                    <select name="courseId" required>
                        <option value="" disabled selected>-- Select Course --</option>

                        <c:forEach var="c" items="${courses}">
                            <option value="${c.id}">${c.title}</option>
                        </c:forEach>
                    </select>

                    <button type="submit">Save</button>
                </form>

                <a href="/">&larr; Back</a>
            </div>

        </body>

        </html>