
package com.convergys.v3.TLDGame
{
	import flash.display.MovieClip;
	import flash.events.Event;
	
	import com.convergys.v3.TLDGame.TLDGameEnv;
	import com.convergys.v3.events.As3FActivityEvent;
	import com.convergys.v3.events.As3FGameEvent;
	import com.convergys.v3.events.ButtonEvent;
	import com.convergys.v3.activity.assessment.Interaction;
	import flash.external.ExternalInterface;
	
	import com.greensock.*;
	import com.greensock.easing.*;
	
	public class SoccerGame extends TLDGameEnv
	{
		
		override protected function get View():MovieClip{ return $Meter;}
		override protected function get SelectionBox():MovieClip{ return selectBox;}
		override protected function get MessageBoxInstance():MovieClip{ return msgBox;}
		//override protected function get TimmerInstance():MovieClip{ return $Timer;}
		
		private var $teamList:Array ;
		private var $teamScore:Array = new Array();
		private var $hasTeam:Boolean = false;
		private var $currentTeamId:Number = -1;
				
		function SoccerGame(){
			//com.convergys.v3.TLDGame.SoccerGame
			//avatarClip.alpha = 0;
			//avatarClip.visible = false;
		}
		
		override protected function initComponents(xmlData:XML):void
		{
			//$PassThreshold = 7;
			//$DisplayQuestions = 3;
			
			View.addEventListener(As3FGameEvent.START , onViewStart);
			View.addEventListener(As3FGameEvent.COMPLETE , onViewComplete);
			View.addEventListener(ButtonEvent.CLICK , onViewClick);
			$teamList = new Array();
			
			
			if(xmlData.AvatarSeletion != undefined){
				
				//avatarClip.AutoAlign = false;
				//new XML(xmlData.AvatarSeletion.toString())
				$hasTeam = true;
				
				//avatarClip.initialize();
				////avatarClip.addEventListener(ButtonEvent.SELECT, onAvatarSelectHandler);
				//avatarClip.visible = true;
				//TweenLite.to(avatarClip, 0.5, {alpha:1 });
			}else{
				//START GAME
				$teamList.push(0);
				View.initialize($DisplayQuestions);
				View.startGame();
			}
			
			var Show:Object = new Object();
			Show.y = 27
			
			MessageBoxInstance.ShowTransition = Show;
		}
		
		override protected function onQizeSubmit(evt:As3FActivityEvent)
		{
			if($teamScore[$currentTeamId] == undefined ){
				$teamScore[$currentTeamId] = 0;
			}
			
			if(SelectionBox.IsCorrect){
				$correctAnswerCount += 1;
				$teamScore[$currentTeamId] = $teamScore[$currentTeamId] + 1;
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
			ExternalInterface.call("saveUserIntraction", $currentInteraction, obj);
		}
		
		private function proceedToNextInteraction(){
			$currentInteraction += 1;
			
			$currentTeamId += 1;
			
			if( $currentTeamId >= $teamList.length ){
				$currentTeamId = 0;
			}
			
			trace("proceeding to int" + $currentInteraction +" $correctAnswerCount "+ $correctAnswerCount +" $PassThreshold " + $PassThreshold);
			if($currentInteraction >= $DisplayQuestions){
				//trace("game over..");
					//$teamIndicator.visible = false;
					var msg:String;
					View.pauseGame();
					if($correctAnswerCount >= $PassThreshold){
						msg = $Feedback.child("Pass");
						dispatchEvent(new As3FGameEvent(As3FGameEvent.SUCCESS,{Score:$correctAnswerCount}));
					}else if($currentInteraction >= $DisplayQuestions){
						msg = $Feedback.child("Fail");
						dispatchEvent(new As3FGameEvent(As3FGameEvent.FAILED,{Score:$correctAnswerCount}));
					}else{
						msg = $Feedback.child("Timeout");
						dispatchEvent(new As3FGameEvent(As3FGameEvent.TIMEOUT));
					}
					//
					if($hasTeam){
						msgBox.setTeamScore($teamScore,$teamList,$DisplayQuestions);
					}else{
						msgBox.Text = msg;
					}
					msgBox.Show()
					
			}else{
				var qID:Number = $RandonIntIDList[$currentInteraction]
				selectBox.initialize($InteractionList[qID]);
				selectBox.CloseDelay = 1000;//$delay;
				selectBox.Show();
			}
			
		}
		

		override protected function onQizeClosed(evt:As3FActivityEvent)
		{
			//proceedToNextInteraction();
			View.showResultAnim();
			
		}
		

		private function onViewStart(evt:As3FGameEvent){
			proceedToNextInteraction();
			//onViewClick
		}
		
		private function onViewClick(evt:ButtonEvent){
			proceedToNextInteraction();
		}
		
		private function onViewComplete(evt:As3FGameEvent){
			proceedToNextInteraction();
			//$Timer.stopTimer();
			//selectBox.setState(false);
			//var msg:String = "Alison wins! Click Reset to try again. Successful completion of this game is mandatory for completion of the course.";
			//msgBox.Text = msg;
			//msgBox.ShowButton = true;
			//msgBox.Show()
			//dispatchEvent(new As3FGameEvent(As3FGameEvent.TIMEOUT));
		}
		
		private function onAvatarSelectHandler(evt:ButtonEvent){
			//proceedToNextInteraction();
			/*$teamList = avatarClip.selectedItemList;
			$DisplayQuestions = $DisplayQuestions * $teamList.length;
			TweenLite.to(avatarClip, 0.5, {alpha:0 , onComplete:onAvatarAnimCompleteHandler });
			View.initialize($DisplayQuestions);*/
		}
		
		private function onAvatarAnimCompleteHandler(){
			/*avatarClip.y = 0 -avatarClip.height;
			avatarClip.x = 0;
			avatarClip.visible = false;
			View.startGame();*/
		}
		
	
	}
}