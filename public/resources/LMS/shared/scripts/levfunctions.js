var winGlossary; // Glossary window
var winOutLine; // OutLine Window
var winResource; // Resource Window
var winNotes; // Notes Window
var winScore; // Score window
			
			
var isResume = false;
var courseStandard = "SCORM";
var isOffline = parent.isOffLine;
var passThreshold = parent.passThreshold;

var isWelcomePage = true;
			
			// for book markingcourseTitle 
			var lastSCO = "";
			var currentModuleID = 0;
			var currentLessonID = 0;

			var frmCoursePage = null;
			var frmCourseContent = null;
			var frmCourseNavigation = null;
			var frmContent = null;
			var frmOutLine = null;
			var setStatus = null;
			var frmOutLineHome = null;
			var frmNav = null;
			var frmLesson = null;
			var frmLessonLNav = null;
			var frmLessonRNav = null;
			var frmpNum = null;
			var frmPnumAni = null;
			var homeHead = null;
			var setActive = null;
			
			var offlineDump = new Array();
			var cmiOfflineDump = new Array();
			var AICCCoreLesson = new Array();

			var isOutlineExpand = true;
			
			
			
			function display(){
				for(var i=0; i<course.length;i++){
					for(var j=0; j<course[i].length;j++){
						var t = course[i][j].title;
						//alert("mod: "+i+" les: "+j+" "+t);
					}
				}
			}
			//display();
			
			function resumeCourse(){
				startCourse();
				frmOutLine.updateStatus();
				//showHeader(); // Hide Header for touch screens
			}
						
			
			function startCourse(){
				isWelcomePage = false;
				frmContent.location = "coursePage.html";
				frmNav.location.reload();
				frmOutLine.updateStatus();
				
				 // Hide Header for touch screens
			}
						
			
			function goHome(){
				//set status=true only if lesson is NOT scorable
				//For scorable lessons status=true when score is passed via setLessonScore()
				//if(course[currentModuleID][currentLessonID].isAutoComplete){
				//	course[currentModuleID][currentLessonID].status = true;
				//}
				isOutlineExpand = true;// This is preventing home to leftmenu auto open
				isWelcomePage = true;
				isResume = true;
				frmContent.location = "welcomePage.html";
				updateLessonStatus();
				frmNav.location.reload();
				frmOutLine.updateStatus();
				LMSCommit();
				//var x = window.parent.document.getElementById("header");
				//x.style.display = 'block';
				//frmOutLineHome.updateStatus();		
			}
			
			
			
			function setLessonFrame(pFrm){
				frmLesson = pFrm;
				var temp = (lastSCO != undefined || lastSCO != null) ? lastSCO.split("~") : "";
				// Need to Just resume or Start ?
				if(lastSCO != "" && temp.length >= 1 ){
					currentModuleID = parseInt(temp[0]);
					currentLessonID = parseInt(temp[1]);
				}else{
					currentModuleID = 0;
					currentLessonID = 0;
				}

				updateLessonStatus();
				loadContent();
			}

			function setScore(pFrm){
				setStatus = pFrm;
			}
			
			function setLessonLFrame(pFrm){
				frmLessonLNav = pFrm;
				frmLessonLNav.location = "leftnavBar.html";
			}

			function setLessonRFrame(pFrm){
				frmLessonRNav = pFrm;
				frmLessonRNav.location = "rightnavBar.html";
			}

			function setPnum(pFrm){
				frmpNum = pFrm;
				frmpNum.location = "pagination.html";
			}
			
			function setCourseFrameSet(pFrm){
				frmCoursePage = pFrm;
			}

			function setContentFrameSet(pFrm){
				frmCourseContent = pFrm;
			}

			function setPnumAni(pFrm){
				frmPnumAni = pFrm;
			}

			function setNavigationFrameSet(pFrm){
				frmCourseNavigation = pFrm;
			}
			
			function setOutLineFrame(pFrm){
				frmOutLine = pFrm;
			}

			function setOutLineFrameHome(pFrm){
				frmOutLineHome = pFrm;
			}
			
			function setActiveButton(pFrm){
				setActive = pFrm;
			}
			
			function getHomeButtons(){
				var temp='';
					if( isResume && isWelcomePage ){				
						
					temp += '<button class="btn btn-4 btn-4c icon-arrow-right" onClick="controller.resumeCourse()" >Resume Course</button>';
					
					}
							
				// Fresh Start
				if( !isResume && isWelcomePage ){
					
					temp += '<button class="btn btn-4 btn-4c icon-arrow-right" onClick="controller.startCourse()"" >Start Course</button>';
					
				}
				
				
				return temp;
			}



			
			function getNavigationControlls(){
				var temp='';
				
				if(isWelcomePage == true){
					temp += '<div class="navContainer"><div class="navMenu" onClick="openOutLine()"></div><div class="mainTitle flipInX">'+courseTitle+'</div>';
				temp += '<div class="rightNav"><div class="home" style="visibility: hidden">&nbsp;</div><div class="result" onClick="openScore()">&nbsp;</div><div class="exit" onClick="javascript:top.close()">&nbsp;</div></div>';
					
				} else{
					
				temp += '<div class="navContainer"><div class="navMenu" onClick="openOutLine()"></div><div class="mainTitle flipInX">'+courseTitle+'</div>';
				temp += '<div class="rightNav"><div class="home" onClick="goHome()" >&nbsp;</div><div class="result" onClick="openScore()">&nbsp;</div><div class="exit" onClick="javascript:top.close()">&nbsp;</div></div>';
				}
				

				temp += '</div>';			
				return temp;
			}
			
			
			function getNavBtnz(){
				var temp = ""				
				temp += '<div class="navContainer"><div class="navMenu" onClick="openOutLine()"></div><div class="mainTitle">'+courseTitle+'</div>';
				temp += '<div class="rightNav"><div class="home" onClick="goHome()" >&nbsp;</div><div class="result" onClick="openScore()">&nbsp;</div><div class="exit" onClick="javascript:top.close()">&nbsp;</div></div>';
				return temp;
			}
			
			function getLessonNavLControll(){
				
				var temp ='';
				
				if( hasPreviousSco() ){
					temp += '<div class="navButtons left" id="leftTouch"><a class="leftBtn" href="#" onClick="previousSCO()"></a></div>';
					
				}else{
					temp += '<div class="navButtons left"><a class="leftBtnEnd" href="#" onClick="previousSCO()"></a></div>';
					
				}				
				
				return temp;
			}

			function getLessonNavRControll(){
				
				var temp ='';
				
				if( hasNextSco() ){
					temp += '<div class="navButtons right" id="rightTouch"><a class="rightBtn" href="#" onClick="nextSCO()"></a></div>';
					
				}else{
					temp += '<div class="navButtons right"><a class="rightBtnEnd" href="#" onClick="nextSCO()"></a></div>';
					
				}			
				
				return temp;
			}
			

