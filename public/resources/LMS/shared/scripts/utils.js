

// CSL_1.3.1.0
 

 
 function setLessonStatus(pStatus){
	parent.controller.setLessonStatus(pStatus);
 }
 
 function setLessonScore(pScore){
	//Need to pass the score
	parent.controller.setLessonScore(pScore);
 }
 
 function doLMSCommit(){
	// do nothing;
 }
 
function saveUserIntraction(intID , objInt){
	parent.controller.saveUserIntraction(intID , objInt);
 }
 
 
 function getElementFromSuspendData(elementName){
	return "";
 }
 
 
  
 function addToSuspendData(tagName, tagValue){
 
 }
 
 
 function setValue(ptag , pvalue){
	//alert("setting" + ptag +"="+ pvalue);
 }
 
  
 function getValue(ptag ){
	return "";
 }
 
 function doLMSSetValue(ptag , pvalue){
	setValue(ptag , pvalue);
 }
 
 function doLMSGetValue(ptag ){
	return getValue(ptag);
 }

 

  
 function setNumberOfAttempts(pAttempts){
	addToSuspendData("attempts",pAttempts);
 }

 
 function getNumberOfAttempts(){
 	var tString = getElementFromSuspendData("attempts");
	var tAttempts = parseInt(tString);
	if( isNaN(tAttempts) ){
		tAttempts = 0;
	}
	return tAttempts;
 }
 
 


 
 