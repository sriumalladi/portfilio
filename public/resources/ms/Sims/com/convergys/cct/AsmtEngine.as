/**
*  VERSION: 1.0
*  AUTHOR : AJO K JOSE <> ajo.jose@gmail.com
*  DATE: 31-07-2013
* <b>Copyright 2013, Ajo K Jose. All rights reserved.</b> 
**/

package com.convergys.cct
{
	import flash.display.MovieClip;
	import flash.events.Event;
	import flash.utils.getDefinitionByName;
	import com.convergys.v3.controls.GUIPanel;
	
	import com.convergys.v3.events.ButtonEvent;
	import com.convergys.v3.events.As3FActivityEvent;
	import com.convergys.v3.activity.assessment.SelectBox;
	import com.convergys.v3.activity.assessment.Interaction;
	
	import flash.external.ExternalInterface;
	
	
	/**
	 * <b>Copyright 2011, Ajo K Jose. All rights reserved.</b> 
	 * 
	 * @author Ajo K Jose, ajo.jose@gmail.com / ajo.jose@convergys.com
	 */
	public class AsmtEngine extends GUIPanel
	{
		
		protected var $XmlItemList:XMLList;
		protected var $SummaryData:XML;
		protected var $ItemElementName:String = "Comprehension";
		
		private var $currentSessionID:Number = 0;
		private var $currentItemID:Number = 0;
		private var $currentInteractionId:Number = 0;
		private var $asmtData:Array;
		private var $asmtReceivedData:Array;
		
		protected var $autoCloseDelay:Number = 2000;
		
		public function set ItemElementName(value:String){ $ItemElementName = value; }
		
		
		override public function updateUI():void
		{
			this.x = (stage.stageWidth/2)-(this.width/2);
			this.y = (stage.stageHeight/2)-(this.height/2);
		}
		
		public function initialize(xmlData:XML , strData:String = ""):void
		{
			$asmtData = new Array();
			asmtQNumber.visible = false;
			
			$XmlItemList = xmlData[$ItemElementName];
			$SummaryData = new XML(xmlData.Summary.toXMLString());
			
			processData(strData);
			
			//trace("$XmlItemList.Interaction.Question.length()" + $XmlItemList[0].Interaction.Question.length());
			for (var i=0; i< $XmlItemList.length(); i++)
			{
				var obj:Object = new Object();
				obj.isCompleted = false;
				obj.isActivityCompleted = false;
				obj.activityAttempt = 0;
				obj.currentItemID = 0;
				obj.displayQuestion = Number($XmlItemList[i].attribute("displayQuestion"));
				obj.randomItemList = new Array();
				obj.score = 0;
				$asmtData.push(obj);
				if(i >= $asmtReceivedData.length){
					getRandomArray(i);
				}
			}
			
			// Quize Selection Box
			asmtSelectBox.addEventListener(ButtonEvent.SELECT, qizeSelectHandler);
			asmtSelectBox.addEventListener(As3FActivityEvent.CLOSE_COMPLETE, qizeCloseCompleteHandler);
			asmtSelectBox.addEventListener(As3FActivityEvent.SUBMIT, qizeSubmitHandler);
			
			getUIReady();
		}
		
		
		
		private function getUIReady():void
		{
			
			for(var i=0;i<$asmtReceivedData.length;i++){
				$asmtData[i].isCompleted = $asmtReceivedData[i].isCompleted
				$asmtData[i].isActivityCompleted = $asmtReceivedData[i].isActivityCompleted
				$asmtData[i].activityAttempt = $asmtReceivedData[i].activityAttempt
				$asmtData[i].currentItemID = $asmtReceivedData[i].currentItemID
				$asmtData[i].randomItemList = $asmtReceivedData[i].randomItemList
			}
			
			//saveData();
			
			if($asmtData[$currentSessionID].isActivityCompleted){
				goToInteraction();
			}else{
				goToSession()
			}
		}
		
		private function saveData():void{

			var myPattern:RegExp = /,/g;
			
			var dataString:String = "BMK:" + String($currentSessionID) +"~" +  String($currentItemID) + "|AsmtDt:";
			
			for(var i=0;i<$asmtData.length;i++){
				var myDataString = "";
				if(i != 0 ){
					myDataString ="^";
				}
				myDataString += String(Number($asmtData[i].isCompleted)) + ",";
				myDataString += String(Number($asmtData[i].isActivityCompleted)) + ",";
				myDataString += String($asmtData[i].activityAttempt) + ",";
				myDataString += String($asmtData[i].currentItemID) + ",";
				myDataString += $asmtData[i].randomItemList.toString().replace(myPattern,"~")+ ",";
				myDataString += String($asmtData[i].score);
				dataString += myDataString;
			}
			
			dataString = dataString + "|IntID:" + String($currentInteractionId);
			trace(dataString);
			ExternalInterface.call("saveAsmtData", dataString);
		}
		
		
		private function goToSession():void
		{
			asmtQNumber.visible = false;
			asmtQNumber.setNumber( 0 );
			
			this.txtTitle.htmlText = $XmlItemList[$currentSessionID].Text;
			
			if($XmlItemList[$currentSessionID].Activity == undefined){
				$asmtData[$currentSessionID].isActivityCompleted = true;
				$asmtData[$currentSessionID].activityAttempt = 1;
				saveData();
				goToInteraction();
			}else{
				var classRef:Class = getDefinitionByName( $XmlItemList[$currentSessionID].Activity.attribute("type")) as Class;
				var activityClip:MovieClip = new classRef();
				activityClip.x = 0; 
				activityClip.y = 0;
				this.addChild(activityClip);
				activityClip.addEventListener(As3FActivityEvent.COMPLETE,activityCompleteHandler);
				activityClip.addEventListener(As3FActivityEvent.CLOSE_COMPLETE,activityCloseCompleteHandler);
				activityClip.initialize(new XML($XmlItemList[$currentSessionID].Activity.toXMLString()));
				saveData();
			}
			
			
		}
		
		private function goToInteraction():void{
			
			$currentInteractionId += 1;
			
			asmtQNumber.visible = true;
			asmtQNumber.setNumber($currentInteractionId);
			//asmtQNumber.setNumber( $asmtData[$currentSessionID].currentItemID + 1 );
			//Randomised order
			
			var qstID:Number = Number($asmtData[$currentSessionID].randomItemList[$asmtData[$currentSessionID].currentItemID]);
			var qst:XMLList = $XmlItemList[$currentSessionID].Interaction.Question
			asmtSelectBox.initialize(qst[qstID]);
			asmtSelectBox.CloseDelay = $autoCloseDelay;
			asmtSelectBox.Show();
			
			saveData();
		}
		
		private function goToSummary():void{
			
			trace("Show Summary");
			asmtQNumber.visible = false;
			asmtQNumber.setNumber( 0 );
			
			this.txtTitle.htmlText = $SummaryData.Text;
			var classRef:Class = getDefinitionByName( $SummaryData.attribute("type")) as Class;
			var activityClip:MovieClip = new classRef();
			activityClip.x = 0; 
			activityClip.y = 0;
			this.addChild(activityClip);
			
			var score:Number = 0;
			var total:Number = 0;
			
			for(var i=0;i<$asmtData.length;i++){
				score += $asmtData[i].score;
				total += $asmtData[i].displayQuestion;
				
				var p = ($asmtData[i].score / $asmtData[i].displayQuestion)* 100;
				activityClip.addSectionScore( $XmlItemList[i].Text , p);
			}
			
			var percent = Math.floor((score / total) * 100);
			var flag:Boolean = ( percent >= 80 ) ? true : false;
			ExternalInterface.call("setScore", percent);
			
			activityClip.addTotalScore(percent);
			activityClip.initialize($SummaryData,flag);
			
			saveData();
		}
		
		function getRandomArray(gID:Number){
			var r:Number = Math.floor(Math.random() * $XmlItemList[gID].Interaction.Question.length());
			//trace(gID +"--" + $XmlItemList[gID].Interaction.Question.length());

			if($asmtData[gID].randomItemList.length !=  $asmtData[gID].displayQuestion){
				if( $asmtData[gID].randomItemList.indexOf(r) == -1 ){
					$asmtData[gID].randomItemList.push(r);
				}
				getRandomArray(gID);
			}else{
				trace("Randomisation completed for " + gID + " list is "+ $asmtData[gID].randomItemList);
			}

		}
		
		private function activityCompleteHandler(evt:As3FActivityEvent):void{
			var clip:MovieClip = evt.target as MovieClip;
			$asmtData[$currentSessionID].isActivityCompleted = true;
			$asmtData[$currentSessionID].activityAttempt = clip.Attempt;
			clip.close();
		}
		
		private function activityCloseCompleteHandler(evt:As3FActivityEvent):void{
			var clip:MovieClip = evt.target as MovieClip;
			this.removeChild(clip);
			goToInteraction();
		}
		
		private function qizeSelectHandler(evt:ButtonEvent):void{
			
		}
		
		private function qizeSubmitHandler(evt:As3FActivityEvent):void{
			//
			if(asmtSelectBox.IsCorrect){
				$asmtData[$currentSessionID].score += 1;
			}
			
			var interaction:Interaction = asmtSelectBox.InteractionData;
			var obj:Object = new Object;
			obj.description = interaction.Description;
			obj.result = (interaction.Result) ? "correct" : "incorrect";
			obj.correctAnsers = interaction.CorrectResponses;
			obj.userAnswer = interaction.LearnerResponse
			
			ExternalInterface.call("saveUserIntraction", $currentInteractionId, obj);
		}
		
		private function qizeCloseCompleteHandler(evt:As3FActivityEvent):void{
			var ci:Number = $asmtData[$currentSessionID].currentItemID + 1;
			if(ci >= $asmtData[$currentSessionID].displayQuestion ){
				$asmtData[$currentSessionID].isCompleted = true;
				
				var si:Number = $currentSessionID + 1;
				if(si < $asmtData.length){
					$currentSessionID = si;
					goToSession();
				}else{
					goToSummary();
				}
			}else{
				$asmtData[$currentSessionID].currentItemID = ci;
				goToInteraction();
			}
		}
		
		
		private function processData(courseDataString:String):void{
		
			// BMK:1~0|AsmtDt:1,1,1,2,2~0~3,0^1,1,1,1,1~3,0|IntID:5
			
			$asmtReceivedData = new Array();
			
			// Get all category from string  
			var cData:Array = courseDataString.split("|");
			var dt:Array = new Array();
			for(var i=0;i<cData.length;i++){
				var t:Array = cData[i].split(":");
				dt[t[0]]=t[1];
			}
			
			// Bookmark data - If Exist
			if(dt["BMK"] != null){
				var bmkID:Array = dt["BMK"].split("~");
				if(bmkID.length >= 2){
					$currentSessionID = Number(bmkID[0]);
					$currentItemID = Number(bmkID[1]);
				}
			}
			
			//Interaction Id
			if(dt["IntID"] != null){
				$currentInteractionId = Number(dt["IntID"])
				//trace("$currentInteractionId" + $currentInteractionId);
			}
			
			// Assessment Data of each question
			if(dt["AsmtDt"] != null){
				var asData:Array = dt["AsmtDt"].split("^")
				for(i=0;i<asData.length;i++){
					var currentData:Array = asData[i].split(",");
					if(currentData.length >= 5 ){
						var obj:Object = new Object();
						obj.isCompleted = Boolean(Number(currentData[0]));
						obj.isActivityCompleted = Boolean(Number(currentData[1]));
						obj.activityAttempt = Number(currentData[2])
						obj.currentItemID = Number(currentData[3])
						//obj.displayQuestion = Number($XmlItemList[i].attribute("displayQuestion"));
						obj.randomItemList = currentData[4].split("~");
						$asmtReceivedData.push(obj);
					}
				}
			}
		}
		
	}
	
	
}