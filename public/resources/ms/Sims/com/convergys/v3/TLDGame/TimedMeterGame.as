
package com.convergys.v3.TLDGame
{
	import flash.display.MovieClip;
	import flash.events.Event;
	
	import com.convergys.v3.TLDGame.TLDGameEnv;
	import com.convergys.v3.events.As3FActivityEvent;
	import com.convergys.v3.events.As3FGameEvent;
	import com.convergys.v3.events.ButtonEvent;
	
	
	public class TimedMeterGame extends TLDGameEnv
	{
		
		override protected function get View():MovieClip{ return $Meter;}
		override protected function get SelectionBox():MovieClip{ return selectBox;}
		override protected function get MessageBoxInstance():MovieClip{ return msgBox;}
		override protected function get TimmerInstance():MovieClip{ return $Timer;}
		
		function TimedMeterGame(){
			//com.convergys.v3.TLDGame.TimedMeterGame
		}
		
		override protected function initComponents(xmlData:XML):void
		{
			$PassThreshold = 9;
			
			proceedToNextInteraction();
			$Timer.startTimer();
		}
		
		private function proceedToNextInteraction(){
			$currentInteraction += 1;
			trace("proceeding to int" + $currentInteraction +" $correctAnswerCount "+ $correctAnswerCount);
			if($currentInteraction >= $InteractionList.length() || $correctAnswerCount >= $PassThreshold || $hasExpired){
				trace("game over..");
				var msg:String;
					$Timer.stopTimer();
					if($correctAnswerCount >= $PassThreshold){
						msg = "Congratulations! You’ve won! ";
						msgBox.ShowButton = false;
						dispatchEvent(new As3FGameEvent(As3FGameEvent.SUCCESS));
					}else if($currentInteraction >= $InteractionList.length()){
						msg = "That’s all the questions I’ve prepared. Click Reset to try again.";
						dispatchEvent(new As3FGameEvent(As3FGameEvent.FAILED));
					}else{
						msg = "You have run out of time. Click Reset to try again";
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
			proceedToNextInteraction();
		}
		
		override protected function onMessageClosed(evt:Event){
			$hasExpired = false;
			$correctAnswerCount = 0;
			$currentInteraction = -1;
			View.reset();
			$Timer.setTimer(600);
			proceedToNextInteraction();
		}
		
	}
}