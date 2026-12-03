package com.convergys.v3.games.csi
{
	import com.convergys.v3.events.ButtonEvent;
	import com.convergys.v3.events.As3FGameEvent;
	import com.convergys.v3.controls.As3FButton;
	import com.convergys.v3.events.As3FActivityEvent;
	//import com.convergys.v3.games.ChatBot;
	
	import flash.display.Stage;
	import flash.events.Event;
	//import flash.utils.Timer;
	//import flash.events.TimerEvent;
	import flash.display.MovieClip;

	import com.greensock.*;
	import com.greensock.easing.*;	
	
	
	
	public class CSIMain extends MovieClip {
		// com.convergys.v3.games.csi.CSIMain
		
		private var clip:MovieClip;
		

		public function CSIMain() {
			// constructor code
			addEventListener(Event.ADDED_TO_STAGE, onAddedToStage);
		}
		
		public function cleanUp(){
			stage.removeEventListener(Event.RESIZE,onStageResize);
			if($mainClip){
				$mainClip.cleanUp();
			}
		}
		
		public function requestPage(objReq:Object):void{
			cleanUp();
			clip.requestPage(objReq);
		}
		
		protected function onAddedToStage(evt:Event):void
		{
			removeEventListener(Event.ADDED_TO_STAGE, onAddedToStage);
			clip = this.parent as MovieClip;
			clip.CurrentPageClip = this;
			stage.addEventListener(Event.RESIZE,onStageResize);
			updateUI();
			if (this.getChildByName("Homebtn") != null){
				var btn:As3FButton = this.getChildByName("Homebtn") as As3FButton;
				btn.addEventListener(ButtonEvent.CLICK,onBtnHandler);
			}
			
		}
		
		protected function onStageResize(evt:Event):void{
			updateUI();
		}
		
		protected function updateUI(){
			this.x = 0;
			this.y = 0;
			if (this.getChildByName("Homebtn") != null){
				var btn:As3FButton = this.getChildByName("Homebtn") as As3FButton;
				btn.x = stage.stageWidth - (btn.width + 8);
				btn.y = 115;
			}
			
		}
		/*
		private function mainCompleteHandler(evt:As3FActivityEvent){
			removeEventListener(Event.RESIZE,onStageResize);
			clip.requestPage({pageID:2});
		}*/
		
		
		private function onBtnHandler(evt:ButtonEvent):void
		{
			requestPage({pageID:2});
		}
	}
	
}
