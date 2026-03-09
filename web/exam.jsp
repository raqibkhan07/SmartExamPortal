<%-- 
    Document   : exam
    Created on : 4 Mar, 2026, 10:12:46 AM
    Author     : Raqib
--%>

<%@page import="java.sql.*"%>
<%@page import="DB.DBConnection"%>

<!DOCTYPE html>
<html>
    <head>

        <title>Online Exam</title>

        <style>

            body{
                font-family:Arial;
                background:#f4f6f9;
                margin:0;
            }

            .header{
                background:#0b2b52;
                color:white;
                font-size: 30px;
                padding:30px;
                margin-bottom: 60px;
            }

            .timer{
                float:right;
                font-size:28px;
                color:#ffcc00;
                
            }

            .container{
                display:flex;
            }

            .questions{
                width:70%;
                padding:30px;
            }

            .navigation{
                width:30%;
                background:#eee;
                padding:20px;
            }

            .qbox{
                display:none;
                background:white;
                padding:20px;
                box-shadow:0 0 10px gray;
            }

            .nav-btn{
                padding:10px;
                margin:5px;
                width:40px;
                cursor:pointer;
            }

            .attempted{
                background:green;
                color:white;
            }

            .unattempted{
                background:red;
                color:white;
            }

            button{
                padding:10px 20px;
                background:#0b2b52;
                color:white;
                border:none;
                cursor:pointer;
            }

            .submit{
                background:red;
                float:right;
            }

        </style>

    </head>

    <body>

        <div class="header">

            <h2>Online Exam System</h2>

            <div class="timer">
                Time Left: <span id="time">60:00</span>
            </div>

        </div>

        <form id="examForm" action="SubmitExamServlet" method="post">

            <div class="container">

                <div class="questions">

                    <%

                        Connection con = DBConnection.getConnection();
                        Statement st = con.createStatement();
                        ResultSet rs = st.executeQuery("select * from questions");

                        int i = 0;

                        while (rs.next()) {

                            i++;

                    %>

                    <div class="qbox" id="q<%=i%>" style="display:<%= (i == 1) ? "block" : "none"%>">

                        <h3>Q<%=i%>: <%=rs.getString("question")%></h3>

                        <input type="radio" name="q<%=rs.getInt("id")%>"
                               value="<%=rs.getString("option1")%>"
                               onclick="markAttempted(<%=i%>)">
                        <%=rs.getString("option1")%><br>

                        <input type="radio" name="q<%=rs.getInt("id")%>"
                               value="<%=rs.getString("option2")%>"
                               onclick="markAttempted(<%=i%>)">
                        <%=rs.getString("option2")%><br>

                        <input type="radio" name="q<%=rs.getInt("id")%>"
                               value="<%=rs.getString("option3")%>"
                               onclick="markAttempted(<%=i%>)">
                        <%=rs.getString("option3")%><br>

                        <input type="radio" name="q<%=rs.getInt("id")%>"
                               value="<%=rs.getString("option4")%>"
                               onclick="markAttempted(<%=i%>)">
                        <%=rs.getString("option4")%><br>

                        <br>

                        <button type="button" onclick="prevQuestion(<%=i%>)">
                            Previous
                        </button>

                        <button type="button" onclick="nextQuestion(<%=i%>)">
                            Next
                        </button>

                    </div>

                    <%

                        }

                    %>

                    <br>

                    <button class="submit">Submit Exam</button>

                </div>

                <!-- Navigation Panel -->

                <div class="navigation">

                    <h3>Questions</h3>

                    <%    for (int j = 1; j <= i; j++) {

                    %>

                    <button type="button"
                            class="nav-btn unattempted"
                            id="nav<%=j%>"
                            onclick="jump(<%=j%>)">

                        <%=j%>

                    </button>

                    <%

                        }

                    %>

                </div>

            </div>

        </form>

        <script>

                    /* Next */

                            function nextQuestion(id){

                            document.getElementById("q" + id).style.display = "none";
                                    document.getElementById("q" + (id + 1)).style.display = "block";
                                    }

                    /* Previous */

                    function prevQuestion(id){

                    if (id > 1){

                    document.getElementById("q" + id).style.display = "none";
                            document.getElementById("q" + (id - 1)).style.display = "block";
                            }

                    }

                    /* Jump */

                    function jump(id){

                    let boxes = document.getElementsByClassName("qbox");
                            for (let i = 0; i < boxes.length; i++){

                    boxes[i].style.display = "none";
                            }

                    document.getElementById("q" + id).style.display = "block";
                            }

                    /* Mark Attempt */

                    function markAttempted(id){

                    document.getElementById("nav" + id)
                            .classList.remove("unattempted");
                            document.getElementById("nav" + id)
                            .classList.add("attempted");
                            }

                    /* Timer */

                    let time = 3600;
                            let timer = setInterval(function(){

                            let m = Math.floor(time / 60);
                                    let s = time % 60;
                                    document.getElementById("time").innerHTML =
                                    m + ":" + (s < 10?"0":"") + s;
                                    time--;
                                    if (time < 0){

                            clearInterval(timer);
                                    document.getElementById("examForm").submit();
                                    }

                            }, 1000);

        </script>

    </body>
</html>