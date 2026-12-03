
//========================================================================================================================================================================================================
//                                      LMS Communication
//========================================================================================================================================================================================================

function LMSCommit(){

	if(!isOffline){
		parent.API.Commit("");
	}
}


function addToSuspendData(tagName, tagValue){

	offlineDump[tagName] = tagValue
	
	if(!isOffline){
		var tString = getValue("cmi.suspend_data");
		if( tString == null ){
			tString = "";
		}
		tString = addElement( tString, tagName, tagValue );
		setValue("cmi.suspend_data", tString);
	}
	
	//alert("Setting SuspendData " + tagName +" to " + tagValue);
}

 
function getElementFromSuspendData(elementName){
	if(isOffline){
		return (offlineDump[elementName] == undefined ) ? "" : offlineDump[elementName];
	}else{
		var tString = getValue("cmi.suspend_data");
		if( tString == null ){
			tString = "";
		}
		return getElementValue(tString,elementName);
	}
}

function getValue(CMIModel){
	if(isOffline){
		return (cmiOfflineDump[CMIModel] == undefined ) ? "" : cmiOfflineDump[CMIModel];
	}
	else{
		return parent.ScormProcessGetValue(CMIModel, false);
	}
}


function setValue( CMIModel , pData ){
	/*
	if(CMIModel == "cmi.core.score.raw"){
	setLessonScore(pData);
	}*/

	cmiOfflineDump[CMIModel] = pData;

	if(!isOffline){
		parent.ScormProcessSetValue( CMIModel , pData );
		
	}
}

function saveUserIntraction(intID , objInt){
	if(isOffline){
		return;
	}
	//multiple_choice || choice
	//
	// objInt.correctAnsers
	//var learnerResponse = objInt.userAnswer;
	
	//if (questionType == "choice"){
       // objInt.userAnswer = FormatChoiceResponse(objInt.userAnswer);
        //objInt.correctAnsers = FormatChoiceResponse(objInt.correctAnsers);
    //}
	
	var intCount = parent.ScormProcessGetValue("cmi.interactions._count", false);
	var intCAnswer = "null";
	
	if(intID <= intCount){
		intCAnswer = parent.ScormProcessGetValue("cmi.interactions." + intID + ".correct_responses.0.pattern", false);
	}
		
	parent.ScormProcessSetValue("cmi.interactions." + intID + ".id", objInt.id);
	parent.ScormProcessSetValue("cmi.interactions." + intID+ ".description", objInt.description);
	parent.ScormProcessSetValue("cmi.interactions." + intID + ".type", "choice");
	parent.ScormProcessSetValue("cmi.interactions." + intID + ".learner_response",objInt.userAnswer );
	if(intCAnswer != objInt.correctAnsers){
		parent.ScormProcessSetValue("cmi.interactions." + intID + ".correct_responses.0.pattern", objInt.correctAnsers);
	}
	parent.ScormProcessSetValue("cmi.interactions." + intID + ".result", objInt.result );
	
		//"correct" || "incorrect"
}


function FormatChoiceResponse(value){
        
    var newValue = new String(value);
        
    //replace all whitespace
    newValue = newValue.replace(/\W/g, "_");
	newValue = newValue.replace("?", "_");
        
    return newValue;
}
    

/* -------------------
//  PRIVATE MATHODS
-------------------- */
function addElement(completeString, tagName, tagValue){
	var tStartIndex = completeString.indexOf( "<" +tagName+ ">" );

	if( tStartIndex == -1 ){
		completeString += getElementString(tagName,tagValue);
	}else{
		tStartIndex +=  tagName.length + 2;
		tEndIndex = completeString.indexOf("</" + tagName + ">");
		completeString = completeString.substring(0,tStartIndex) +  tagValue + completeString.substring(tEndIndex,completeString.length);
	}
	return completeString;
}

function getElementValue(completeString, tagName){

	var tStartIndex = completeString.indexOf( "<" +tagName+ ">" ) ;
	var tString = "";

	if( tStartIndex != -1 ){
		tStartIndex = tStartIndex + tagName.length + 2;
		var tEndIndex = completeString.indexOf("</" + tagName + ">");
		if( tEndIndex == -1 ){
			tEndIndex = completeString.length;
		}
		tString = completeString.substring( tStartIndex, tEndIndex );
	}
	return tString;
}

function getElementString(tagName, tagValue){
	return "<" + tagName + ">" + tagValue + "</" + tagName + ">";
}

