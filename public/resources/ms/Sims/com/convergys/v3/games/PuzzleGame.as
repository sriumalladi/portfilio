
/**
 * VERSION: 1.0
 * DATE: 2012-03-04
 * AUTHOR: Ajo K Jose , << ajo.jose@gmail.com >><< +91-9538970061>>
 * AS3 (As3F)
 * 
 **/
 
package com.convergys.v3.games
{
	import flash.display.MovieClip;
	import flash.events.Event;
	//Super Class for game
	import  com.convergys.v3.games.GameEnvironment;
	import com.convergys.v3.events.ButtonEvent;
	import com.convergys.v3.events.As3FActivityEvent;
	import com.convergys.v3.events.As3FGameEvent;
	
	
	
	public class PuzzleGame extends GameEnvironment
	{
		override protected function get View():MovieClip{ return $ViewClip;}
		override protected function get SelectionBox():MovieClip{ return selectBox;}
		override protected function get MessageBoxInstance():MovieClip{ return msgBox;}
		override protected function get TimmerInstance():MovieClip{ return $Timer;}
		
		
		
		function PuzzleGame(){
			//com.convergys.v3.games.PuzzleGame
			//$Timer
		}
		
		override protected function initComponents(xmlData:XML):void
		{
			//$PassThreshold = 5;
			//$DisplayQuestions = 5;
			if($hasTimer){
				TimmerInstance.setTimer($TimerDuration);
			}
			// View Click Handler - PuzzleView
			View.addEventListener(ButtonEvent.CLICK , onViewButtonClick);
			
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
						msg = $Feedback.Success.Text;
						msgBox.ShowButton = false;
						dispatchEvent(new As3FGameEvent(As3FGameEvent.SUCCESS,{Score:$correctAnswerCount}));
					}else if($currentInteraction >= $DisplayQuestions){
						msg = $Feedback.Failed.Text;
						msgBox.ShowButton = true;
						dispatchEvent(new As3FGameEvent(As3FGameEvent.FAILED,{Score:$correctAnswerCount}));
					}else{
						msg = $Feedback.Timeout.Text;
						msgBox.ShowButton = true;
						dispatchEvent(new As3FGameEvent(As3FGameEvent.TIMEOUT));
					}
					msgBox.Text = msg;
					msgBox.Show()
					
			}else{
				var qID:Number = $RandonIntIDList[$currentInteraction]
				selectBox.initialize($InteractionList[qID]);
				selectBox.CloseDelay = $autoCloseDelay;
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
		
		
		private function onViewButtonClick(evt:ButtonEvent){
			proceedToNextInteraction();
		}

	}
}