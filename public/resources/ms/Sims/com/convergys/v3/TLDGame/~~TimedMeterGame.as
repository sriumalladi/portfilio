
package com.convergys.v3.TLDGame
{
	import flash.display.MovieClip;
	import flash.events.Event;
	
	import com.convergys.v3.controls.SelectableButton;
	import com.convergys.v3.events.ButtonEvent;
	import com.convergys.v3.events.As3FActivityEvent;
	import com.convergys.v3.controls.MessageBox;
	import com.convergys.v3.controls.CountDownTimerClip
	import com.convergys.v3.events.CountdownEvent;
	
	public class TimedMeterGame extends MovieClip
	{
		private var $InteractionList:XMLList;
		private var $currentInteraction:Number = -1;
		private var $correctAnswerCount:Number = 0;
		private var $RandonIntIDList:Array 
		private var $hasExpired:Boolean = false;
		
		function TimedMeterGame(){
			
		}
		
		public function initialize(xmlData:XML):void
		{
			$InteractionList = xmlData.Interaction.Question;
			$RandonIntIDList = new Array();
			//Generate Random questions
			getRandomArray();
			
			//SSBox.QuestionField.reSize(500,21);
			SSBox.addEventListener(ButtonEvent.SELECT, onQizeSlectHandler);
			SSBox.addEventListener(As3FActivityEvent.CLOSE_COMPLETE, onQizeCloseHandler);
			$Timer.addEventListener(CountdownEvent.COUNTDOWN_COMPLETE, onCountdownComplete);
			
			var Close:Object = new Object();
			Close.y = 662
			
			var Show:Object = new Object();
			Show.y = 274
			
			msgBox.CloseTransition = Close;
			msgBox.ShowTransition = Show;
			msgBox.addEventListener(MessageBox.CLOSE_COMPLETE, onMsgCloseHandler);
			
			proceedToNextInteraction();
			$Timer.startTimer();
		}
		
		
		private function proceedToNextInteraction(){
			$currentInteraction += 1;
			trace("proceeding to int" + $currentInteraction +" $correctAnswerCount "+ $correctAnswerCount);
			if($currentInteraction >= $InteractionList.length() || $correctAnswerCount >= 10 || $hasExpired){
				trace("game over..");
				var msg:String;
					$Timer.stopTimer();
					if($correctAnswerCount >= 10){
						msg = "Congratulations! You’ve won! ";
					}else if($currentInteraction >= $InteractionList.length()){
						msg = "That’s all the questions I’ve prepared. Click Reset to try again.";
					}else{
						msg = "You have run out of time. Click Reset to try again";
					}
					msgBox.Text = msg;
					msgBox.Show()
					
			}else{
				var qID:Number = $RandonIntIDList[$currentInteraction]
				SSBox.initialize($InteractionList[qID]);
				//SSBox.CloseDelay = $delay;
				SSBox.Show();
			}
			
		}
		
		// Quiz Event Handlers
		private function onQizeSlectHandler(evt:ButtonEvent)
		{
			if(SSBox.IsCorrect){
				$correctAnswerCount += 1;
				$Meter.ShowCorrect();
			}else{
				trace("incorrect");
			}
		}

		private function onQizeCloseHandler(evt:As3FActivityEvent)
		{
			proceedToNextInteraction();
		}
		
		private function onMsgCloseHandler(evt:Event){
			trace("onMsgCloseHandler - reset" );
			$hasExpired = false;
			$correctAnswerCount = 0;
			$currentInteraction = -1;
			$Timer.setTimer(600);
			$Meter.reset();
			proceedToNextInteraction();
		}
		
		private function onCountdownComplete(e:CountdownEvent):void {
			$hasExpired = true;
			SSBox.Close();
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