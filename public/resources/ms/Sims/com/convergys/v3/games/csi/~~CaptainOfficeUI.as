package com.convergys.v3.games.csi  {
	
	import flash.display.MovieClip;
	import flash.events.Event;
	import com.convergys.v3.events.ButtonEvent;
	import com.convergys.v3.events.As3FActivityEvent;
	import com.greensock.*;

	
	public class CaptainOfficeUI extends MovieClip 
	{
		//com.convergys.v3.games.csi.CaptainOfficeUI
		
		
		public function CaptainOfficeUI() {
			// constructor code
			addEventListener(Event.ADDED_TO_STAGE, onAddedToStage);
		}
		
		public function pauseGame():void
		{
			//TweenLite.to($windScreenDisplay,.5,{alpha:1});
			//$shipChatpanel.hide();
			//$SummaryText.gotoAndPlay("ON");
		}
		
		protected function onAddedToStage(evt:Event):void
		{
			removeEventListener(Event.ADDED_TO_STAGE, onAddedToStage);
			stage.addEventListener(Event.RESIZE,onStageResize);
			updateUI();
			$Intro.addEventListener(As3FActivityEvent.COMPLETE,introCompleteHandler);
		}
			
		
		protected function updateUI(){
			$bg.x = 0;
			$bg.y = 0;
			$bg.width = stage.stageWidth;
			$bg.height = stage.stageHeight;
			$Intro.x = (stage.stageWidth/2) - ($Intro.width/2);
			$Intro.y = (stage.stageHeight/2) - ($Intro.height/2);
		}

		protected function onStageResize(evt:Event):void{
			updateUI();
		}
		
		private function introCompleteHandler(evt:As3FActivityEvent){
			trace("captian office passing complete..");
			dispatchEvent(new As3FActivityEvent(As3FActivityEvent.COMPLETE));
		}
		

	}
	
}
