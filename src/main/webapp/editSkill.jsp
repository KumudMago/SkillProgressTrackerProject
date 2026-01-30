<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="model.Skill" %>

<%
Skill s = (Skill) request.getAttribute("skill");
if(s == null){
    response.sendRedirect("dashboard");
}
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Edit Skill</title>
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">

<style>
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Inter', sans-serif;
}

body{
    min-height:100vh;
    background:linear-gradient(
        135deg,
        rgb(105, 15, 29),
        #c7557b,
        #f1d0db
    );
    display:flex;
    align-items:center;
    justify-content:center;
}

/* Card */
.edit-card{
    width:420px;
    background:#fff;
    padding:35px;
    border-radius:22px;
    box-shadow:0 25px 50px rgba(0,0,0,0.25);
}

.edit-card h2{
    text-align:center;
    color:rgb(105, 15, 29);
    margin-bottom:25px;
}

/* Form */
.form-group{
    margin-bottom:18px;
}

label{
    font-size:14px;
    font-weight:600;
    color:#555;
    display:block;
    margin-bottom:6px;
}

input, select, textarea{
    width:100%;
    padding:12px;
    border-radius:12px;
    border:1px solid #ccc;
    font-size:14px;
    outline:none;
}

input:focus, select:focus, textarea:focus{
    border-color:rgb(105, 15, 29);
}

/* Progress preview */
.progress-preview{
    height:20px;
    background:#eee;
    border-radius:15px;
    overflow:hidden;
    margin-top:8px;
}

.progress-fill{
    height:100%;
    background:linear-gradient(
        135deg,
        rgb(105, 15, 29),
        #c7557b
    );
    text-align:center;
    color:white;
    font-size:12px;
    font-weight:600;
}

/* Buttons */
.btn-group{
    display:flex;
    justify-content:space-between;
    margin-top:25px;
}

.btn{
    border:none;
    padding:12px 22px;
    border-radius:25px;
    font-size:14px;
    font-weight:600;
    cursor:pointer;
    transition:0.3s;
}

/* Save */
.btn-update{
    background:rgb(105, 15, 29);
    color:white;
}

.btn-update:hover{
    background:#c7557b;
}

/* Cancel */
.btn-cancel{
    background:#f1d0db;
    color:rgb(105, 15, 29);
    text-decoration:none;
    display:flex;
    align-items:center;
    justify-content:center;
}

.btn:hover{
    transform:scale(1.05);
}

</style>
</head>

<body>

<div class="edit-card">
    <h2>✏️ Edit Skill</h2>

    <form action="updateSkillAndProgress" method="post">

<input type="hidden" name="skillId" value="<%= s.getId() %>">

<!-- Skill Name -->
<div class="form-group">
  <label>Skill Name</label>
  <input type="text" value="<%= s.getSkillName() %>" readonly>
</div>

<!-- Level -->
<div class="form-group">
  <label>Level</label>
  <select name="level">
    <option <%= s.getLevel().equals("Beginner")?"selected":"" %>>Beginner</option>
    <option <%= s.getLevel().equals("Intermediate")?"selected":"" %>>Intermediate</option>
    <option <%= s.getLevel().equals("Advanced")?"selected":"" %>>Advanced</option>
  </select>
</div>

<!-- Progress -->
<div class="form-group">
  <label>Progress (%)</label>
  <input type="number" name="progress" min="0" max="100"
         value="<%= s.getProgress() %>" oninput="updateBar(this.value)">

  <div class="progress-preview">
    <div class="progress-fill" id="bar"
         style="width:<%= s.getProgress() %>%">
      <%= s.getProgress() %>%
    </div>
  </div>
</div>

<!-- Notes -->
<div class="form-group">
  <label>Notes</label>
  <textarea name="notes" placeholder="What did you work on today?"></textarea>
</div>

<div class="btn-group">
  <button class="btn btn-update">Save Changes</button>
  <a href="dashboard" class="btn btn-cancel">Cancel</a>
</div>

</form>

</div>

<script>
function updateBar(val){
    const bar = document.getElementById("bar");
    bar.style.width = val + "%";
    bar.innerText = val + "%";
}
</script>


</body>
</html>
