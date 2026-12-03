<!DOCTYPE html>

<html lang="en">
	<head>
		<style>
		
		@font-face{
			font-family:MyriadPro-Regular;
			src: url("../fonts/MYRIADPROREGULAR.eot");
        	src: local("MyriadPro-Regular"), 
                url("../fonts/MYRIADPROREGULAR.woff") format("woff"), 
                url("../fonts/MYRIADPROREGULAR.ttf")     format("truetype");    
			}
			html {
			  background: url('pics/resources_img.jpg') no-repeat center center;
			  min-height: 100%;
			  background-size: cover;
			  display: block;			  
			}
			body{
				margin: 0;
				padding: 0;
			}
			
#content{
	clear:left;
	margin:0px auto;
	margin-top:0px;
	width:20%;
	z-index: 50000;
	top: 20 px;	
	float:left;
	background: rgba(0,0,0,0.6);
	height: 150px;
}			
#nav{
	clear:left;
	margin:0px auto;
	margin-top:0px;
	position: fixed;
	width:100%;
	z-index: 50000;
	bottom: 0;	
	background: rgba(0,0,0,0.6);
	height: 150px;
}

#nav ul{
	margin:0px auto;
	padding:0px;
	list-style:none;
	margin-left:2%;
	margin-right:2%;
}
#nav ul li{
	float:left;
	width:95px;
	height:95px;
	border-radius:50px;
	margin:5px;
	
	
}


#nav li a{
	display:block;
	cursor:pointer;
	padding-top:106px;
	color:#FFFFFF;
	font-size:0.8em;
	font-family:Arial, Helvetica, sans-serif;
	text-decoration:none;
	text-align:center;
	
}
#nav li:hover span{
	position:relative;
	top:-42px;	
	opacity:0.7;
	
	-webkit-transition: 0.2s ease-out;
	-moz-transition: 0.2s ease-out;
	-o-transition: 0.2s ease-out;
	transition: 0.2s ease-out;
	-webkit-transition-property:opacity, size, position;
	-moz-transition-property:opacity, size, position;
	-o-transition-property:opacity, size, position;
	transition-property:opacity, size, position;
}
#nav li:hover{
	position:relative;
	top:-3px;
	padding-top:2px;
	-webkit-transition:0.2s ease-out;
	-moz-transition:0.2s ease-out;
	-o-transition:0.2s ease-out;
	transition:0.2s ease-out;
}

#nav li.btn1{
	background:url(./pics/btn01ask.png) center no-repeat;
	background-size:110%;
	
}
#nav li.btn2{
	background:url(./pics/btn02_BL.png) center no-repeat;
	background-size:110%;
}
#nav li.btn3{
	background:url(pics/btn03_gom.png) center no-repeat;
	background-size:110%;
}
#nav li.btn4{
	background:url(./pics/btn04_gps.png) center no-repeat;
	background-size:110%;
	
}
#nav li.btn5{
	background:url(./pics/btn_OpsConnect.png) center no-repeat;
	background-size:110%;
	
}
#nav li.btn6{
	background:url(./pics/btn06_Skill.png) center no-repeat;
	background-size:98%;
	
}
#nav li.btn7{
	background:url(./pics/btn_MiaB.png) center no-repeat;
	background-size:110%;
	
}
#nav li.btn8{
	background:url(./pics/btn_OLE.png) center no-repeat;
	background-size:110%;
	
}
#nav li.btn9{
	background:url(./pics/btn_Skillsoft.png) center no-repeat;
	background-size:110%;	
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
			margin-left:0%;
			padding:0px;				
			background-color:rgba(28,0,0,0.7);	
			font-family: MyriadPro-Regular; 
			font-size:16px;
			color:#fff;	
			}
			.title{
				background:#fff;
				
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
		</style>
	</head>
	
	<body>
	<div class="wrapper">
                	<div class="container">
                    	<div class="title">Lorem ipsum dolor sit</div>
                        <div class="content">Sed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium, totam rem aperi</div></div>
                </div>
	<div id="nav">	
     	<ul>
        	<li class="btn1"><a>Button</a><span></span></li>           
           <li class="btn2"><a>Button</a><span></span></li>
		   <li class="btn3"><a>Button</a><span></span></li>
		   <li class="btn4"><a>Button</a><span></span></li>
		   <li class="btn5"><a>Button</a><span></span></li>
		   <li class="btn6"><a>Button</a><span></span></li>
		   <li class="btn7"><a>Button</a><span></span></li>
		   <li class="btn8"><a>Button</a><span></span></li>
		   <li class="btn9"><a>Button</a><span></span></li>
        </ul>
	
	</div>
	</body>
</html>