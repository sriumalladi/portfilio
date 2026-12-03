package com.convergys.v3.TLDGame.gameview
{
	import flash.display.MovieClip;
	import flash.utils.Timer;
	import flash.events.TimerEvent;
	
	import com.convergys.v3.TLDGame.gameview.IGameView;
	import com.convergys.v3.events.ButtonEvent;

	
	public class PuzzleView extends MovieClip  implements  IGameView
	{
		//com.convergys.v3.TLDGame.gameview.PuzzleView
		
		private var $itemList:Array = new Array();
		protected var $selectedItem:MovieClip = null;
		private var $DisplayButtons:Number = 5;
		
		function PuzzleView(){
			for(var i=0; i< 20;i++){
				var d:MovieClip = this["$item" + i]
				if(d != null){
					d.visible = false;
				}
				
			}
		}
		
		public function set DisplayButtons(value:Number):void
		{
			if(value <= 0){
				return;
			}
			
			$DisplayButtons = value;
		}
		
		public function addItem(item:MovieClip){
			$itemList.push(item);
			item.addEventListener(ButtonEvent.CLICK , onClickHandler);
		}
		
		public function initialize():void
		{
			//set timmer

			//init dogs
			trace("$DisplayButtons" + $DisplayButtons)
			for(var i=0; i< $DisplayButtons;i++){
				var d:MovieClip = this["$item" + i]
				d.visible = true;
				addItem(d);
			}
		}
		
		public function startGame():void
		{
			/*var D:MovieClip = $NextDog;
  			$ActiveDogs.push(D );
			D.Show();
			getNextDog();
			$Timer.start();*/
		}
		
		public function resumeGame():void
		{
			//$Timer.start();
		}
		
		public function pauseGame():void
		{
			setState(false);
		}
		
		public function setFeedback(isCorrect:Boolean):void
		{
			/*
			$DogList = ArrayUtils.removeItem($DogList, $selectedItem);
			//$selectedItem.setFeedback(isCorrect);
			
			if(isCorrect){
				$ActiveDogs = ArrayUtils.removeItem($ActiveDogs, $selectedItem);
			}
			
			getNextDog();*/
		}
		
		public function setState(pstate:Boolean):void{
			for(var i=0; i<$itemList.length;i++){
				$itemList[i].setState(pstate);
			}
		}
		
		public function reset():void{
			$selectedItem = null;
			
			for(var i=0; i<$itemList.length;i++){
				$itemList[i].setState(true);
				$itemList[i].visible = true;
			}
			startGame();
		}
		
		
		
		public function showResult(isCorrect:Boolean):void
		{
			
			if(isCorrect){
				$selectedItem.setState(false);
				$selectedItem.visible = false;
			}
		}
		
		private function onClickHandler(evt:ButtonEvent){
			$selectedItem = evt.target as MovieClip ;
			dispatchEvent(new ButtonEvent(ButtonEvent.CLICK));
			//$Timer.stop();
		}
		

	}
}