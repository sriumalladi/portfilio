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
			@font-face{
			font-family:MyriadPro-Regular;
			src: url("../fonts/MYRIADPROREGULAR.eot");
        	src: local("MyriadPro-Regular"), 
                url("../fonts/MYRIADPROREGULAR.woff") format("woff"), 
                url("../fonts/MYRIADPROREGULAR.ttf")     format("truetype");    
			}
					
			.wrapper {
			width: 100%;
			padding: 30px 0;
			
			}
			.container {
				float:left;
			width: 30%;
			height: 50%;
			margin: 0 auto;
			margin-top:10%;
			margin-left:10%;
			padding:0px;				
			background-color:rgba(28,0,0,0.7);	
			font-family: MyriadPro-Regular; 
			font-size:16px;
			}
			.title{
				background:#fff;
				width:100%;
				height:100%;
				vertical-align:top;
				color:#000;				
				font-size:28px;
				font-weight:bold;
				padding: 10px;
			}
			.content{
				margin: 20px 20px;
				
			}
			h2{
			
				padding: 20px;
				margin-bottom:-10px;
			}

		</style>
	</head>
	
	<body>	
		<div class="codrops-top clearfix">
			<!--<a class="codrops-icon codrops-icon-prev" href="#" onclick="PageTransitions.nextPage(58)"><span>Previous Demo</span></a>-->
			<span class="right"><a href="#" onclick="PageTransitions.nextPage(58)"><span class="txt">></span></a></span>
		</div>


		<div id="pt-main" class="pt-perspective">
			<div class="pt-page pt-page-1 wPage1">
            	<div class="wrapper">
                	<div class="container">
                    	<div class="title">Welcome & Overview</div>
                        <div class="content">Welcome to the Team Leader Leadership Gateway! The Leadership Gateway is the starting point for the Development process which will get you up to speed with the expectations, policies, procedures and day-to-day responsibilities of a Team Leader. The Development process will help you understand your role and build relationships with key stakeholders. This process is one of engagement – you will find yourself most successful if you fully immerse yourself in learning. <br><br>

You will have multiple opportunities to apply and practice along the way!</div></div>
                </div>
            </div>
			<div class="pt-page pt-page-2 wPage1">
            		<div class="wrapper">
                	<div class="container">
                    	<div class="title"></div>
                        <div class="content">The Team Leader section of the Leadership Gateway was designed especially for you! The portal immerses you in the Convergys culture from day one. You will find an organized, intuitive platform that clearly spells out your onboarding tasks and requirements and provides for reflection and manager input. </div></div>
                </div>
            </div>
			<div class="pt-page pt-page-3 wPage3">
            		<div class="wrapper" style="padding:0px;">
                	<div class="container" style="float:right; margin-top:0px; width:60%; font-size:12px;">
                    	<div class="content" >At Convergys, we believe that development occurs in a cyclical manner, with layers of development building upon prior learning and experience. This can be illustrated in the graphic below, which we refer to as the 4 Es - Equip, Engage, Expand, and Endorse. In turn, each of these phases include focused learning in People, Process, and Program. You will learn more about this approach when you meet with your manager.</div></div>
                </div>
            </div>
		</div>

		<div class="pt-message">
			<p>Your browser does not support CSS animations.</p>
		</div>

		<script src="https://ajax.googleapis.com/ajax/libs/jquery/1.9.1/jquery.min.js"></script>
		<script src="js/pagetransitions.js"></script>
	</body>
</html>
