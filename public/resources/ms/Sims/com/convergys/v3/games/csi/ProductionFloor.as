package com.convergys.v3.games.csi
{
	
	import flash.display.MovieClip;
	import flash.events.Event;
	import com.convergys.v3.events.ButtonEvent;
	
	
	public class ProductionFloor extends MovieClip {
		
		private var clip:MovieClip;
		private var scrollSpeed:int = 15;
		private var endLimit:Number = -2200; 
		private var xpos:Number;
		
		public function ProductionFloor() {
			// constructor code
			addEventListener(Event.ADDED_TO_STAGE, onAddedToStage);
		}
		
		protected function onAddedToStage(evt:Event):void
		{
			removeEventListener(Event.ADDED_TO_STAGE, onAddedToStage);
			clip = this.parent as MovieClip;
			clip.CurrentPageClip = this;
			xpos = $bg.x;
			
			stage.addEventListener(Event.RESIZE,onStageResize);
			this.addEventListener(Event.REMOVED_FROM_STAGE,onStageRemoved);
			this.addEventListener(Event.ENTER_FRAME, moveScroll);
			updateUI();
			
			$bg.addEventListener(ButtonEvent.SELECT,deskSelectHandler);

		}
		
		protected function onStageResize(evt:Event):void{
			updateUI();
		}
		
		protected function onStageRemoved(evt:Event){
			this.removeEventListener(Event.ENTER_FRAME, moveScroll);
			stage.removeEventListener(Event.RESIZE,onStageResize);
			this.removeEventListener(Event.REMOVED_FROM_STAGE,onStageRemoved);
		}
		
		private function moveScroll(e:Event): void{
			var xdist = mouseX -(stage.stageWidth/2);
			xpos += -xdist/scrollSpeed
			if(xpos > -70){
				xpos =  -70;
			}
				
			if( xpos <= endLimit ){
				xpos =  endLimit;
			}
				
			$bg.x = xpos;
		}
		
		private function deskSelectHandler(evt:ButtonEvent){
			this.removeEventListener(Event.ENTER_FRAME, moveScroll);
			stage.removeEventListener(Event.RESIZE,onStageResize);
			var desk = 3 + $bg.SelectedIndex;
			clip.requestPage({pageID:desk});
		}
		
		protected function updateUI(){
			this.x = 0;
			this.y = 0;
			$bg.height = stage.stageHeight + 20;
		}
	}
	
}