/* For touch screen hide heder */
		

			/*var z = 0;

			function showHeader(){
				var x = window.parent.document.getElementById("header");				
				if (x.offsetParent === null) {
					z = 1;
					x.style.display = 'block';
					x.setAttribute( 'class', 'fadeInDown' );
					//x.className +="fadeInDown";
					//alert("Show");					
				}
				return z;				
			}

			function hideHeader(){
				var x = window.parent.document.getElementById("header");
				x.setAttribute( 'class', 'fadeOutUp' );
				//alert("Hide");
				z = 0;
				return z;
			}
			
			*/
				
		
			
//========================================================================================================================================================================================================
//                                      SCO Nav Functions
//========================================================================================================================================================================================================
	
	function updateLessonStatus(){

		if(course[currentModuleID][currentLessonID].isAutoComplete){
			if(! course[currentModuleID][currentLessonID].isScoreable){
				setLessonStatus(true);
				//course[currentModuleID][currentLessonID].status = true;
			}
			// What if isAutoComplete true and it is Scoreable
			// Then click on the complete when leaner click submit
		}else{
			if(course[currentModuleID][currentLessonID].isScoreable){
				if(course[currentModuleID][currentLessonID].score >= course[currentModuleID][currentLessonID].passThreshold){
					//Leaner passeed the assessment
					setLessonStatus(true);
				}else{
					if(course[currentModuleID][currentLessonID].currentAttempt >= course[currentModuleID][currentLessonID].allowedAttempt){
						setLessonStatus(true);
					}
				}
			}
		}
	}
	
	function updateAttempt(){
		course[currentModuleID][currentLessonID].currentAttempt += 1;
		updateLessonStatus();
	}
	
	function loadContent(){
		if(course[currentModuleID][currentLessonID].isAutoComplete && ! course[currentModuleID][currentLessonID].isScoreable ){
			updateAttempt();
		}
		frmLesson.location = course[currentModuleID][currentLessonID].path
		lastSCO = currentModuleID + "~" + currentLessonID;
		updateCourseStatus();
		pageStatus();
		//alert(lastSCO);
	}
	
	function pageStatus(){
		var temp = getCourseProgressBar();
		window.parent.document.getElementById("status").innerHTML = temp;
		//showScore.style.width = temp;
		//alert(temp);
	}

	function updateSCO(){
		loadContent();
		updateLessonStatus();
		//pageStatus();
			//updateCourseStatus();
		frmLessonLNav.location.reload();
		frmLessonRNav.location.reload();
		//frmpNum.location.reload();
		frmpNum.getPageNum();
		//frmOutLine.location.reload();
		LMSCommit();
		getPageNum();
	}
			
			function goToSCO(pSCO){
				var temp = pSCO.split("~");
				
				if(temp.length > 1 ){
				
					currentModuleID = parseInt(temp[0]);
					currentLessonID = parseInt(temp[1]);
					lastSCO = currentModuleID+"~"+currentLessonID;
					
					if(!isWelcomePage){
						updateSCO()
						//alert("WL")
					}else{
						startCourse();
						//alert("st")
					}
					
				}
				
			}
			

		/* Touch Screen Functionality JQ 1.4 Srinivas added  for the button BG */
										
			
		
		/* Touch Screenn End Here */
			
			function nextSCO(){
				
				var t = getNextSCOID();
				var temp = t.split("~");
				if(temp.length > 1 ){
					var k = 0;
					currentModuleID = parseInt(temp[0]);
					currentLessonID = parseInt(temp[1]);
					var x = frmCourseContent.contentWindow.document.getElementById("page-wrap");
					x.setAttribute('class', 'page-wrap swipeLeft');
					setTimeout(function() {
						updateSCO();
						frmOutLine.updateStatus();
					},300);	
				}
				
				frmOutLine.updateStatus();
				frmOutLine.currentPage();
				
			}

			
			
			function previousSCO(){
				updateCourseStatus();
				var t = getPreviousSCOID();
				var temp = t.split("~");
				// Need to Just resume or Start ?
				if(temp.length > 1 ){
					currentModuleID = parseInt(temp[0]);
					currentLessonID = parseInt(temp[1]);
					var x = frmCourseContent.contentWindow.document.getElementById("page-wrap");
					x.setAttribute('class', 'page-wrap swipeRightRev');
					setTimeout(function() {
						updateSCO();
						frmOutLine.updateStatus();
					},300);
				
				}
				frmOutLine.updateStatus();
				frmOutLine.currentPage();
			}
			
			
			function getNextSCOID(){
				
				if(! hasNextSco() ){
					//no text module
					return "No Next SCO";
				}
	
				//alert("condition" + course.length +"=="+ (currentModuleID +1 ) +"&&" + course[currentModuleID].length  +">=" + (currentLessonID+1));
				if(course.length == (currentModuleID +1 ) && course[currentModuleID].length >= currentLessonID ){
					return currentModuleID +"~"+ (currentLessonID + 1);
				}
				
				if(course.length >= (currentModuleID +1 ) && course[currentModuleID].length <= (currentLessonID+1) ){
					return (currentModuleID+1) +"~0";
				}
				
				if(course.length >= (currentModuleID +1 ) && course[currentModuleID].length > (currentLessonID+1) ){
					return currentModuleID +"~"+ (currentLessonID + 1);
				}
				
				return "out of Next";
			}
			
			
			function getPreviousSCOID(){
				if( !hasPreviousSco() ){
					return "No Previous SCO";
				}
				
				if(currentModuleID == 0 && currentLessonID > 0 ){
					return currentModuleID +"~"+ (currentLessonID - 1);
				}
				
				if(currentModuleID > 0 && currentLessonID > 0 ){
					return currentModuleID +"~"+ (currentLessonID - 1);
				}
				
				if(currentModuleID > 0 && currentLessonID == 0){
					return (currentModuleID-1) +"~"+ (course[(currentModuleID -1 )].length - 1);
				}
				
				return "out of Previous";
			}
			
			
			function hasNextSco(){
				if(course.length == (currentModuleID +1 ) && course[currentModuleID].length == (currentLessonID +1) ){
					//no next module
					return false;
				}
				
				return true;
			}
			
			
			function hasPreviousSco(){
				if(currentModuleID == 0 && currentLessonID == 0){
					return false;
				}
				
				return true;
			}
			
			
			function getCurrentLesson(){
				return currentModuleID + "~" + currentLessonID;
			}
			
			function getPageNum(){
					var temp = '';
					var M = course.length;
					var cmId = currentModuleID + 1;
					var clId = currentLessonID + 1;
					var totLe = course[currentModuleID].length;
					//alert(M);
					if(M > 1){
						temp += '<div class="mNum">M-'+cmId+'</div><div class="pageNum">'+clId+ "/" +totLe+'</div>';
					}else{
						temp += '<div class="pageNum" style = "padding-top:25px">'+clId+ "/" +totLe+'</div>';
						
					}
					
					return temp;
			}
			
			function updateOutline(){
				//alert("frmOutLine "+frmOutLine);
				frmOutLine.updateStatus();
			}
						
