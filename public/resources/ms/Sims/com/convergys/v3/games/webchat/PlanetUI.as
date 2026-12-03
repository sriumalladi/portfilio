package com.convergys.v3.games.webchat {
	
	import flash.events.Event;
	import com.convergys.v3.games.StarField;
	import flash.display.MovieClip;
	
	public class PlanetUI extends MovieClip
	{
		// com.convergys.v3.games.webchat.PlanetUI
		
		private var mainContainer:MovieClip = new MovieClip();
		private var spaceStarField:StarField; 

		public function PlanetUI() {
			// constructor code
			addEventListener(Event.ADDED_TO_STAGE, onAddedToStage);
		}
		
		protected function onAddedToStage(evt:Event):void
		{
			removeEventListener(Event.ADDED_TO_STAGE, onAddedToStage);
			stage.addEventListener(Event.RESIZE,onStageResize);
			addChild(mainContainer);
			updateUI();
		}
		
		protected function onStageResize(evt:Event):void{
			updateUI();
		}
		
		protected function updateUI(){
			$planetScroll.x = 0;
			$planetScroll.y = stage.stageHeight - 480;
			$planetFog.x = 0;
			$planetFog.y = $planetScroll.y -5;
			$planetFog.width  = stage.stageWidth + 10
			$planetScroll.width = stage.stageWidth + 10;
			//TRICKY
			$planetSky.x = 0;
			$planetSky.width = stage.stageWidth + 10
			$planetSky.height = stage.stageHeight;
			$planetSky.y = $planetScroll.y - $planetSky.height;

		}
		
		public function initialize():void{}
		public function startGame():void
		{
			spaceStarField = new StarField();
			spaceStarField.createField(mainContainer, 0, 0, 1260, 240, 60);
			$planetScroll.show();
		}
		public function pauseGame():void
		{
			spaceStarField.disable();
			$planetScroll.hide();
		}
		public function resumeGame():void{}
		
	}
	
}
