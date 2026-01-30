<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="model.User" %>
<%@ page import="java.util.*,model.Skill ,dao.SkillDao" %>
<%@ page isELIgnored="false" %>

<%
   User u = (User) session.getAttribute("user");
   if(u == null){
       response.sendRedirect("login.jsp");
       return;
   }
%>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Dashboard</title>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
  <!-- Font Awesome for camera icon -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
  
  <style>
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
  font-family: 'Inter', sans-serif;
}

body {
  background: linear-gradient(
    135deg,
    rgb(105, 15, 29),
    #c7557b,
    #f1d0db
  );
  min-height: 100vh;
}

/* Header */
#header6 {
  height: 70px;
  background: rgb(105, 15, 29);
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 0 40px;
  box-shadow: 0 8px 30px rgba(0,0,0,0.25);
}

#header6 h2 {
  color: white;
  font-weight: 600;
}

#header6 a button {
  background: #f1d0db;
  color: rgb(105, 15, 29);
  border: none;
  border-radius: 25px;
  padding: 10px 25px;
  font-size: 14px;
  font-weight: 600;
  cursor: pointer;
  transition: 0.3s;
}

#header6 a button:hover {
  background: #c7557b;
  color: white;
  transform: scale(1.05);
}

/* Quick Stats */
#quickstats {
  width: 90%;
  margin: 40px auto;
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
  gap: 25px;
}

.card {
  background: white;
  border-radius: 18px;
  padding: 25px;
  height: 200px;
  box-shadow: 0 15px 35px rgba(0,0,0,0.18);
  display: flex;
  flex-direction: column;
  justify-content: center;
}

.card h3 {
  font-size: 15px;
  color: #555;
  margin-bottom: 8px;
}

.card p {
  font-size: 34px;
  font-weight: 700;
  color: rgb(105, 15, 29);
}

/* Add Skill */
#addSkill {
  width: 420px;
  margin: 50px auto;
  background: #fff;
  padding: 30px;
  border-radius: 20px;
  box-shadow: 0 18px 40px rgba(0,0,0,0.2);
}

#addSkill h2 {
  color: rgb(105, 15, 29);
  text-align: center;
  margin-bottom: 20px;
}

#addSkill input,
#addSkill select {
  width: 100%;
  padding: 10px;
  border-radius: 12px;
  border: 1px solid #ccc;
  margin-bottom: 12px;
}

#addSkill button {
  width: 100%;
  margin-top: 15px;
  padding: 12px;
  border-radius: 30px;
  border: none;
  background: rgb(105, 15, 29);
  color: white;
  font-size: 15px;
  font-weight: 600;
  cursor: pointer;
  transition: 0.3s;
}

#addSkill button:hover {
  background: #c7557b;
  transform: scale(1.05);
}

/* Skill Table */
#skillTable {
  width: 92%;
  margin: 50px auto;
  border-collapse: collapse;
  background: white;
  border-radius: 18px;
  overflow: hidden;
  box-shadow: 0 20px 45px rgba(0,0,0,0.25);
}

#skillTable th {
  background: rgb(105, 15, 29);
  color: white;
  padding: 14px;
}

#skillTable td {
  padding: 14px;
  text-align: center;
}

#skillTable tr:nth-child(even) {
  background: #fff7fa;
}

#skillTable tr:hover {
  background: #f1d0db;
}

/* Action Buttons */
.action-btn {
  padding: 6px 14px;
  border-radius: 20px;
  border: none;
  cursor: pointer;
  font-size: 13px;
  font-weight: 600;
}

/* Improved Action Buttons */
.action-btn {
  padding: 8px 18px;
  border-radius: 25px;
  border: none;
  cursor: pointer;
  font-size: 13px;
  font-weight: 600;
  display: inline-flex;
  align-items: center;
  gap: 6px;
  transition: all 0.3s ease;
  box-shadow: 0 6px 15px rgba(0,0,0,0.2);
}

/* Edit Button */
.edit-btn {
  background: linear-gradient(135deg, #5f2c82, #c7557b);
  color: white;
}

.edit-btn:hover {
  transform: scale(1.08);
  box-shadow: 0 10px 25px rgba(95,44,130,0.4);
}

/* Delete Button */
.delete-btn {
  background: linear-gradient(135deg, #b31217, #e52d27);
  color: white;
}

.delete-btn:hover {
  transform: scale(1.08);
  box-shadow: 0 10px 25px rgba(229,45,39,0.45);
}


/* Progress Section */
#progressSection {
  margin: 60px auto;
  width: 92%;
  background: white;
  padding: 40px;
  border-radius: 25px;
  box-shadow: 0 25px 50px rgba(0,0,0,0.25);
}

#progressSection h2 {
  color: rgb(105, 15, 29);
  text-align: center;
  margin-bottom: 20px;
}

