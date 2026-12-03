package com.convergys.v3.TLDGame.gameview
{
	import flash.display.MovieClip;
	import flash.utils.Timer;
	import flash.events.TimerEvent;
	
	import com.convergys.v3.TLDGame.gameview.IGameView;
	
	import com.convergys.v3.TLDGame.character.PrairieDog
	import com.convergys.v3.events.As3FGameEvent;
	import com.convergys.v3.events.ButtonEvent;
	import com.convergys.v3.utils.ArrayUtils;
	
	public class PrairieDogFieldView extends MovieClip  implements  IGameView
	{
		//com.convergys.v3.TLDGame.gameview.PuzzleView
		
		private var $itemList:Array = new Array();
		// duplicate of itemList..
		private var $DogList:Array = new Array();
		
		private var $Timer:Timer;
		private var $ActiveDogs:Array = new Array();
		private var $NextDog:MovieClip = null;
		private var $selectedDog:MovieClip = null;
		
		public function addDog(dog:MovieClip){
			$itemList.push(dog);
			$DogList.push(dog);
			dog.addEventListener(ButtonEvent.CLICK , onClickHandler);
		}
		
		public function initialize():void
		{
			//set timmer
			$Timer = new Timer(12000);
			$Timer.addEventListener(TimerEvent.TIMER, onTimerEventHandler);
			//init dogs
			for(var i=0; i<7;i++){
				var d:MovieClip = this["$Dog" + i]
				addDog(d);
			}

			getNextDog();
			
		}
		
		public function startGame():void
		{
			var D:MovieClip = $NextDog;
  			$ActiveDogs.push(D );
			D.Show();
			getNextDog();
			$Timer.start();
		}
		
		public function resumeGame():void
		{
			$Timer.start();
		}
		
		public function pauseGame():void
		{
			$Timer.stop();
		}
		
		public function setFeedback(isCorrect:Boolean):void
		{
			$DogList = ArrayUtils.removeItem($DogList, $selectedDog);
			//$selectedDog.setFeedback(isCorrect);
			
			if(isCorrect){
				$ActiveDogs = ArrayUtils.removeItem($ActiveDogs, $selectedDog);
			}
			
			getNextDog();
		}
		
		public function setState(pstate:Boolean):void{
			for(var i=0; i<$itemList.length;i++){
				$itemList[i].setState(pstate);
			}
		}
		
		public function reset():void{
			$DogList = $itemList;
			$ActiveDogs = new Array();
			$selectedDog = null;
			
			for(var i=0; i<$itemList.length;i++){
				$itemList[i].reset();
			}
			getNextDog();
			startGame();
		}
		
		private function getNextDog():void
		{
			trace("$DogList.length" + $DogList.length);
			if($DogList.length > 0){
				
			}else{
				$Timer.stop();
				return;
			}
			
			var r:Number = Math.floor(Math.random() * $DogList.length);
			
			if($ActiveDogs.indexOf($DogList[r]) >= 0){
				getNextDog();
			}else{
				$NextDog = $DogList[r];
			}
		}
		
		public function showResult(isCorrect:Boolean):void
		{
			$selectedDog.setFeedback(isCorrect);
		}
		
		private function onClickHandler(evt:ButtonEvent){
			$selectedDog = evt.target as MovieClip ;
			dispatchEvent(new ButtonEvent(ButtonEvent.CLICK));
			//$Timer.stop();
		}
		
		private function onTimerEventHandler (e:TimerEvent):void{
		  var D:MovieClip = $NextDog;
		  $ActiveDogs.push(D );
		  D.Show();
		 
			trace("ActiveDogs : "+ $ActiveDogs);
		  if($ActiveDogs.length >= 3){
			 $Timer.stop();
			 dispatchEvent(new As3FGameEvent(As3FGameEvent.TIMEOUT));
			 setState(false);
		  }
		  
		  getNextDog();
		} 
	}
}