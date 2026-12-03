package com.convergys.v3.TLDGame.gameview
{
	import flash.display.MovieClip;
	import flash.utils.Timer;
	import flash.events.TimerEvent;
	
	import com.convergys.v3.TLDGame.gameview.IGameView;
	import com.convergys.v3.events.ButtonEvent;

	
	public class JeopardyView extends MovieClip  implements  IGameView
	{
		//com.convergys.v3.TLDGame.gameview.JeopardyView
		
		private var $itemList:Array = new Array();
		protected var $selectedItem:MovieClip = null;
		private var $DisplayButtons:Number = 16;
		
		function JeopardyView(){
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
			item.addEventListener(ButtonEvent.SELECT , onClickHandler);
		}
		
		public function initialize():void
		{
			//set timmer

			//init dogs
			trace("$DisplayButtons" + $DisplayButtons)
			for(var i=0; i< $DisplayButtons;i++){
				var d:MovieClip = this["$item" + i]
				d.Id = i;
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
			//trace("ok");
			for(var i=0; i<$itemList.length;i++){
				$itemList[i].setState(true);
				$itemList[i].visible = true;
				$itemList[i].Icon.showState("normal");
			}
			startGame();
		}
		
		
		
		public function showResult(isCorrect:Boolean):void
		{
			$selectedItem.setState(false);
			if(isCorrect){
				$selectedItem.Icon.showState("CR");
				//$selectedItem.visible = false;
			}else{
				$selectedItem.Icon.showState("WR");
			}
		}
		
		private function onClickHandler(evt:ButtonEvent){
			$selectedItem = evt.target as MovieClip ;
			dispatchEvent(new ButtonEvent(ButtonEvent.CLICK));
			//$Timer.stop();
		}
		

	}
}