function updateCourseStatus(){

	addToSuspendData("lastSCO" , lastSCO);
	var progressTemp = "";
	var scoreTemp = "";
	var attempt = "";
	var progress = getCourseProgress();

	for(var i=0; i<course.length;i++){
		for(var j=0; j<course[i].length;j++){
			// completeion status - Binary 0 or 1
			var t = (course[i][j].status) ? "1" : "0";
			// Score int - actual score or null
			var s = (course[i][j].score != null) ? course[i][j].score : "null" ;
			attempt += course[i][j].currentAttempt +",";
			progressTemp += t;
			scoreTemp = scoreTemp + s +",";
		}
		if( course.length > (i+1) ){
			progressTemp += "";
			scoreTemp += "~";
			attempt += "~";
		}
	}

	addToSuspendData("courseStatus", progressTemp);
	addToSuspendData("courseScore",scoreTemp);
	addToSuspendData("courseAttempt",attempt);
	
	//alert(s);
	//alert(progressTemp);
	//alert("progress" + progressTemp + " Score" + scoreTemp);
	//alert(progressTemp);
	checkCompletion();
	return progressTemp;
}
function retriveCourseStatus(){
	//var coreData = getElementFromSuspendData("Core_Lesson");
	//parseCoreLessonString(coreData);
	lastSCO = getElementFromSuspendData("lastSCO");
	var temp = (lastSCO != undefined || lastSCO != null) ? lastSCO.split("~") : "";
	// Course Status
	var cData = getElementFromSuspendData("courseStatus");
	var t = (cData != undefined || cData != null) ? cData.split("~") : new Array();
	//Course Score
	var sr = getElementFromSuspendData("courseScore");
	var sc = (sr != undefined || sr != null) ? sr.split("~") : new Array(); ;
	//attempt
	var attempt = getElementFromSuspendData("courseAttempt");;
	var att = (attempt != undefined || attempt != null) ? attempt.split("~") : new Array(); 
	
	for(var i=0; i<course.length;i++){
		var m = (t[i] != undefined && t[i] != "" ) ? t[i].split("") : new Array();
		var s = (sc[i] != undefined && sc[i] != "" ) ? sc[i].split(",") : new Array();
		var a = (att[i] != undefined && att[i] != "" ) ? att[i].split(",") : new Array();
		
		for(var j=0; j<course[i].length;j++){
			course[i][j].status =(m[j] != undefined && m[j]== "1") ? true : false;
			course[i][j].score =(s[j] != undefined) ? parseInt(s[j]) : null;
			course[i][j].currentAttempt =(a[j] != undefined) ? parseInt(a[j]) : 0;
		}
	}
	
	if(lastSCO != "" && temp.length >= 1 ){
		isResume = true;
		parent.frames.navBar.window.location.reload();//loaction = "navBar.html";
	}
}


//========================================================================================================================================================================================================
//                                      PROGRESS AND PERFORMANCE
//========================================================================================================================================================================================================

function getLessonScore(){
	return course[currentModuleID][currentLessonID].score;
}

function getLessonStatus(){
	return course[currentModuleID][currentLessonID].status;
}

function getLessonSuccessStatus(){
return course[currentModuleID][currentLessonID].successStatus;
}


// Setting current lesson performance
function setLessonScore( intPerformance ){
	//alert("he..he .."+ intPerformance);
	course[currentModuleID][currentLessonID].isScoreable = true;
	course[currentModuleID][currentLessonID].score = intPerformance;
	//set status=true if lesson is scorable AND score >= passThreshold
	if(intPerformance >= course[currentModuleID][currentLessonID].passThreshold){
		course[currentModuleID][currentLessonID].successStatus = true;
		course[currentModuleID][currentLessonID].status = true;
	}
	//checkCompletion();
	updateCourseStatus();
}

// Set the SCO status 
function setLessonStatus(pStatus){

	if(course[currentModuleID][currentLessonID].status == pStatus){
		return;
	}
	course[currentModuleID][currentLessonID].status = pStatus;
	//checkCompletion();
	updateCourseStatus();
}

//Setting score for a particular lesson
function setScore( pModuleID, pLessonID, intPerformance ){
	course[pModuleID][pLessonID].isScoreable = true;
	course[pModuleID][pLessonID].score = intPerformance;
	//alert(pModuleID + pLessonID + currentLessonID);
	//set status=true if lesson is scorable AND score >= passThreshold
	if(intPerformance >= course[pModuleID][pLessonID].passThreshold){
	course[pModuleID][pLessonID].successStatus = true;
	}
	//checkCompletion();
	updateLessonStatus();
	updateCourseStatus();
}

function checkCompletion(){
	var sr = getCourseProgress();
	var sc = getCoursePerformance();

	if(isOffline){
		return;
	}

	if( sr >= 100){
	  // well lesson completed.
	  parent.isCompleted = true;
	  parent.ScormProcessSetValue("cmi.completion_status", "completed");
	 
	}
	//if( sc > 0 && sr > 0){ 
	// no need to wait till progress is above 0%
	if( sc > 0 ){
		//ScormProcessSetValue("cmi.score.raw", sc);
		parent.ScormProcessSetValue("cmi.score.raw", sc);
        parent.ScormProcessSetValue("cmi.score.min", "0");
        parent.ScormProcessSetValue("cmi.score.max", "100");
        
        var scaledScore = sc / 100;
        parent.ScormProcessSetValue("cmi.score.scaled", scaledScore);
		
	}

	if(sc >= passThreshold){
		parent.ScormProcessSetValue("cmi.success_status" , "passed");
	}
	
	if(sc < passThreshold && sr >= 100){
		parent.ScormProcessSetValue("cmi.success_status" , "failed");
	}else if(sc < passThreshold  && sr < 100){
		parent.ScormProcessSetValue("cmi.success_status" ,"unknown");
	}
}