.progress-bar {
  height: 22px;
  background: #ddd;
  border-radius: 20px;
  margin-bottom: 15px;
}

.progress-fill {
  background: linear-gradient(
    135deg,
    rgb(105, 15, 29),
    #c7557b
  );
  color: white;
  font-weight: 600;
  border-radius: 20px;
  text-align: center;
}

/* Charts */
.chart-container {
  display: flex;
  justify-content: space-around;
  flex-wrap: wrap;
  margin-top: 30px;
}

canvas {
  max-width: 400px;
  max-height: 300px;
}

/* Profile Panel */
#profilePanel {
  position: fixed;
  top: 0;
  right: -400px;
  width: 400px;
  height: 100%;
  background: #fff;
  box-shadow: -5px 0 25px rgba(0,0,0,0.3);
  z-index: 999;
  transition: right 0.4s ease;
  padding: 20px;
  overflow-y: auto;
}
.profile-img-large {
  width: 150px;
  height: 150px;
  border-radius: 50%;
  object-fit: cover;
  border: 4px solid rgb(105, 15, 29);
}


#profilePanel.active {
  right: 0;
}

#editProfileBtn {
  width: 100%;
  padding: 12px;
  border-radius: 30px;
  border: none;
  background: rgb(105, 15, 29);
  color: white;
  font-size: 15px;
  font-weight: 600;
  cursor: pointer;
}

#editProfileBtn:hover {
  background: #c7557b;
}
.profile-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 15px;
}

#closeProfile {
  font-size: 28px;
  cursor: pointer;
  font-weight: bold;
  color: #999;
}

#closeProfile:hover {
  color: rgb(105, 15, 29);
}
/* ===== Filter Bar Styling ===== */
.filter-bar {
  width: 92%;
  margin: 25px auto;
  display: flex;
  flex-wrap: wrap;
  gap: 12px;
  align-items: center;
  justify-content: space-between;
  background: white;
  padding: 18px 22px;
  border-radius: 22px;
  box-shadow: 0 15px 35px rgba(0,0,0,0.18);
}

/* Inputs & Select */
.filter-bar input,
.filter-bar select {
  flex: 1;
  min-width: 160px;
  padding: 10px 14px;
  border-radius: 20px;
  border: 1px solid #ccc;
  font-size: 14px;
  outline: none;
  transition: 0.3s;
}

.filter-bar input:focus,
.filter-bar select:focus {
  border-color: rgb(105, 15, 29);
  box-shadow: 0 0 0 2px rgba(105, 15, 29, 0.15);
}