//========================================================================================================================================================================================================
//                                      Common LEV functionality
//========================================================================================================================================================================================================


			function openOutLine(){
				//isOutlineExpand = event;				
				if (isOutlineExpand === true) {
					frmCoursePage.setAttribute('class', 'showRight');
					frmCourseContent.setAttribute('class', 'moveLeft');
					frmPnumAni.setAttribute('class', 'moveLeft');
					frmCourseNavigation.setAttribute('class', 'navLeft');
					isOutlineExpand = false;
				} else {
        			frmCoursePage.setAttribute('class', 'hideLeft');
					frmCourseContent.setAttribute('class', 'moveRight');
					frmPnumAni.setAttribute('class', 'moveRight');
					frmCourseNavigation.setAttribute('class', 'navRight');
					isOutlineExpand = true;
    			}
			
				//alert(isOutlineExpand);	
				frmOutLine.updateStatus();
				
			}

						
			function openGlossary(){
				winGlossary = window.open ("resources/courseglossary.html", "myGlowindow","location=0,status=0,scrollbars=0,toolbar=0,width=600,height=400");
			}

			
			function openResource(){
				winResource = window.open ("resources/courseresources.html", "myReswindow","location=0,status=0,scrollbars=0,toolbar=0,width=600,height=450");
			}
			
			function openScore(){
				window.parent.document.getElementById("mask").style.display ="block";
				window.parent.document.getElementById('scoreWindow').className +=  " " + "bounceInDown";
				var showScore = window.parent.document.getElementById("score");
				var showMod = window.parent.document.getElementById("module");
				window.parent.document.getElementById('courseTitle').innerHTML = courseTitle;
				var temp = getCourseProgressBar();
				var mod = getModuleProgressBar(0); // Module Number
				showScore.innerHTML = temp;
				showMod.innerHTML = mod;
				return temp;
			}
		


			function openCourseInfo(){
				winResource = window.open ("resources/courseinfo.html", "myReswindow","location=0,status=0,scrollbars=1,toolbar=0,width=600,height=450");
			}
			
			function openNote(){
				winNotes = window.open ("resources/notes.html", "myNoteswindow","location=0,status=0,scrollbars=0,toolbar=0,width=600,height=400");
			}
			
			function saveNote(pNotes){
				addToSuspendData("notes" , pNotes);
			}
			
			function getNote(){
				return getElementFromSuspendData("notes");
			}
			
			function doBeforeUnload(){
				
				//updateCourseStatus();
				
				if(winOutLine){
					winOutLine.close();
				}
				
				if(winGlossary){
					winGlossary.close();
				}
				
				if(winResource){
					winResource.close();
				}
				
				if(winNotes){
					winNotes.close();
				}
				
				if(winScore){
					winScore.close();
				}
	
			}

