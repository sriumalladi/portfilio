<!DOCTYPE html>
<html lang="en" class="no-js">
<head>
		<meta charset="UTF-8" />
		<meta http-equiv="X-UA-Compatible" content="IE=edge,chrome=1"> 
		<meta name="viewport" content="width=device-width, initial-scale=1.0"> 
		<title>Activities</title>
        <script>
		//window.onload = function() {		
	//var element = document.getElementById("HA_courses");
	//alert(element);
			//element.parentNode.removeChild(element);			
	//}
		</script>
		<link rel="stylesheet" type="text/css" href="css/default.css" />
		<link rel="stylesheet" type="text/css" href="css/multilevelmenu.css" />
		<link rel="stylesheet" type="text/css" href="css/component.css" /><!---->
		<link rel="stylesheet" type="text/css" href="css/animations.css" />
		
        <!-- for OMD Activity pages. Added by Prasanth Bhanu-->
        <link rel="stylesheet" type="text/css" href="css/style.min.css" />
        <link rel="stylesheet" type="text/css" href="css/omdActivity.css" />
		<script src="../js/pdc-course-links.js"></script>	
        <script src="../js/jquery-1.11.0.min.js"></script>        
		<script src="js/modernizr.custom.js"></script>
		<script src="js/jquery.bpopup.min.js"></script>
        <!-- jQuery ToolTipster Plugin & Style -->
		<link rel="stylesheet" href="../css/tooltipster.css" />
		<link rel="stylesheet" href="../css/themes/tooltipster-punk.css" />		
		<script type="text/javascript" src="../js/jquery.tooltipster.min.js"></script>
        
		<script>
		function openActivity(num){
			if (num == 1){
				window.location.href="activities_bm.html";
			}
			else{
				window.location.href="activities_bm.html";
			}
		}
		
		(function($) {
         // DOM Ready
        $(function() {
			
	        });

    })(jQuery);
	
	</script>
		<style>
			body {
			 background: url(pics/bg.jpg);
			  min-height: 100%;				 		 
			  display: block;	
			   height: 600px;	
			}
			.wrapper {
			width: 100%;
			padding: 30px 0;
			
			}
			.container {			
				margin: 0 auto;
				margin-top:20%;
				margin-left:30%;
				padding:0px;					
				font-family: MyriadPro-Regular; 
				font-size:16px;
				
				}
			.note {
				 width: 80%;
				 padding: 20px;				
				 font-family: MyriadPro-Regular; 
				 font-size:20px;
				 color: #832d0f;
				 border-radius: 10px;
				 background: #ffffff;
				 margin-top:15%;
				 margin-left:10%;
				 border:1px solid f0dba2;					
			}
			.certificateNote {
				width: 40%;
				 padding: 20px;		
				 font-family: MyriadPro-Regular; 
				 font-size:18px;
				 color: #832d0f;
				  margin-top:22%;
				 margin-left:30%;
				 
			}
			.certificateNote p {
			 margin-left:22%;
			 line-height: 100%;
			}
			
		.btn {
				margin:20px;
			  background: #d98934;
			  background-image: -webkit-linear-gradient(top, #d98934, #bd752d);
			  background-image: -moz-linear-gradient(top, #d98934, #bd752d);
			  background-image: -ms-linear-gradient(top, #d98934, #bd752d);
			  background-image: -o-linear-gradient(top, #d98934, #bd752d);
			  background-image: linear-gradient(to bottom, #d98934, #bd752d);
			  -webkit-border-radius: 17;
			  -moz-border-radius: 17;
			  border-radius: 17px;
			  text-shadow: 1px 1px 3px #d98934;
			  color:#ffffff;
			  font-family:arial;
			  font-size:15px;
			  font-weight:bold;
			  padding: 11px 20px 10px 20px;
			  text-decoration: none;
			  border:1px solid #d98934;
}

.btn:hover {
  background: #e3903d;
  background-image: -webkit-linear-gradient(top, #e3903d, #d17213);
  background-image: -moz-linear-gradient(top, #e3903d, #d17213);
  background-image: -ms-linear-gradient(top, #e3903d, #d17213);
  background-image: -o-linear-gradient(top, #e3903d, #d17213);
  background-image: linear-gradient(to bottom, #e3903d, #d17213);
  text-decoration: none;
}
		
		</style>
	</head>
	
	<body>	
    <div class="wrapper">
   <div class="container">
		<button onClick="openActivity(1)" class="btn">Button 1</button>
       <button onClick="openActivity(2)" class="btn">Button 2</button>
	</div>	<div class="certification2 certificateNote"><p>The courses that are required for certification will be noted with the certification icon.</p></div>
	<div class="note">Note: Lorem ipsum dolor sit amet, consectetur adipiscing elit</div>
</body>
</html>