/* Apply Button */
.filter-bar button {
  padding: 10px 22px;
  border-radius: 25px;
  border: none;
  background: linear-gradient(135deg, rgb(105, 15, 29), #c7557b);
  color: white;
  font-size: 14px;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.3s ease;
  box-shadow: 0 8px 18px rgba(0,0,0,0.25);
}

/* Hover Effect */
.filter-bar button:hover {
  transform: scale(1.08);
  box-shadow: 0 12px 28px rgba(199,85,123,0.45);
}



</style>

</head>

<body>
  <div id="Container6">
    <!-- Header -->
    <div id="header6">
      <h2>Welcome <%= u.getName() %></h2>
      <div>
      
        <a class="nav-link" href="progressHistory"><button type="button">Progress History</button></a>
        <a href="#" id="openProfileBtn"><button type="button">Profile</button></a>
        <a href="logout"><button type="button">Logout</button></a>
      </div>
    </div>

    <!-- Profile Slide-in Panel -->
    <div id="profilePanel">
      <div class="profile-header">
        <h2>My Profile</h2>
        <span id="closeProfile">&times;</span>
      </div>
      <div class="profile-content">
        <img src="uploads/<%= u.getProfileImage() %>" class="profile-img-large">
        <h3><%= u.getName() %></h3>
        <p><%= u.getEmail() %></p>

        <button id="editProfileBtn">Edit Profile</button>


        <!-- Edit Form -->
        <form id="editProfileForm"
      action="<%= request.getContextPath() %>/updateProfile"
      method="post"
      enctype="multipart/form-data"
      style="display:none; max-width:400px; margin:auto; background:#fff; padding:30px; border-radius:25px; box-shadow:0 15px 40px rgba(0,0,0,0.2); text-align:center;">


    <!-- Profile Image -->
    <div style="position: relative; width: 150px; height: 150px; margin: 0 auto 20px;">
        <img id="profilePreview" 
             src="<%= request.getContextPath() %>/uploads/<%= u.getProfileImage() != null ? u.getProfileImage() : "uploads/default.jpg" %>" 
             class="profile-img-large" 
             style="width:150px; height:150px; border-radius:50%; object-fit:cover; border:4px solid #5f2c82; transition:0.3s;">
        
        <!-- Camera Icon Overlay -->
        <label for="image" style="position:absolute; bottom:0; right:0; background:#5f2c82; color:#fff; border-radius:50%; padding:10px; cursor:pointer; border:2px solid white;">
            <i class="fa fa-camera"></i>
        </label>
        <input type="file" id="image" name="image" accept="image/*" style="display:none;" onchange="previewImage(event)">
    </div>

    <!-- Name Input -->
    <input type="text" name="name" value="<%= u.getName() %>" placeholder="Full Name" required
           style="width:100%; padding:12px; border-radius:20px; border:1px solid #ccc; margin-bottom:15px; font-size:15px; text-align:center;">

    <!-- Email Input -->
    <input type="email" name="email" value="<%= u.getEmail() %>" placeholder="Email" required
           style="width:100%; padding:12px; border-radius:20px; border:1px solid #ccc; margin-bottom:15px; font-size:15px; text-align:center;">

    <!-- Submit Button -->
    <button type="submit" 
            style="width:100%; padding:12px; border-radius:30px; border:none; background: linear-gradient(135deg, #5f2c82, #49a09d); color:white; font-weight:600; font-size:16px; cursor:pointer; transition:0.3s;">
        Save Changes
    </button>

</form>

      </div>
    </div>

    <!-- Quick Stats -->
    <div id="quickstats">
      <div class="card"><h3>Total Skills</h3><p>${totalSkills}</p></div>
      <div class="card"><h3>Completed Skills</h3><p>${completedSkills}</p></div>
      <div class="card"><h3>In Progress Skills</h3><p>${inProgressSkills}</p></div>
      <div class="card"><h3>Average Progress %</h3><p>${avgProgress}</p></div>
    </div>

    <!-- Add Skill Form -->
    <div id="addSkill">
      <h2>➕ Add New Skill</h2>
      <form action="addSkill" method="post">
      
        <label for="skillName">Skill Name</label>
        <input type="text" id="skillName" name="skillName" placeholder="e.g. Java, React, SQL" required>
        <label>Category</label>
		<select name="category" required>
		  <option value="">-- Select Category --</option>
		  <option>Frontend</option>
		  <option>Backend</option>
		  <option>Database</option>
		  <option>DevOps</option>
		  <option>Soft Skills</option>
		</select>
        
        <label for="level">Level</label>
        <select id="level" name="level" required>
          <option value="">-- Select Level --</option>
          <option value="Beginner">Beginner</option>
          <option value="Intermediate">Intermediate</option>
          <option value="Advanced">Advanced</option>
        </select>
        <label>Target Date</label>
<input type="date" name="targetDate" required>
        
        <label for="progress">Progress (%)</label>
        <input type="number" id="progress" name="progress" min="0" max="100" placeholder="0–100" required>
        <button type="submit">Add Skill</button>
      </form>
    </div>

	<div style="width:92%; margin:20px auto; text-align:right;">
  <a href="exportPdf" target="_blank">
    <button class="action-btn edit-btn">⬇ Export PDF</button>
  </a>
  <a href="exportExcel">
    <button class="action-btn delete-btn">⬇ Export Excel</button>
  </a>
</div>
	
<form action="dashboard" method="get" class="filter-bar">

    <!-- 🔍 Search -->
    <input type="text" name="search"
           placeholder="Search skill..."
           value="<%= request.getParameter("search") != null ? request.getParameter("search") : "" %>">

    <!-- 🎯 Filter -->
    <select name="status">
        <option value="">All</option>
        <option value="completed">Completed</option>
        <option value="pending">Pending</option>
    </select>

    <!-- 🔃 Sort -->
    <select name="sort">
        <option value="">Sort By</option>
        <option value="name">Skill Name</option>
        <option value="progress">Progress</option>
        <option value="deadline">Deadline</option>
    </select>

    <button type="submit">
	  <i class="fa fa-filter"></i> Apply
	</button>

</form>

    <!-- Skill Table -->
    <table id="skillTable">
      <thead>
        <tr>
          <th>Skill Name</th>
          <th>Category</th>
          <th>Level</th>
          <th>Progress</th>
          <th>Status</th>
          <th>Action</th>
          <th>Target Date</th>
		<th>Days Left</th>
          
          
        </tr>
      </thead>
 <tbody>
<%
List<Skill> skills = (List<Skill>) request.getAttribute("skillList");

if (skills != null && !skills.isEmpty()) {
    for (Skill s : skills) {

        String daysLeftText = "Not Set";

        if (s.getTargetDate() != null) {
            long diff = s.getTargetDate().getTime() - System.currentTimeMillis();
            long daysLeft = diff / (1000 * 60 * 60 * 24);
            daysLeftText = daysLeft >= 0 ? daysLeft + " days" : "Overdue";
        }
%>

<tr>
    <td><%= s.getSkillName() %></td>
    <td><%= s.getCategory() %></td>
    <td><%= s.getLevel() %></td>
    <td><%= s.getProgress() %>%</td>

    <td><%= daysLeftText.equals("Overdue") ? "Overdue" : "Active" %></td>

    <td>
        <a href="editSkill?id=<%= s.getId() %>">
            <button class="action-btn edit-btn">
			  <i class="fa fa-pen"></i> Edit
			</button>
        </a>
        <a href="deleteSkill?id=<%= s.getId() %>"
           onclick="return confirm('Are you sure?');">
            <button class="action-btn delete-btn">
			  <i class="fa fa-trash"></i> Delete
			</button>
        </a>
    </td>

    <!-- ✅ TARGET DATE -->
    <td>
        <%= s.getTargetDate() != null ? s.getTargetDate() : "Not Set" %>
    </td>

    <!-- ✅ DAYS LEFT -->
    <td><%= daysLeftText %></td>
</tr>

<%
    }
} else {
%>
<tr>
    <td colspan="6" style="text-align:center;">No skills found</td>
</tr>
<%
}
%>
</tbody>

    </table>


    <!-- Progress Section -->
    <div id="progressSection">
      <h2>📊 Progress Visualization</h2>
<%
List<Skill> skil = (List<Skill>) request.getAttribute("skillList");
if (skil != null) {
    for (Skill s : skil) {
%>
<div class="progress-container">
    <div class="progress-label"><%= s.getSkillName() %></div>
    <div class="progress-bar">
        <div class="progress-fill" style="width:<%= s.getProgress() %>%">
            <%= s.getProgress() %>%
        </div>
    </div>
</div>
<%
    }
}
%>
     <div class="chart-container">
          <canvas id="pieChart"></canvas>
          <canvas id="barChart"></canvas>
      </div>
    </div>
    <div id="toast" style="
  position:fixed;
  bottom:30px;
  right:30px;
  background:#333;
  color:white;
  padding:15px 25px;
  border-radius:25px;
  font-weight:600;
  display:none;
  z-index:9999;">
</div>
    

  </div>

  <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
  <script>
    // Charts
    const skillLabels = <%= request.getAttribute("chartLabels") %>;
    const skillData = <%= request.getAttribute("chartData") %>;
    const totalSkills = <%= request.getAttribute("totalSkills") %>;
    const completedSkills = <%= request.getAttribute("completedSkills") %>;
    const pendingSkills = totalSkills - completedSkills;

    new Chart(document.getElementById('pieChart'), {
      type: 'pie',
      data: { labels: ['Completed', 'Pending'], datasets: [{ data: [completedSkills, pendingSkills], backgroundColor: ['#28a745', '#dc3545'] }] }
    });

    new Chart(document.getElementById('barChart'), {
      type: 'bar',
      data: { labels: skillLabels, datasets: [{ label: 'Progress %', data: skillData }] },
      options: { scales: { y: { beginAtZero: true, max: 100 } } }
    });

    // Profile Panel JS
    const openProfileBtn = document.getElementById('openProfileBtn');
    const profilePanel = document.getElementById('profilePanel');
    const closeProfile = document.getElementById('closeProfile');
    const editProfileBtn = document.getElementById('editProfileBtn');
    const editProfileForm = document.getElementById('editProfileForm');

    openProfileBtn.addEventListener('click', e => { e.preventDefault(); profilePanel.classList.add('active'); });
    closeProfile.addEventListener('click', () => {
        profilePanel.classList.remove('active');
        editProfileForm.style.display = 'none';
    });
    editProfileBtn.addEventListener('click', () => {
        editProfileForm.style.display = 'block';
    });

    
    document.getElementById("editProfileForm").addEventListener("submit", function(e){
        e.preventDefault(); // prevent page reload

        let form = e.target;
        let data = new FormData(form);

        fetch("<%= request.getContextPath() %>/updateProfile", {
            method: "POST",
            body: data
        })

        .then(res => res.text())
        .then(res => {
            alert("Profile updated!");
            location.reload(); // reload to show new image
        })
        .catch(err => console.error(err));
    });

    <!-- Preview Script -->
    
    function previewImage(event) {
        const output = document.getElementById('profilePreview');
        output.src = URL.createObjectURL(event.target.files[0]);
    }
    
    

    function showToast(msg, success = true) {
      const toast = document.getElementById("toast");
      toast.innerText = msg;
      toast.style.background = success ? "#28a745" : "#dc3545";
      toast.style.display = "block";

      setTimeout(() => {
        toast.style.display = "none";
      }, 3000);
    }

   
  </script>
  
  <%@ include file="footer.jsp"%>
</body>
</html>
