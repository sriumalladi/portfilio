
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
	
	
	
	public class PuzzleGame extends TLDGameEnv
	{
		override protected function get View():MovieClip{ return $ViewClip;}
		override protected function get SelectionBox():MovieClip{ return selectBox;}
		override protected function get MessageBoxInstance():MovieClip{ return msgBox;}
		override protected function get TimmerInstance():MovieClip{ return $Timer;}
		
		
		
		function PuzzleGame(){
			//com.convergys.v3.TLDGame.PuzzleGame
			//$Timer
		}
		
		override protected function initComponents(xmlData:XML):void
		{
			//$PassThreshold = 5;
			//$DisplayQuestions = 5;
			if($hasTimer){
				TimmerInstance.setTimer($TimerDuration);
			}
			// init p dog field.
			View.addEventListener(ButtonEvent.CLICK , onPDogClickHandler);
			if(xmlData.Config != undefined){
				View.DisplayButtons = Number(xmlData.Config.attribute("DisplayButtons"));
			}
			
			View.initialize();
  			View.startGame();
		}
		
		override protected function onMessageClosed(evt:Event){
			$hasExpired = false;
			$correctAnswerCount = 0;
			$currentInteraction = -1;
			View.reset();
			if($hasTimer){
				TimmerInstance.setTimer($TimerDuration);
			}
			
		}
		
		
		private function proceedToNextInteraction(){
			$currentInteraction += 1;
			trace("proceeding to int" + $currentInteraction +" $correctAnswerCount "+ $correctAnswerCount + " $DisplayQuestions " + $DisplayQuestions);
			if($currentInteraction >= $DisplayQuestions || $hasExpired ||$correctAnswerCount >= $PassThreshold){
					var msg:String;
					$Timer.stopTimer();
					$ViewClip.pauseGame();
					if($correctAnswerCount >= $PassThreshold){
						msg = "Congratulations! You’ve won! You may close the game. ";
						msgBox.ShowButton = false;
						dispatchEvent(new As3FGameEvent(As3FGameEvent.SUCCESS,{Score:$correctAnswerCount}));
					}else if($currentInteraction >= $DisplayQuestions){
						msg = "That’s all the questions I’ve prepared. Click Reset to try again. Successful completion of this game is mandatory for completion of the course.";
						msgBox.ShowButton = true;
						dispatchEvent(new As3FGameEvent(As3FGameEvent.FAILED,{Score:$correctAnswerCount}));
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
			if(($currentInteraction + 1) >= $DisplayQuestions || $hasExpired ||$correctAnswerCount >= $PassThreshold){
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

	}
}