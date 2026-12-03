
/**
 * VERSION: 1.0
 * DATE: 2012-03-04
 * AUTHOR: Ajo K Jose , << ajo.jose@gmail.com >><< +91-9538970061>>
 * AS3 (As3F)
 * 
 **/
 
package com.convergys.v3.TLDGame
{
	import flash.display.MovieClip;
	import flash.events.Event;
	// Timmer
	import com.convergys.v3.controls.CountDownTimerClip
	import com.convergys.v3.events.CountdownEvent;
	// Events
	import com.convergys.v3.events.ButtonEvent;
	import com.convergys.v3.events.As3FActivityEvent;
	//
	import com.convergys.v3.controls.MessageBox;
	
	import com.convergys.v3.activity.assessment.Interaction;
	import flash.external.ExternalInterface;

	public class TLDGameEnv extends MovieClip
	{
		protected var $InteractionList:XMLList;
		protected var $currentInteraction:Number = -1;
		protected var $correctAnswerCount:Number = 0;
		protected var $RandonIntIDList:Array 
		protected var $hasExpired:Boolean = false;
		
		protected var $PassThreshold:Number = 5;
		protected var $DisplayQuestions:Number = 5;
		protected var $hasTimer:Boolean = true;
		protected var $TimerDuration:Number = 90;
		
		protected var $Feedback:XMLList;
		
		protected function get View():MovieClip{ return new MovieClip();}
		protected function get SelectionBox():MovieClip{ return new MovieClip();}
		protected function get MessageBoxInstance():MovieClip{ return new MovieClip();}
		protected function get TimmerInstance():MovieClip{ return new MovieClip();}
		
		public function initialize(xmlData:XML):void
		{
			$InteractionList = xmlData.Interaction.Question;
			$RandonIntIDList = new Array();
			//Generate Random questions
			getRandomArray();
			// Quize Selection Box
			SelectionBox.addEventListener(ButtonEvent.SELECT, onQizeSelect);
			SelectionBox.addEventListener(As3FActivityEvent.CLOSE_COMPLETE, onQizeClosed);
			SelectionBox.addEventListener(As3FActivityEvent.SUBMIT, onQizeSubmit);
			//Message Box default Animation
			var Close:Object = new Object();
			Close.y = 662
			
			var Show:Object = new Object();
			Show.y = 274
			
			MessageBoxInstance.CloseTransition = Close;
			MessageBoxInstance.ShowTransition = Show;
			MessageBoxInstance.addEventListener(MessageBox.CLOSE_COMPLETE, onMessageClosed);
			
			TimmerInstance.addEventListener(CountdownEvent.COUNTDOWN_COMPLETE, onCountdownComplete);
			
			if(xmlData.Config != undefined){
				
				$DisplayQuestions = Number(xmlData.Config.attribute("DisplayQuestions"));
				$PassThreshold = Number(xmlData.Config.attribute("PassThreshold"));
				$TimerDuration = Number(xmlData.Config.attribute("TimerDuration"));
				$hasTimer = (xmlData.Config.attribute("hasTimmer") == "0") ? false : true;
				var d =" $DisplayQuestions = "+ $DisplayQuestions +"\n";
				d+= " $PassThreshold = "+ $PassThreshold +"\n";
				d+= " $hasTimer = "+ $hasTimer +"\n";
				d+= " $TimerDuration = "+ $TimerDuration +"\n";
				trace("Config data....... \n"+ d +" .......");
			}
			
			if(xmlData.Interaction.Feedback != undefined){
				$Feedback = xmlData.Interaction.Feedback;
			}
			
			initComponents(xmlData);
		}
		
		protected function initComponents(xmlData:XML):void
		{
			// may need to over right this function
		}
		
		
		protected function onQizeSelect(evt:ButtonEvent):void
		{
			if(SelectionBox.IsCorrect){
				//View.
			}else{
				View.setFeedback(false);
			}
		}
		
		protected function onQizeSubmit(evt:As3FActivityEvent)
		{
			if(SelectionBox.IsCorrect){
				$correctAnswerCount += 1;
				View.setFeedback(true);
				View.showResult(true);
			}else{
				View.setFeedback(false);
				View.showResult(false);
			}
			
			var interaction:Interaction = SelectionBox.InteractionData;
			var obj:Object = new Object;
			obj.description = interaction.Description;
			obj.result = (interaction.Result) ? "correct" : "incorrect";
			obj.correctAnsers = interaction.CorrectResponses;
			obj.userAnswer = interaction.LearnerResponse
			
			//trace("interaction userAnswer:- " + obj.userAnswer);
			//trace("interaction userAnswer:- " + obj.correctAnsers);
						
			ExternalInterface.call("saveUserIntraction", $currentInteraction, obj);
		}
		
		protected function onQizeClosed(evt:As3FActivityEvent)
		{
			// over ride as required...
		}
		
		protected function onMessageClosed(evt:Event){
			$hasExpired = false;
			$correctAnswerCount = 0;
			$currentInteraction = -1;
			//$Timer.setTimer(600);
			View.reset();
		}
		
		protected function onCountdownComplete(evt:CountdownEvent):void {
			$hasExpired = true;
			SelectionBox.Close();
		}
		
		
		private function getRandomArray(){
			var r:Number = Math.floor(Math.random() * $InteractionList.length());
			if($RandonIntIDList.length != $InteractionList.length()){
				if($RandonIntIDList.indexOf(r) == -1){
					$RandonIntIDList.push(r);
				}
				getRandomArray();
			}else{
				trace("done " + $RandonIntIDList);
			}
		}
	}
}