function getModuleProgress(pModule){
var completed = 0;
for(var j=0; j<course[pModule].length;j++){
if(course[pModule][j].status){
completed += 1;
}
}

var p = ( completed / course[pModule].length ) * 100
return Math.round(p);
}


function getModulePerformance(pModule){
	var completed = 0;
	var total = 0;
	for(var j=0; j<course[pModule].length;j++){
		if(course[pModule][j].isScoreable && course[pModule][j].score != null){
		//send score to LMS if assessment is completed, even if the score is below passThreshold
			if((course[pModule][j].score < course[pModule][j].passThreshold) || (course[pModule][j].status)){
				completed += Number( course[pModule][j].score );
				total += 1;
			}
		}
	}
	var p = (completed == 0 && total == 0) ? 0 :( completed / total);
	return Math.round(p);
}

function getModuleSuccessStatus(pModule){
	var completed = 0;
	var total = 0;
	var nonScorable = 0;
	var success = 0;
	var incomplete = 0;
	for(var j=0; j<course[pModule].length;j++){
		//alert(""+ pModule +"-"+ course[pModule][j].isScoreable);
		if(course[pModule][j].isScoreable){
			total += 1;
			if( getModuleProgress(pModule) >= 100){
				completed += 1;
				if(course[pModule][j].successStatus){
					success += 1;
				}
			}else{
				incomplete += 1;
			}
		}else{
			nonScorable += 1;
		}
	}
	
	if( nonScorable >=  course[pModule].length){
		return "( No Assessment )";
	}
	
	if( completed < total && success >= completed && success > 0){
		return "( Passes - More to attempt)";
	}
	
	if(completed < total && incomplete > 0){
		return " ";
	}
	
	if(success >= completed){
		return "( Passed )";
	}else{
		return "( Failed )";
	}
	
}

function getModuleProgressBar(pModule){
var mp = getModuleProgress(pModule);
var p = (200* mp)/100;
var w = p/2; 
//alert("Module : M" + pModule+" MP- " + mp  + " bar p" +  p );
return '<div class="progress" style="width:'+w+'%"></div>';
}

function getCourseProgressBar(){
var cp = getCourseProgress();
var p = (200* cp)/100;
var q = p/2;
//alert("total:" + p + "Total 2:" + q);
//return '<img src="../shared/images/green.gif" height="12" width="'+ p +'" border="0" />';
return '<div class="progress" style="width:'+q+'%"></div>';
	//return p;
}

/*
*
*
*/
function getCourseProgress(){
var completed = 0;
var sco = 0;

for(var j=0; j<course.length;j++){
for(var i=0; i<course[j].length;i++){
sco += 1;
if(course[j][i].status){
completed += 1;
}
}
}
var p = (completed / sco) * 100 ; 

return Math.round(p);
}


function getCoursePerformance(){
	var completed = 0;
	var total = 0;
	for(var i=0;i<course.length; i++){
		for(var j=0; j<course[i].length;j++){
			if(course[i][j].isScoreable && course[i][j].score != null){
				//send score to LMS if assessment is completed, even if the score is below passThreshold
				if((course[i][j].score < course[i][j].passThreshold) || (course[i][j].status)){
					completed += Number( course[i][j].score );
					total += 1;
				//alert("lesson: "+course[i][j].title+" score: "+course[i][j].score+" total score "+completed+" out of "+total);
				}
			}
		}
	}
	var p = (completed == 0 && total == 0) ? 0 :( completed / total);
	return Math.round(p);
}

function getLastVisitedSco(){
var temp = (lastSCO != undefined || lastSCO != null) ? lastSCO : "0~0";
return temp;
}

function getLastVisted(){
var temp = (lastSCO != undefined || lastSCO != null) ? lastSCO.split("~") : "";
// Need to Just resume or Start ?
if(lastSCO != "" && temp.length >= 1 ){
	return course[parseInt(temp[0])][parseInt(temp[1])].title;
}else{
return "";
}
}


// For Course OutLine
function getEachModuleProgress(){
var temp ="";
for(var i=0;i<course.length; i++){
temp = temp + getModuleProgress(i) +"~";
//alert(temp);
}

return temp;
}

// For Course OutLine
function getModuleProgressString(pModule){
	var completed = "";
	for(var j=0; j<course[pModule].length;j++){
	var p = (course[pModule][j].status) ? 1 : 0;
	completed = completed + p + "~";

	}

	return completed;
}

function getCourseSuccessStatus(){
	
	var x = getCoursePerformance();
	
	if( x >= passThreshold){
		return "( Passed )";
	}
	
	if(x < passThreshold && getCourseProgress() >= 100){
		return "( Failed )";
	}
	
	return "";
}

//---------------------
//  Start up code execution
//----------------------
if(!isOffline){
retriveCourseStatus();
}

frmContent = parent.frames.content;
frmNav = parent.frames.navBar

if(frmContent == null || frmContent == undefined || frmContent == "undefined" ){
alert("Could not find the content frame. Please relaunch the course");

}

frmContent.location = "welcomePage.html";
frmNav.location = "navBar.html";
checkCompletion();