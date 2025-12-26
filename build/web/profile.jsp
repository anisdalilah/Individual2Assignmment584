<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Profile Details</title>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background-color: #f9f3f3; 
            margin: 0;
            padding: 0;
        }

        .profile-container {
            width: 70%;
            margin: 30px auto;
            background: #ffffff;
            border-radius: 12px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
            padding: 30px;
            border: 3px solid #a7c7a9; 
        }

        h2 {
            text-align: center;
            color: #a7c7a9; 
            margin-bottom: 20px;
        }

        .profile-card {
            background-color: #fdf6f6; 
            border: 2px solid #a7c7a9;
            border-radius: 8px;
            padding: 15px;
            margin-bottom: 15px;
        }

        .profile-card strong {
            color: #d77a7a; 
        }

        .btn-container {
            text-align: center;
            margin-top: 20px;
            display: flex;
            justify-content: center;
            gap: 10px;
        }

        .btn-styled {
            background-color: #a7c7a9;
            color: white;
            padding: 12px 20px;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            cursor: pointer;
            transition: 0.3s ease;
            text-decoration: none;
        }

        .btn-styled:hover {
            background-color: #d77a7a;
            transform: scale(1.05);
        }
    </style>
</head>
<body>
    <div class="profile-container">
        <h2>🍓 Profile Saved Successfully! 🍵</h2>

        <div class="profile-card">
            
            <p><strong>Name:</strong> ${profile.name}</p>
            <p><strong>Student ID:</strong> ${profile.studentId}</p>
            <p><strong>Program:</strong> ${profile.program}</p>
            <p><strong>Email:</strong> ${profile.email}</p>
            <p><strong>Hobbies:</strong> ${profile.hobbies}</p>
            <p><strong>Introduction:</strong> ${profile.intro}</p>
        </div>
                
        <div class="btn-container">
            <a href="viewProfile.jsp" class="btn-styled">📋 View All Profiles</a>
        </div>
    </div>
</body>
</html>