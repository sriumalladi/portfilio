package com.convergys.v3.games.spellinggame  {
	
	import flash.display.MovieClip;
	import flash.events.Event;
	import com.convergys.v3.events.ButtonEvent;
	import com.greensock.*;
	import com.convergys.v3.games.ChatBot;
	
	public class SpellingCityIntroUI extends MovieClip 
	{
		//com.convergys.v3.games.spellinggame.SpellingCityIntroUI
		
		
		public function SpellingCityIntroUI() {
			// constructor code
			addEventListener(Event.ADDED_TO_STAGE, onAddedToStage);
		}
		
		public function show(){
			this.y = 0;
			TweenLite.to(this,1,{ alpha:1});
			$introText.gotoAndPlay(5);
		}
		
		public function hide(){
		
		}
		
				
		protected function onAddedToStage(evt:Event):void
		{
			removeEventListener(Event.ADDED_TO_STAGE, onAddedToStage);
			stage.addEventListener(Event.RESIZE,onStageResize);
			$introText.addEventListener(ButtonEvent.SELECT,onPlayHandler);
			updateUI();
		}
			
		
		
		protected function updateUI(){
			$shipChatpanel.x = (stage.stageWidth/2) - ($shipChatpanel.width / 2) ;
			//$shipBottom.width = stage.stageWidth;
			$shipChatpanel.y = stage.stageHeight - 230;
			$topPanelBg.width = stage.stageWidth;
			$topPanelBg.x = 0;
			$topPanelBg.y = 0;
			
			$bottomPanelBg.x = 0;
			$bottomPanelBg.width = stage.stageWidth;
			
			$panelBg.width = stage.stageWidth;
			$panelBg.x = 0;
			$panelBg.y = stage.stageHeight - 170;
			$gunRight.x = stage.stageWidth - 250;
			
			$glass.height = stage.stageHeight;
			$glass.width = stage.stageWidth;
				
			$shipBg.x = (stage.stageWidth/2) - 630;
			$shipBg.y = 0;
			$windScreenDisplay.x = $shipBg.x + 181;
			$introText.x = $windScreenDisplay.x;
			$introText.y = $windScreenDisplay.y;
			//$shipBg.y = (stage.stageHeight/2) - 360;

		}

		protected function onStageResize(evt:Event):void{
			updateUI();
		}
		
		private function onPlayHandler(evt:ButtonEvent){
			var clip:MovieClip = evt.target as MovieClip;
			dispatchEvent(new ButtonEvent(ButtonEvent.SELECT,evt.params));
		}
		

	}
	
}
