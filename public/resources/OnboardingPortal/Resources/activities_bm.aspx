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
		var btnNames = ["btn1", "btn2", "btn3", "btn4", "btn5", "btn6", "btn7", "btn8", "btn9", "btn10", "btn11", "btn12", "btn13", "btn14", "btn15", "btn16", "btn17", "btn18", "btn19", "btn20", "btn21", "btn22", "btn23", "btn24", "btn25", "btn26", "btn27", "btn28", "btn29", "btn30", "btn31", "btn32", "btn33", "btn34", "btn35", "btn36", "btn37", "btn38", "btn39", "btn40", "btn41", "btn42", "btn43", "btn44", "btn45", "btn46", "btn47", "btn48", "btn49", "btn50", "btn51", "btn52", "btn53", "btn54", "btn55", "btn56", "btn57", "btn58", "btn59", "btn60", "btn61", "btn62", "btn63", "btn64", "btn65", "btn66", "btn67", "btn68", "btn69", "btn70", "btn71", "btn72", "btn73", "btn74", "btn75", "btn76", "btn77", "btn78", "btn79", "btn80", "btn81", "btn82", "btn83", "btn84", "btn85", "btn86", "btn87", "btn88", "btn89", "btn90", "btn91", "btn92", "btn93", "btn94", "btn95", "btn96", "btn97", "btn98", "btn99", "btn100", "btn101", "btn102"];				
		var divNames = ["#pop1", "#pop2", "#pop3", "#pop4", "#pop5", "#pop6", "#pop7", "#pop8", "#pop9", "#pop10", "#pop11", "#pop12", "#pop13", "#pop14", "#pop15", "#pop16", "#pop17", "#pop18", "#pop19", "#pop20", "#pop21", "#pop22", "#pop23", "#pop24", "#pop25", "#pop26", "#pop27", "#pop28", "#pop29", "#pop30", "#pop31", "#pop32", "#pop33", "#pop34", "#pop35", "#pop36", "#pop37", "#pop38", "#pop39", "#pop40", "#pop41", "#pop42", "#pop43", "#pop44", "#pop45", "#pop46", "#pop47", "#pop48", "#pop49", "#pop50", "#pop51", "#pop52", "#pop53", "#pop54", "#pop55", "#pop56", "#pop57", "#pop58", "#pop59", "#pop60", "#pop61", "#pop62", "#pop63", "#pop64", "#pop65", "#pop66", "#pop67", "#pop68", "#pop69", "#pop70", "#pop71", "#pop72", "#pop73", "#pop74", "#pop75", "#pop76", "#pop77", "#pop78", "#pop79", "#pop80", "#pop81", "#pop82", "#pop83", "#pop84", "#pop85", "#pop86", "#pop87", "#pop88", "#pop89", "#pop90", "#pop91", "#pop92", "#pop93", "#pop94", "#pop95", "#pop96", "#pop97", "#pop98", "#pop99", "#pop100", "#pop101", "#pop102"];
		
		(function($) {
         // DOM Ready
        $(function() {
			// From jQuery v.1.7.0 use .on() instead of .bind()
			//$( ".wPage7" ).remove();
			$.each( btnNames, function(i, val){
            $('#'+ val).on('click', function(e) {	            
            e.preventDefault();           
            // alert("hi i = "+i);
				$(divNames[i]).bPopup({
					modalClose: false,
					speed: 650,
					opacity: 0.6,
					transition: 'slideIn',
					transitionClose: 'slideBack',
					zIndex: 1
				});
            });
		});
        });

    })(jQuery);
	
	</script>
		<style>
			.wPage1, .wPage2, .wPage3, .wPage4, .wPage5, .wPage6, .wPage7 {
			 background: url(pics/bg.jpg);
			  min-height: 100%;				 		 
			  display: block;	
			   height: 600px;	
			}
		
		
		</style>
	</head>
	
	<body>	
		<div class="codrops-top clearfix">
			<!--<a class="codrops-icon codrops-icon-prev" href="#" onclick="PageTransitions.nextPage(58)"><span>Previous Demo</span></a>-->
			<span class="right"><a href="#" onclick="PageTransitions.nextPage(58)"><span class="txt">></span></a></span>
		</div>		
		<div id="pt-main" class="pt-perspective">
  <!--Page 1 STARTS-->
			<div class="pt-page pt-page-1 wPage1">            
            <div class="wrapper"><div class="subTitle"><span style="float:right; font-size:12px;margin-top:5px;">Page 1</span></div>
			<div class="container">
			<ul class="rig columns-4">
			<li id="btn97" class="tooltip" title="Workday – Getting Started"><img src="pics/activity_132.png" /><div class="certification"></div><p>Lorem ipsum dolor sit amet</p></li>
			
			 <li id="btn1" class="tooltip" title="TLD - Convergys Global Operations - How Do I Fit in?"><img src="pics/activity_001.png" /><div class="certification"></div><p>Lorem ipsum dolor sit amet</p></li>
             <li id="btn2" class="tooltip" title="Onboarding to Convergys and TL Role"><img src="pics/activity_002.png" /><div class="certification"></div><p>Lorem ipsum dolor sit amet</p></li>
             <li id="btn3" class="tooltip" title="Global Process Solutions"><img src="pics/activity_003.png" /><div class="certification"></div><p>Lorem ipsum dolor sit amet</p></li>
            
             
             </ul>
			 
			<div id="pop97" class="content-style"><h2 style="">Lorem ipsum dolor sit amet</h2><img src="pics/activity_132.png"/><div class="certification2"></div><div class="pop-content" >Sed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium, totam rem aperiam, eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo.<br><br><button>Launch</button></div></p><span class="button b-close"><span>X</span></span></div> 
			
			<div id="pop1" class="content-style"><h2 style="">Lorem ipsum dolor sit amet</h2><img src="pics/activity_132.png"/><div class="certification2"></div><div class="pop-content" >Sed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium, totam rem aperiam, eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo.<br><br><button>Launch</button></div></p><span class="button b-close"><span>X</span></span></div> 
			
			
			<div id="pop2" class="content-style"><h2 style="">Lorem ipsum dolor sit amet</h2><img src="pics/activity_132.png"/><div class="certification2"></div><div class="pop-content" >Sed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium, totam rem aperiam, eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo.<br><br><button>Launch</button></div></p><span class="button b-close"><span>X</span></span></div> 
			
			<div id="pop3" class="content-style"><h2 style="">Lorem ipsum dolor sit amet</h2><img src="pics/activity_132.png"/><div class="certification2"></div><div class="pop-content" >Sed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium, totam rem aperiam, eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo.<br><br><button>Launch</button></div></p><span class="button b-close"><span>X</span></span></div> 
			
            
    </div>
    </div>
			</div>
            
     <!--Page 1 ENDS-->
     
     <!--Page 2 STARTS-->       
		  <div class="pt-page pt-page-2 wPage2">
            
            
             <div class="wrapper"><div class="subTitle"><span style="float:right; font-size:12px;margin-top:5px;">Page 2</span></div>
					<div class="container">
			<ul class="rig columns-4">
			<li id="btn4" class="tooltip" title="Workday – Getting Started"><img src="pics/activity_132.png" /><div class="certification"></div><p>Lorem ipsum dolor sit amet</p></li>
			
			 <li id="btn5" class="tooltip" title="TLD - Convergys Global Operations - How Do I Fit in?"><img src="pics/activity_001.png" /><div class="certification"></div><p>Lorem ipsum dolor sit amet</p></li>
             <li id="btn6" class="tooltip" title="Onboarding to Convergys and TL Role"><img src="pics/activity_002.png" /><div class="certification"></div><p>Lorem ipsum dolor sit amet</p></li>
             <li id="btn7" class="tooltip" title="Global Process Solutions"><img src="pics/activity_003.png" /><div class="certification"></div><p>Lorem ipsum dolor sit amet</p></li>
            
             
             </ul>
			 
			<div id="pop4" class="content-style"><h2 style="">Lorem ipsum dolor sit amet</h2><img src="pics/activity_132.png"/><div class="certification2"></div><div class="pop-content" >Sed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium, totam rem aperiam, eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo.<br><br><button>Launch</button></div></p><span class="button b-close"><span>X</span></span></div> 
			
			<div id="pop5" class="content-style"><h2 style="">Lorem ipsum dolor sit amet</h2><img src="pics/activity_132.png"/><div class="certification2"></div><div class="pop-content" >Sed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium, totam rem aperiam, eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo.<br><br><button>Launch</button></div></p><span class="button b-close"><span>X</span></span></div> 
			
			
			<div id="pop6" class="content-style"><h2 style="">Lorem ipsum dolor sit amet</h2><img src="pics/activity_132.png"/><div class="certification2"></div><div class="pop-content" >Sed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium, totam rem aperiam, eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo.<br><br><button>Launch</button></div></p><span class="button b-close"><span>X</span></span></div> 
			
			<div id="pop7" class="content-style"><h2 style="">Lorem ipsum dolor sit amet</h2><img src="pics/activity_132.png"/><div class="certification2"></div><div class="pop-content" >Sed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium, totam rem aperiam, eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo.<br><br><button>Launch</button></div></p><span class="button b-close"><span>X</span></span></div> 
			
            
    </div>
    </div>
    
            
     </div>
     <!--Page 2 ENDS-->  
          
          
     <!--Page 3 STARTS-->  
			<div class="pt-page pt-page-3 wPage3">
                <div class="wrapper"><div class="subTitle"><span style="float:right; font-size:12px;margin-top:5px;">Page 3</span></div>
					<div class="container">
			<ul class="rig columns-4">
			<li id="btn8" class="tooltip" title="Workday – Getting Started"><img src="pics/activity_132.png" /><div class="certification"></div><p>Lorem ipsum dolor sit amet</p></li>
			
			 <li id="btn9" class="tooltip" title="TLD - Convergys Global Operations - How Do I Fit in?"><img src="pics/activity_001.png" /><div class="certification"></div><p>Lorem ipsum dolor sit amet</p></li>
             <li id="btn10" class="tooltip" title="Onboarding to Convergys and TL Role"><img src="pics/activity_002.png" /><div class="certification"></div><p>Lorem ipsum dolor sit amet</p></li>
             <li id="btn11" class="tooltip" title="Global Process Solutions"><img src="pics/activity_003.png" /><div class="certification"></div><p>Lorem ipsum dolor sit amet</p></li>
                          
             </ul>
			 
			<div id="pop8" class="content-style"><h2 style="">Lorem ipsum dolor sit amet</h2><img src="pics/activity_132.png"/><div class="certification2"></div><div class="pop-content" >Sed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium, totam rem aperiam, eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo.<br><br><button>Launch</button></div></p><span class="button b-close"><span>X</span></span></div> 
			
			<div id="pop9" class="content-style"><h2 style="">Lorem ipsum dolor sit amet</h2><img src="pics/activity_132.png"/><div class="certification2"></div><div class="pop-content" >Sed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium, totam rem aperiam, eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo.<br><br><button>Launch</button></div></p><span class="button b-close"><span>X</span></span></div> 
			
			
			<div id="pop10" class="content-style"><h2 style="">Lorem ipsum dolor sit amet</h2><img src="pics/activity_132.png"/><div class="certification2"></div><div class="pop-content" >Sed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium, totam rem aperiam, eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo.<br><br><button>Launch</button></div></p><span class="button b-close"><span>X</span></span></div> 
			
			<div id="pop11" class="content-style"><h2 style="">Lorem ipsum dolor sit amet</h2><img src="pics/activity_132.png"/><div class="certification2"></div><div class="pop-content" >Sed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium, totam rem aperiam, eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo.<br><br><button>Launch</button></div></p><span class="button b-close"><span>X</span></span></div> 
			
            
    </div>
    </div>
          </div>            
      <!--Page 3 ENDS-->
      
       
      

		</div>

		<div class="pt-message">
			<p>Your browser does not support CSS animations.</p>
		</div>

		<script src="js/pagetransitions.js"></script>
		
</body>
</html>
