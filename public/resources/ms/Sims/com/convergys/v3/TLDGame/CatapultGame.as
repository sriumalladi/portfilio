
package com.convergys.v3.TLDGame
{
	import flash.display.MovieClip;
	import flash.events.Event;
	
	import com.convergys.v3.TLDGame.TLDGameEnv;
	import com.convergys.v3.events.As3FActivityEvent;
	import com.convergys.v3.events.As3FGameEvent;
	import com.convergys.v3.events.ButtonEvent;
	
	import com.greensock.*;
	import com.greensock.easing.*;
	
	public class CatapultGame extends TLDGameEnv
	{
		
		override protected function get View():MovieClip{ return $Meter;}
		override protected function get SelectionBox():MovieClip{ return selectBox;}
		override protected function get MessageBoxInstance():MovieClip{ return msgBox;}
		//override protected function get TimmerInstance():MovieClip{ return $Timer;}
		
		private var isCorrect:Boolean;
		
		function CatapultGame(){
			//com.convergys.v3.TLDGame.TLRaceGame
			avatarClip.alpha = 0;
			avatarClip.visible = false;
		}
		
		override protected function initComponents(xmlData:XML):void
		{
			$PassThreshold = 4;
			$DisplayQuestions = 4;
			View.addEventListener(As3FGameEvent.START , onViewStart);
			View.addEventListener(As3FGameEvent.TIMEOUT , onViewTimeOver);
			View.addEventListener(As3FGameEvent.ACTION_COMPLETE, onViewActionComplete);
			
			if(xmlData.AvatarSeletion != undefined){
				
				avatarClip.AutoAlign = false;
				avatarClip.initialize(new XML(xmlData.AvatarSeletion.toString()));
				avatarClip.addEventListener(ButtonEvent.SELECT, onAvatarSelectHandler);
				avatarClip.visible = true;
				TweenLite.to(avatarClip, 0.5, {alpha:1 });
			}else{
				//START GAME
				View.startGame();
			}
		}
		
		private function proceedToNextInteraction(){
			$currentInteraction += 1;
			trace("proceeding to int" + $currentInteraction +" $correctAnswerCount "+ $correctAnswerCount);
			if($currentInteraction >= $DisplayQuestions || $correctAnswerCount >= $PassThreshold || $hasExpired){
				trace("game over..");
					var msg:String;
					View.pauseGame();
					if($correctAnswerCount >= $PassThreshold){
						msg = "Congratulations! You’ve won! You may close the game. ";
						msgBox.ShowButton = false;
						dispatchEvent(new As3FGameEvent(As3FGameEvent.SUCCESS));
					}else if($currentInteraction >= $DisplayQuestions){
						msg = "Sorry, you have exhausted all of the questions. Click Reset to try again. Successful completion of this game is mandatory for completion of the course.";
						dispatchEvent(new As3FGameEvent(As3FGameEvent.FAILED));
					}else{
						msg = "You have run out of time. Click Reset to try again. Successful completion of this game is mandatory for completion of the course.";
						dispatchEvent(new As3FGameEvent(As3FGameEvent.TIMEOUT));
					}
					msgBox.Text = msg;
					//msgBox.Show()
					View.showSummary();
					
			}else{
				var qID:Number = $RandonIntIDList[$currentInteraction]
				selectBox.initialize($InteractionList[qID]);
				//selectBox.CloseDelay = $delay;
				selectBox.Show();
			}
			
		}
		

		override protected function onQizeClosed(evt:As3FActivityEvent)
		{
			//proceedToNextInteraction();
			View.showResultAnim();
		}
		
		override protected function onQizeSubmit(evt:As3FActivityEvent)
		{
			if(SelectionBox.IsCorrect){
				isCorrect = true;
				$correctAnswerCount += 1;
				View.setFeedback(true);
				View.showResult(true);
			}else{
				isCorrect = false;
				View.setFeedback(false);
				View.showResult(false);
			}
		}
		

		private function onViewStart(evt:As3FGameEvent){
			proceedToNextInteraction();
		}
		
		private function onViewActionComplete(evt:As3FGameEvent){
		
			if(!isCorrect){
				$currentInteraction -= 1;
			}
			proceedToNextInteraction();
		}
		
		
		private function onViewTimeOver(evt:As3FGameEvent){
			//$Timer.stopTimer();
			selectBox.setState(false);
			var msg:String = "You have run out of time. Click Reset to try again. Successful completion of this game is mandatory for completion of the course.";
			msgBox.Text = msg;
			msgBox.ShowButton = true;
			msgBox.Show()
			dispatchEvent(new As3FGameEvent(As3FGameEvent.TIMEOUT));
		}
		
		private function onAvatarSelectHandler(evt:ButtonEvent){
			View.createCharacter(avatarClip.SelectedIndex);
			TweenLite.to(avatarClip, 0.5, {alpha:0 , onComplete:onAvatarComplete});
		}
		
		private function onAvatarComplete(){
			avatarClip.visible = false;
			//START GAME
			View.startGame();
		}
		
	}
}