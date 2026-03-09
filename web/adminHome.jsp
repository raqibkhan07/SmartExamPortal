<!DOCTYPE html>
<html>
    <head>

        <title>SmartExam portal - Admin Panel</title>

        <style>

            body{
                margin:0;
                font-family:Arial;
                background:#f4f4f4;
            }

            .header{
                background:#2c3e50;
                color:white;
                padding:15px;
                display:flex;
                align-items:center;
            }

            .menu-icon{
                font-size:25px;
                cursor:pointer;
                margin-right:20px;
            }

            .sidebar{
                height:100%;
                width:220px;
                position:fixed;
                background:#34495e;
                padding-top:20px;
                transition:0.3s;
            }

            .sidebar a{
                display:block;
                color:white;
                padding:15px;
                text-decoration:none;
            }

            .sidebar a:hover{
                background:#1abc9c;
            }

            .hide{
                margin-left:-220px;
            }

            .main{
                margin-left:220px;
                padding:20px;
                transition:0.3s;
            }

            .slider{
                width:100%;
                height:500px;
                overflow:hidden;
            }

            .slides{
                width:100%;
                height:500px;
                display:none;
            }
            .sidebar i{
                margin-right:10px;
            }

            .box{
                background:white;
                display:inline-block;
                width:200px;
                margin:20px;
                padding:25px;
                box-shadow:0px 0px 10px gray;
                text-align:center;
            }

            .footer{
                position:fixed;
                bottom:0;
                width:100%;
                background:#0b2b52;
                color:white;
                text-align:center;
                padding:10px;
            }

        </style>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

    </head>

    <body>

        <div class="header">

            <span class="menu-icon" onclick="toggleSidebar()">&#9776;</span>

            <h2>SmartExam portal - Admin Panel</h2>

        </div>

        <div class="sidebar" id="sidebar">

            <div class="sidebar" id="sidebar">

                <a href="adminHome.jsp">
                    <i class="fa-solid fa-house"></i> Home
                </a>

                <a href="addQuestion.jsp">
                    <i class="fa-solid fa-circle-plus"></i> Add Question
                </a>

                <a href="studentList.jsp">
                    <i class="fa-solid fa-user-graduate"></i> Student List
                </a>

                <a href="adminResult.jsp">
                    <i class="fa-solid fa-chart-column"></i> Results
                </a>

                <a href="logout.jsp">
                    <i class="fa-solid fa-right-from-bracket"></i> Logout
                </a>

            </div>

        </div>

        <div class="main" id="main">

            <div class="slider">

            <img class="slides" src="images\exam 1.jpg">
            <img class="slides" src="images\exam2.webp">
            <img class="slides" src="images\exam3.jpg">
            <img class="slides" src="images\exam4.webp">

            </div>

            <br>

            <div class="box">
                <h3>Add Question</h3>
            </div>

            <div class="box">
                <h3>Students</h3>
            </div>

            <div class="box">
                <h3>Results</h3>
            </div>

        </div>

        <div class="footer">

            <p>© 2026 SmartExam portal | Developed by Raqib Khan</p>

        </div>

        <script>

            function toggleSidebar() {

                var sidebar = document.getElementById("sidebar");
                var main = document.getElementById("main");

                sidebar.classList.toggle("hide");

                if (main.style.marginLeft === "0px") {
                    main.style.marginLeft = "220px";
                } else {
                    main.style.marginLeft = "0px";
                }

            }

            /* Image Slider */

            var index = 0;

            showSlides();

            function showSlides() {

                var i;

                var slides = document.getElementsByClassName("slides");

                for (i = 0; i < slides.length; i++) {
                    slides[i].style.display = "none";
                }

                index++;

                if (index > slides.length) {
                    index = 1;
                }

                slides[index - 1].style.display = "block";

                setTimeout(showSlides, 3000);

            }

        </script>

    </body>
</html>