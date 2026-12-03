
/**
 * VERSION: 1.0
 * DATE: 2012-03-04
 * AUTHOR: Ajo K Jose , << ajo.jose@gmail.com >><< +91-9538970061>>
 * AS3 (As3F)
 * 
 **/
package com.convergys.v3.games.gameview
{
	import flash.display.MovieClip;
	import flash.utils.Timer;
	import flash.events.TimerEvent;
	
	import com.convergys.v3.games.gameview.IGameView;
	import com.convergys.v3.events.ButtonEvent;

	
	public class PuzzleView extends MovieClip  implements  IGameView
	{
		//com.convergys.v3.games.gameview.PuzzleView
		
		private var $itemList:Array = new Array();
		private var $selectedItem:MovieClip = null;
		private var $DisplayButtons:Number = 5;
		
		// Public properties
		public function set DisplayButtons(value:Number):void { $DisplayButtons = value; }
		
		function PuzzleView(){
			for(var i=0; i< 12;i++){
				var d:MovieClip = this["$item" + i]
				if(d != null){
					d.visible = false;
				}
			}
		}
		
		
		
		public function addItem(item:MovieClip){
			$itemList.push(item);
			item.addEventListener(ButtonEvent.CLICK , onClickHandler);
		}
		
		public function initialize():void
		{
			//set timmer

			//init buttons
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