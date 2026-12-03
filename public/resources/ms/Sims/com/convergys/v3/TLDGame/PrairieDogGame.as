
package com.convergys.v3.TLDGame
{
	import flash.display.MovieClip;
	import flash.events.Event;
	
	import com.convergys.v3.TLDGame.TLDGameEnv;
		
	//import com.convergys.v3.controls.SelectableButton;
	import com.convergys.v3.events.ButtonEvent;
	import com.convergys.v3.events.As3FActivityEvent;
	import com.convergys.v3.events.As3FGameEvent;
	
	/*import com.convergys.v3.controls.MessageBox;
	import com.convergys.v3.controls.CountDownTimerClip
	import com.convergys.v3.events.CountdownEvent;*/
	
	
	
	public class PrairieDogGame extends TLDGameEnv
	{
		override protected function get View():MovieClip{ return $PDogField;}
		override protected function get SelectionBox():MovieClip{ return selectBox;}
		override protected function get MessageBoxInstance():MovieClip{ return msgBox;}
		override protected function get TimmerInstance():MovieClip{ return $Timer;}
		
		
		
		function PrairieDogGame(){
			//com.convergys.v3.TLDGame.PrairieDogGame
			//$Timer
		}
		
		override protected function initComponents(xmlData:XML):void
		{
			$PassThreshold = 5;
			TimmerInstance.setTimer(90);
			// init p dog field.
			View.addEventListener(ButtonEvent.CLICK , onPDogClickHandler);
			View.addEventListener(As3FGameEvent.TIMEOUT , onPDogTimeOverHandler);
			View.initialize();
  			View.startGame();
		}
		
		override protected function onMessageClosed(evt:Event){
			$hasExpired = false;
			$correctAnswerCount = 0;
			$currentInteraction = -1;
			TimmerInstance.setTimer(90);
			View.reset();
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
		

		override protected function onQizeClosed(evt:As3FActivityEvent)
		{
			if(($currentInteraction + 1) >= $InteractionList.length() || $hasExpired){
				//Game over..
				TimmerInstance.stopTimer();
				View.pauseGame();
				proceedToNextInteraction();
			}
		}
		

		private function onPDogClickHandler(evt:ButtonEvent){
			//dispatchEvent(new ButtonEvent(ButtonEvent.CLICK));
			//$ActiveDogs = ArrayUtils.removeItem($ActiveDogs, evt.target);
			proceedToNextInteraction();
		}
		
		private function onPDogTimeOverHandler(evt:As3FGameEvent){
			$Timer.stopTimer();
			selectBox.setState(false);
			var msg:String = "Too many prairie dogs are above ground. Click Reset to try again. Successful completion of this game is mandatory for completion of the course.";
			msgBox.Text = msg;
			msgBox.ShowButton = true;
			msgBox.Show()
			dispatchEvent(new As3FGameEvent(As3FGameEvent.TIMEOUT));
		}
		
	}
}