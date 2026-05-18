<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Carreble</title>
<style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
	font-family: Arial, sans-serif;
}

body {
	background: url("Images/body.jpg") no-repeat center center/cover;
	min-height: 100vh;
	display: flex;
	flex-direction: column;
}

.navbar {
	display: flex;
	justify-content: center;
	align-items: center;
	background: #092967;
	margin: 20px auto;
	border-radius: 40px;
	padding: 10px 40px;
	box-shadow: 0px 4px 12px rgba(0, 0, 0, 0.15);
	gap: 80px;
}

.nav-left, .nav-right {
	display: flex;
	gap: 25px;
}

.navbar h1 {
	font-size: 28px;
	font-weight: bold;
	color: #00BFFF;
}

.main-heading {
	text-align: center;
	margin: 20px 0;
	font-size: 42px;
	font-weight: bold;
	color: #092967;
}

.hero {
	flex: 1;
	display: flex;
	align-items: center;
	justify-content: space-between;
	padding: 0 60px;
	gap: 40px;
	margin-top: -50px; 
}

.hero-left-text {
	flex: 1;
	font-size: 16px;
	color: #092967;
	font-weight: 400;
	max-width: 300px;
	text-align: left;
	line-height: 1.5;
	background-color: transparent;
}

.hero-right {
	flex: 0.8;
	background: linear-gradient(135deg, #00BFFF, #092967);
	padding: 15px 18px; /* Reduced padding to decrease height and width */
	border-radius: 18px;
	box-shadow: 0px 6px 20px rgba(0, 0, 0, 0.3);
	color: white;
	display: flex;
	flex-direction: column;
	align-items: center;
	text-align: center;
	max-width: 270px; /* Reduced max-width to decrease the overall width */
	animation: fadeIn 1s ease-in-out;
	position: relative;
	overflow: hidden;
}

.hero-right::before {
	content: "";
	position: absolute;
	top: -2px;
	left: -2px;
	right: -2px;
	bottom: -2px;
	background: linear-gradient(45deg, #00BFFF, #fff, #00BFFF);
	z-index: -1;
	border-radius: 20px;
	background-size: 400%;
	animation: borderGlow 6s linear infinite;
}

@keyframes borderGlow {
	0% { background-position: 0% 50%; }
	50% { background-position: 100% 50%; }
	100% { background-position: 0% 50%; }
}

.hero-right h3 {
	font-size: 20px;
	font-weight: bold;
	margin-bottom: 5px;
}

/* Subtext */
.hero-right p {
	font-size: 13px;
	margin-bottom: 15px;
	line-height: 1.3;
	color: #f5faff;
}

/* Stats Section */
.stats {
	display: flex;
	flex-direction: column;
	gap: 12px;
	width: 100%;
}

/* Individual Stat Box */
.stat-box {
	display: flex;
	align-items: center;
	justify-content: flex-start;
	gap: 10px;
	background: white;
	color: #092967;
	padding: 10px 15px;
	border-radius: 12px;
	box-shadow: 0px 4px 10px rgba(0, 0, 0, 0.25);
	font-size: 14px;
	font-weight: bold;
	cursor: pointer;
	transition: transform 0.3s ease, background 0.3s ease, color 0.3s ease;
}

/* Icons in Stats */
.stat-box i {
	font-size: 18px;
	color: #00BFFF;
	transition: color 0.3s ease;
}

/* Hover Effects */
.stat-box:hover {
	transform: scale(1.05);
	background: #00BFFF;
	color: white;
}

.stat-box:hover i {
	color: white;
}

/* Fade-in Animation */
@keyframes fadeIn {
	from { opacity: 0; transform: translateY(30px); }
	to { opacity: 1; transform: translateY(0); }
}

/* Bottom Buttons */
.bottom-buttons {
	display: flex;
	justify-content: center;
	margin-bottom: 25px;
}

.button-box {
	background: #00BFFF;
	padding: 12px 30px;
	border-radius: 40px;
	box-shadow: 0px 6px 15px rgba(0, 123, 255, 0.4);
	display: flex;
	gap: 20px;
}

.button-box a {
	text-decoration: none;
	color: white;
	font-weight: bold;
	background: #092967;
	padding: 8px 18px;
	border-radius: 25px;
	transition: 0.3s;
}

.button-box a:hover {
	background: #00BFFF;
}
</style>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>

	<div class="navbar">
		<div class="nav-left"></div>
			<h1>Carreble</h1>
		<div class="nav-right"></div>
	</div>

	<h2 class="main-heading">Find Your Dream Career with Carreble</h2>

	<div class="hero">
		<div class="hero-left-text">
			<h3>WELCOME TO CARREBLE!</h3>
			Unlock opportunities, connect with top employers.<br>
			From web development to branding. We deliver innovative strategies that elevate
			your brand and drive growth. Let's create something exceptional together.
		</div>

		<div class="hero-right">
			<h3>Why Choose Carreble?</h3>
			<p>Helping students & professionals land their dream careers with ease.</p>
			<div class="stats">
				<div class="stat-box"><i class="fas fa-briefcase"></i> 500+ Jobs</div>
				<div class="stat-box"><i class="fas fa-building"></i> 300+ Companies</div>
				<div class="stat-box"><i class="fas fa-shield-alt"></i> 100% Trusted</div>
			</div>
		</div>
	</div>

	<div class="bottom-buttons">
		<div class="button-box">
			<a href="LOGIN.jsp">Login</a>
			<a href="JOBSEEKER.jsp">Register</a>
		</div>
	</div>

</body>
</html>