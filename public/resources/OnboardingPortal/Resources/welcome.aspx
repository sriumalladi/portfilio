<!DOCTYPE html>
<html lang="en" class="no-js">
	<head>
		<meta charset="UTF-8" />
		<meta http-equiv="X-UA-Compatible" content="IE=edge,chrome=1"> 
		<meta name="viewport" content="width=device-width, initial-scale=1.0"> 
		<title>Welcome and Overview</title>
		<link rel="stylesheet" type="text/css" href="css/default.css" />
		<link rel="stylesheet" type="text/css" href="css/multilevelmenu.css" />
		<link rel="stylesheet" type="text/css" href="css/component.css" /><!---->
		<link rel="stylesheet" type="text/css" href="css/animations.css" />
		<script src="js/modernizr.custom.js"></script>

		<style>
			.wPage1 {
			  background: url('pics/welcome_img.jpg') no-repeat center center;
			  min-height: 100%;
			  background-size: cover;
			  display: block;
			  
			}
			
			.wPage3 {
			  background: url('pics/welcome_img2.jpg') no-repeat center center;
			  min-height: 100%;
			  background-size: cover;
			  display: block;
			  
			}

		</style>
	</head>
	
	<body>	
		<div class="codrops-top clearfix">
			<!--<a class="codrops-icon codrops-icon-prev" href="#" onclick="PageTransitions.nextPage(58)"><span>Previous Demo</span></a>-->
			<span class="right"><a href="#" onclick="PageTransitions.nextPage(58)"><span>Next -> </span></a></span>
		</div>


		<div id="pt-main" class="pt-perspective">
			<div class="pt-page pt-page-1 wPage1"></div>
			<div class="pt-page pt-page-2 wPage1"></div>
			<div class="pt-page pt-page-3 wPage3"></div>
		</div>

		<div class="pt-message">
			<p>Your browser does not support CSS animations.</p>
		</div>

		<script src="https://ajax.googleapis.com/ajax/libs/jquery/1.9.1/jquery.min.js"></script>
		<script src="js/pagetransitions.js"></script>
	</body>
</html>
