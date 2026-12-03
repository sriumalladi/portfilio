<!DOCTYPE html>

<html class="fsvs demo" style="overflow:visible" lang="en">

	<head>
		<meta http-equiv="X-UA-Compatible" content="IE=9; IE=8; IE=7; IE=EDGE" />
		<!--<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">-->
		<meta charset="UTF-8">
		<title>Convergys Leadership Development Portal</title>
		<meta name="description" content="on-boarding portal">
		<meta name="viewport" content="width=device-width, user-scalable=no">
		
		<link href="http://netdna.bootstrapcdn.com/font-awesome/4.1.0/css/font-awesome.min.css" rel="stylesheet">
		<link href='http://fonts.googleapis.com/css?family=Oswald:400,300,700' rel='stylesheet' type='text/css'>
		<link rel="shortcut icon" href="pics/favicon.ico" />
        <link rel="shortcut icon" href="pics/favicon_small.ico" />
		
		<!-- Menu Styles -->
		<link rel="stylesheet" href="./css/menuStyle.css">
		
		
		<!-- jQuery -->
       	<script src="./js/_dependent/greensock/TweenMax.min.js"></script>
		<script src="./js/_dependent/jquery.min.js"></script>	
		<script src="./js/jquery.scrollmagic.js"></script>
		<script src="./js/jquery.scrollmagic.debug.js"></script>
		<script src="./js/jquery-1.11.0.min.js"></script>
		<script src="./js/jquery-migrate-1.2.1.min.js"></script>
		<script src="./js/jquery.swipe-events.js"></script>
		
		<!-- jQuery FSVS Plugin & Style-->
		<link rel="stylesheet" href="./css/fsvs.css">
		<script src="./js/fsvs.js"></script>
		
		
		<!-- jQuery Ri Modal Plugin & Style -->
		<link rel="stylesheet" href="./css/jquery.rimodal.css">
		<script src="./js/jquery.rimodal.js"></script>
		
		<!-- jQuery ToolTipster Plugin & Style -->
		<link rel="stylesheet" href="./css/tooltipster.css" />
		<link rel="stylesheet" href="./css/themes/tooltipster-punk.css" />		
		<script type="text/javascript" src="./js/jquery.tooltipster.min.js"></script>
		
		<!-- Init -->
		<script src="./js/main.js"></script>
		
		<style>		
		#ldp div { opacity: 0; }	
		#txt { opacity: 1;
			font-size: 2.5em;			
			font-family: 'Segoe UI', Frutiger, 'Frutiger Linotype', 'Dejavu Sans', 'Helvetica Neue', Arial, sans-serif;
		}

		</style>

	</head>
	
	
	
	<body class="active-slide-1 active-nth-slide-1">
    			<div id="htop"></div>
                <div class="mainheader" id="mainHeader">
                	<div class="omdlogo"></div>
                    <div class="subtitle"></div>
                    <div class="cvglogo"></div>
                </div>  
               
		<div id="fsvs-body" style="transition: all 1s; -webkit-transition: all 1s; -webkit-transform: translate3d(0px, 0%, 0px); transform: translate3d(0px, 0%, 0px);">
				<!-- Home Page -->
				<div class="slide nth-class-1 active-slide" id="slide-1">
                                            	    
					<div id="ldp" class="pageContent">
						<div>
							<!--<picture>
								<source srcset="pics/CVG_logo_white.png" media="(max-width: 768px)">
								<source srcset="pics/CVG_logo_white.png">
								<img src="pics/CVG_logo_white.png" alt="CVG Logo">
							</picture><br/><br/><br/><br/>--><br/><br/>
                            
						</div>

						<div>
						<picture>
							<source srcset="pics/OMD_logo.png" media="(max-width: 768px)">
							<source srcset="pics/OMD_logo.png">
							<img src="pics/OMD_logo.png" alt="OMD Logo">
						</picture>
						</div>
						
						<br/><br/>
						 <div id="target"></div>	 
						<div><p id="txt">Welcome to the Leadership Development Portal</p></div>
						<!--<div style="float: right"><img src="pics/arrow_dwn.png" alt="Down Arrow"></div>-->
                        
                        <div id="mainnav">
                        	<ul>
                            	<li style="background:#fff url(pics/tl_image_icon.png) center top no-repeat" class="pagination-link"><a href="#slide-2">Team Leader</a></li>
                                <li style="background:#fff url(pics/om_image_icon.png) no-repeat" class="pagination-link"><a href="#slide-3">Ops Manager</a></li>
                                <li style="background:#fff url(pics/sm_image_icon.png) no-repeat" class="pagination-link"><a href="#slide-4">Sr. Ops Manager</a></li>
                                <li style="background:#fff url(pics/sd_image_icon.png) no-repeat" class="pagination-link"><a href="#slide-5">Site Director</a></li>
                            </ul>
                        </div>
                      
					</div>
				</div>
						
				<!-- Team Leader -->
				<div class="slide nth-class-2" id="slide-2" style="position:relative">
                <br/><br/>
					<h4 id="txt" style="color:#2987a0;">Team Leader</h4>
					<div style="float: left">
						<picture style="position:relative; left:-50px">
							<source srcset="pics/tl_image_s.png" media="(max-width: 768px)">
							<source srcset="pics/tl_image.png">
							<img src="pics/tl_image.png">
						</picture>
					</div>
					
					<div class='selector'>
					  <ul>
						<li>
						  <input id='c1' type='checkbox'
							data-modal-width="990"
							data-modal-height="560"
							data-modal-iframe="./Resources/TL_welcome.html"
							data-modal-title="Welcome">
						  <label for='c1' class="tooltip" title="Learn about your development path and <br/>discover what it takes to become a Team Leader.">Overview</label>
						</li>
						<li>
						  <input id='c2' type='checkbox' 
							data-modal-width="980" 
							data-modal-height="680" 
							data-modal-iframe="./Journals/TL/index.html"
							data-modal-title="Journal">
						  <label for='c2' class="tooltip" title="Explore and expand your learning in depth while following &lt;br /&gt;your personal path to become a Team Leader.">Journal</label>
						</li>
						<li>
						  <input id='c3' type='checkbox'
                          data-modal-width="990"
							data-modal-height="560"
							data-modal-iframe="./Resources/TL_activities_launch.html"
							data-modal-title="Resources">
						  <label for='c3' class="tooltip" title="Get started on your rewarding journey of becoming<br/>a Team Leader by taking part in engaging learning<br/>events designed to meet your needs.">Activities</label>
						</li>
						<li>
						  <input id='c4' type='checkbox'
                           data-modal-width="990"
							data-modal-height="560"
							data-modal-iframe="./Resources/TL_sop.html"
							data-modal-title="SOP">
						  <label for='c4' class="tooltip" title="Standard Procedures &lt;br /&gt; Discover the Hows and Whys of what we do!">SOP</label>
						</li>
						<li>
						  <input id='c5' type='checkbox'
							data-modal-width="990"
							data-modal-height="560"
							data-modal-iframe="./Resources/TL_resources.html"
							data-modal-title="Resources">
						  <label for='c5' class="tooltip" title="Expand your knowledge even more by taking part<br/>in additional learning resources related to<br/>your new role as a Team Leader">Resources</label>
						</li>
					  </ul>
					  <button>Click here</button>
					</div>
					
				</div>
				
				<!-- Ops Manager -->
				<div class="slide nth-class-3" id="slide-3" style="position:relative">
                <br/><br/>
					<h4 id="txt" style="color:#f6ec48">Ops Manager</h4>
					<div style="float: left">
						<picture>
							<source srcset="pics/om_image_s.png" media="(max-width: 768px)">
							<source srcset="pics/om_image.png">
							<img src="pics/om_image.png" alt="CVG Logo">
						</picture>
					</div>
					
					<div class='selector'>
					  <ul>
						<li>
						  <input id='OM1' type='checkbox'
							data-modal-width="990"
							data-modal-height="560"
							data-modal-iframe="./Resources/TL_welcome.html"
							data-modal-title="Welcome">
						  <label for='OM1' class="tooltip" title="Learn about your development path and discover<br/>what it takes to become an Operations Manager.">Overview</label>
						</li>
						<li>
						  <input id='OM2' type='checkbox' 
							data-modal-width="980" 
							data-modal-height="680" 
							data-modal-iframe="./Journals/OM/index.html"
							data-modal-title="Journal">
						  <label for='OM2' class="tooltip" title="Explore and expand your learning in depth while<br/>following your personal path to become an OM.">Journal</label>
						</li>
						
						<li>
						  <input id='OM6' type='checkbox' 
							data-modal-width="980" 
							data-modal-height="680" 
							data-modal-iframe="./Journals/TL/index.html"
							data-modal-title="TLJournal">
						  <label for='OM6' class="tooltip" title="Team Leader Onboarding Journal – Manager's Edition">TL Journal</label>
						</li>
						
						
						<li>
						  <input id='OM3' type='checkbox'
                          data-modal-width="990"
							data-modal-height="560"
							data-modal-iframe="./Resources/TL_activities_launch.html"
							data-modal-title="Resources">
						  <label for='OM3' class="tooltip" title="Get started on your rewarding journey of becoming<br/>a Team Leader by taking part in engaging learning<br/>events designed to meet your needs.">Activities</label>
						</li>
						<li>
						  <input id='OM4' type='checkbox'
                           data-modal-width="990"
							data-modal-height="560"
							data-modal-iframe="./Resources/TL_sop.html"
							data-modal-title="SOP">
						  <label for='OM4' class="tooltip" title="Standard Procedures &lt;br /&gt; Discover the Hows and Whys of what we do!">SOP</label>
						</li>
						<li>
						  <input id='OM5' type='checkbox'
							data-modal-width="990"
							data-modal-height="560"
							data-modal-iframe="./Resources/TL_resources.html"
							data-modal-title="Resources">
						  <label for='OM5' class="tooltip" title="Expand your knowledge even more by taking part additional learning resources related to your new role as a Team Leader">Resources</label>
						</li>
					  </ul>
					  <button>Click here</button>
					</div>
					
				</div>
				
				<!-- Sr. Ops Manager -->
				<div class="slide nth-class-4" id="slide-4" style="position:relative">
                <br/><br/>
					<h4 id="txt" style="color:#fbb421">Sr. Ops Manager</h4>
					<div style="float: left">
						<picture>
							<source srcset="pics/sm_image_s.png" media="(max-width: 768px)">
							<source srcset="pics/sm_image.png">
							<img src="pics/sm_image.png">
						</picture>
					</div>
					
					<div class='selector'>
					  <ul>
						<li>
						  <input id='SOM1' type='checkbox'
							data-modal-width="990"
							data-modal-height="560"
							data-modal-iframe="./Resources/TL_welcome.html"
							data-modal-title="Welcome">
						  <label for='SOM1' class="tooltip" title="Learn about your development path and discover what<br/>it takes to become a Senior Operations Manager.">Overview</label>
						</li>
						<li>
						  <input id='SOM2' type='checkbox' 
							data-modal-width="980" 
							data-modal-height="680" 
							data-modal-iframe="./Journals/SM/index.html"
							data-modal-title="Journal">
						  <label for='SOM2' class="tooltip" title="Explore and expand your learning in depth while following<br/>your personal path to become an Senior Operations Manager.">Journal</label>
						</li>
						
						<li>
						  <input id='SOM6' type='checkbox' 
							data-modal-width="980" 
							data-modal-height="680" 
							data-modal-iframe="./Journals/OM/index.html"
							data-modal-title="OMJournal">
						  <label for='SOM6' class="tooltip" title="Ops Manager Onboarding Journal – Senior Operations Manager Edition">OM Journal</label>
						</li>
						
						
						<li>
						  <input id='SOM3' type='checkbox'
                          data-modal-width="990"
							data-modal-height="560"
							data-modal-iframe="./Resources/TL_activities_launch.html"
							data-modal-title="Resources">
						  <label for='SOM3' class="tooltip" title="Get started on your rewarding journey of becoming<br/>a Team Leader by taking part in engaging learning<br/> events designed to meet your needs.">Activities</label>
						</li>
						<li>
						  <input id='SOM4' type='checkbox'
                           data-modal-width="990"
							data-modal-height="560"
							data-modal-iframe="./Resources/TL_sop.html"
							data-modal-title="SOP">
						  <label for='SOM4' class="tooltip" title="Standard Procedures &lt;br /&gt; Discover the Hows and Whys of what we do!">SOP</label>
						</li>
						<li>
						  <input id='SOM5' type='checkbox'
							data-modal-width="990"
							data-modal-height="560"
							data-modal-iframe="./Resources/TL_resources.html"
							data-modal-title="Resources">
						  <label for='SOM5' class="tooltip" title="Expand your knowledge even more by taking part<br/>in additional learning resources related to <br/>our new role as a Team Leader">Resources</label>
						</li>
					  </ul>
					  <button>Click here</button>
					</div>					
				</div>
				
				<!-- Site Director -->				
				<div class="slide nth-class-5" id="slide-5" style="position:relative">
                <br/><br/>
					<h4 id="txt" style="color:#409faa">Site Director</h4>
					<div style="float: left">
						<picture style="position:relative; left:-50px">
							<source srcset="pics/sd_image_s.png" media="(max-width: 768px)">
							<source srcset="pics/sd_image.png">
							<img src="pics/sd_image.png">
						</picture>
					</div>
					<div style="float:left; margin:25% 10%; font-size:30px; color:#fff; font-family:arial">Coming Soon...</div>
				</div>
		</div>
			
			
			
		<ul id="fsvs-pagination" style="margin-top: -53px; right: 25px;">
			<li class="pagination-link active"><span style="transition: all 1s; -webkit-transition: all 1s;"><span style="transition: all 1s; -webkit-transition: all 1s;"></span></span></li>
			<li class="pagination-link"><span style="transition: all 1s; -webkit-transition: all 1s;"><span style="transition: all 1s; -webkit-transition: all 1s;"></span></span></li>
			<li class="pagination-link"><span style="transition: all 1s; -webkit-transition: all 1s;"><span style="transition: all 1s; -webkit-transition: all 1s;"></span></span></li>
			<li class="pagination-link"><span style="transition: all 1s; -webkit-transition: all 1s;"><span style="transition: all 1s; -webkit-transition: all 1s;"></span></span></li>
			<li class="pagination-link"><span style="transition: all 1s; -webkit-transition: all 1s;"><span style="transition: all 1s; -webkit-transition: all 1s;"></span></span></li>
		</ul>
        
        			
	
		<script src="./js/menuAnim.js"></script>
        
		<script>
		
		
		$('#c1').riModal();
		$('#c2').riModal();
		$('#c3').riModal();
		$('#c4').riModal();
		$('#c5').riModal();
		
		$('#OM1').riModal();
		$('#OM2').riModal();
		$('#OM3').riModal();
		$('#OM4').riModal();
		$('#OM5').riModal();
		$('#OM6').riModal();
		
		$('#SOM1').riModal();
		$('#SOM2').riModal();
		$('#SOM3').riModal();
		$('#SOM4').riModal();
		$('#SOM5').riModal();
		$('#SOM6').riModal();


		
		</script>
	</body>
</html>