<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Your Profile</title>
    <link rel="stylesheet" href="css/style.css">

    <style>

        body {
            margin: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #3D1839;
            color: #333;
        }

        h1 {
            text-align: center;
            color: white;
            margin-top: 40px;
            font-size: 36px;
        }
        
        .profile-card {
            width: 80%;
            max-width: 800px;
            margin: 40px auto;
            background-color: #ffffff;
            box-shadow: 0 8px 20px rgba(0,0,0,0.15);
            border-radius: 12px;
            overflow: hidden;
            padding: 30px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        th, td {
            padding: 15px 20px;
            font-size: 16px;
            text-align: left;
        }

        th {
            width: 30%;
            background-color: #A3008D;
            color: #ffffff;
            font-weight: 600;
        }

        tr:nth-child(even) td {
            background-color: #f9f9f9;
        }

        tr:last-child td {
            border-bottom: none;
        }

        .intro-box {
            white-space: pre-wrap;
            line-height: 1.6;
        }

        .back-link {
            display: block;
            width: fit-content;
            margin: 30px auto 0;
            text-align: center;
            padding: 12px 25px;
            font-size: 18px;
            text-decoration: none;
            color: #ffffff;
            background-color: black;
            border-radius: 8px;
            transition: 0.3s;
        }

        .back-link:hover {
            background-color: #A3008D;
        }

        @media (max-width: 600px) {
            th, td {
                display: block;
                width: 100%;
                text-align: left;
            }

            th {
                background-color: transparent;
                color: #003366;
                padding-top: 10px;
            }

            tr {
                margin-bottom: 10px;
                display: block;
                border-bottom: 1px solid #ddd;
            }

            .back-link {
                font-size: 16px;
                padding: 10px 20px;
            }
        }
    </style>
</head>
<body>

    <h1>Your Personal Profile</h1>

    <div class="profile-card">
        <table>
            <tr>
                <th>Name</th>
                <td>${name}</td>
            </tr>
            <tr>
                <th>Student ID</th>
                <td>${studentId}</td>
            </tr>
            <tr>
                <th>Program</th>
                <td>${program}</td>
            </tr>
            <tr>
                <th>Email</th>
                <td>${email}</td>
            </tr>
            <tr>
                <th>Hobbies</th>
                <td>${hobbies}</td>
            </tr>
            <tr>
                <th>Self Introduction</th>
                <td class="intro-box">${intro}</td>
            </tr>
        </table>

        <a href="index.html" class="back-link">Go Back to Homepage</a>
    </div>

</body>
</html>
