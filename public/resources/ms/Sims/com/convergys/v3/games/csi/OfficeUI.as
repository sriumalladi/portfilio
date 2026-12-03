package com.convergys.v3.games.csi  {
	
	import flash.display.MovieClip;
	import flash.events.Event;
	import com.convergys.v3.events.ButtonEvent;
	import com.convergys.v3.events.As3FActivityEvent;
	import com.greensock.*;

	
	public class OfficeUI extends MovieClip 
	{
		//com.convergys.v3.games.csi.OfficeUI
		
		
		public function OfficeUI() {
			// constructor code
			addEventListener(Event.ADDED_TO_STAGE, onAddedToStage);
		}
		
		public function pauseGame():void
		{
			//TweenLite.to($windScreenDisplay,.5,{alpha:1});
			//$shipChatpanel.hide();
			//$SummaryText.gotoAndPlay("ON");
		}
		
		public function cleanUp(){
			stage.removeEventListener(Event.RESIZE,onStageResize);
		}
		
		protected function onAddedToStage(evt:Event):void
		{
			removeEventListener(Event.ADDED_TO_STAGE, onAddedToStage);
			stage.addEventListener(Event.RESIZE,onStageResize);
			updateUI();
		}
		
	
		
		protected function updateUI(){
			$bg.x = 0;
			$bg.y = 0;
			$bg.width = stage.stageWidth;
			$bg.height = stage.stageHeight;
		}

		protected function onStageResize(evt:Event):void{
			updateUI();
		}
		
		private function introCompleteHandler(evt:As3FActivityEvent){
			
		}
		

	}
	
}
