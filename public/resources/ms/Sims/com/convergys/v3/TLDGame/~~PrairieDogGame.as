
package com.convergys.v3.TLDGame
{
	import flash.display.MovieClip;
	import flash.events.Event;
		
	import com.convergys.v3.controls.SelectableButton;
	import com.convergys.v3.events.ButtonEvent;
	import com.convergys.v3.events.As3FActivityEvent;
	import com.convergys.v3.events.As3FGameEvent;
	import com.convergys.v3.controls.MessageBox;
	import com.convergys.v3.controls.CountDownTimerClip
	import com.convergys.v3.events.CountdownEvent;
	
	
	
	public class PrairieDogGame extends MovieClip
	{
		private var $InteractionList:XMLList;
		private var $currentInteraction:Number = -1;
		private var $correctAnswerCount:Number = 0;
		private var $RandonIntIDList:Array 
		private var $hasExpired:Boolean = false;
		
		private var $PassThreshold:Number = 5;
		
		
		
		function PrairieDogGame(){
			//com.convergys.v3.TLDGame.PrairieDogGame
			$Timer.setTimer(90);
		}
		
		public function initialize(xmlData:XML):void
		{
			$InteractionList = xmlData.Interaction.Question;
			$RandonIntIDList = new Array();
			//Generate Random questions
			getRandomArray();
			$Timer.setTimer(90);
			$Timer.startTimer();
			// init p dog field.
			$PDogField.addEventListener(ButtonEvent.CLICK , onPDogClickHandler);
			$PDogField.addEventListener(TLDGameEvent.TIME_OVER , onPDogTimeOverHandler);
			$PDogField.initialize();
				
			//selectBox.QuestionField.reSize(500,21);
			selectBox.addEventListener(ButtonEvent.SELECT, onQizeSlectHandler);
			selectBox.addEventListener(As3FActivityEvent.CLOSE_COMPLETE, onQizeCloseHandler);
			selectBox.addEventListener(As3FActivityEvent.SUBMIT, onSubmitHandler);
			$Timer.addEventListener(CountdownEvent.COUNTDOWN_COMPLETE, onCountdownComplete);
			
			var Close:Object = new Object();
			Close.y = 662
			
			var Show:Object = new Object();
			Show.y = 274
			
			msgBox.CloseTransition = Close;
			msgBox.ShowTransition = Show;
			msgBox.addEventListener(MessageBox.CLOSE_COMPLETE, onMsgCloseHandler);
			
			//proceedToNextInteraction();

  			$PDogField.startGame();
		}
		
		
		private function proceedToNextInteraction(){
			$currentInteraction += 1;
			trace("proceeding to int" + $currentInteraction +" $correctAnswerCount "+ $correctAnswerCount);
			if($currentInteraction >= $InteractionList.length() || $hasExpired){
					var msg:String;
					$Timer.stopTimer();
					$PDogField.pauseGame();
					if($correctAnswerCount >= $PassThreshold){
						msg = "Congratulations! You’ve won! You may close the game. ";
						msgBox.ShowButton = false;
						dispatchEvent(new As3FGameEvent(As3FGameEvent.SUCCESS));
					}else if($currentInteraction >= $InteractionList.length()){
						msg = "That’s all the questions I’ve prepared. Click Reset to try again.";
						msgBox.ShowButton = true;
						dispatchEvent(new As3FGameEvent(As3FGameEvent.FAILED));
					}else{
						msg = "You have run out of time. Click Reset to try again. Successful completion of this game is mandatory for completion of the course.";
						msgBox.ShowButton = true;
						dispatchEvent(new As3FGameEvent(As3FGameEvent.TIMEOUT));
					}
					msgBox.Text = msg;
					msgBox.Show()
					
			}else{
				var qID:Number = $RandonIntIDList[$currentInteraction]
				selectBox.initialize($InteractionList[qID]);
				//selectBox.CloseDelay = $delay;
				selectBox.Show();
			}
			
		}
		
		
		
		// Quiz Event Handlers
		private function onQizeSlectHandler(evt:ButtonEvent)
		{
			trace("selecting the box.." + selectBox.IsCorrect);
			$PDogField.setFeedback(false);
		}

		private function onSubmitHandler(evt:As3FActivityEvent)
		{
			if(selectBox.IsCorrect){
				$PDogField.setFeedback(true);
				$correctAnswerCount += 1;
				$PDogField.setDogState(true);
			}else{
				$PDogField.setFeedback(false);
				$PDogField.setDogState(false);
			}
		}
		private function onQizeCloseHandler(evt:As3FActivityEvent)
		{
			if(($currentInteraction + 1) >= $InteractionList.length() || $hasExpired){
				//Game over..
				$Timer.stopTimer();
					$PDogField.pauseGame();
				proceedToNextInteraction()
			}else{
				//-$PDogField.resumeGame();
			}
			
		}
		
		private function onMsgCloseHandler(evt:Event){
			$hasExpired = false;
			$correctAnswerCount = 0;
			$currentInteraction = -1;
			$Timer.setTimer(90);
			$PDogField.reset();
		}
		
		
		
		private function onPDogClickHandler(evt:ButtonEvent){
			//dispatchEvent(new ButtonEvent(ButtonEvent.CLICK));
			//$ActiveDogs = ArrayUtils.removeItem($ActiveDogs, evt.target);
			proceedToNextInteraction();
		}
		
		private function onPDogTimeOverHandler(evt:TLDGameEvent){
			$Timer.stopTimer();
			selectBox.setState(false);
			var msg:String = "Too many prairie dogs are above ground. Click Reset to try again. Successful completion of this game is mandatory for completion of the course.";
			msgBox.Text = msg;
			msgBox.ShowButton = true;
			msgBox.Show()
			dispatchEvent(new As3FGameEvent(As3FGameEvent.TIMEOUT));
		}
		
		private function onCountdownComplete(e:CountdownEvent):void {
			$hasExpired = true;
			selectBox.Close();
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