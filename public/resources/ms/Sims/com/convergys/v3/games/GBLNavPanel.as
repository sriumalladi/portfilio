package com.convergys.v3.games {
	
	import flash.display.MovieClip;
	import flash.display.Stage;
	import flash.events.Event;

	import com.greensock.TweenLite;
	
	import com.convergys.v3.events.ButtonEvent;
	import com.convergys.v3.controls.SelectableButton;
	import com.convergys.v3.controls.ButtonGroup;
	import com.convergys.v3.events.As3FActivityEvent;
	
	
	public class GBLNavPanel extends MovieClip {
		//com.convergys.v3.games.GBLNavPanel

		protected var $ItemElementName:String = "File";
		protected var $SelectedIndex:int  = -1;
		protected var $NavBtnGroup:ButtonGroup;
		
		public function get SelectedIndex():int {return $SelectedIndex; }
		
		public function GBLNavPanel() {
			stage.addEventListener(Event.RESIZE ,onStageResize);
		}
		
		public function initialize(xmlData:XML):void{
			$NavBtnGroup = new ButtonGroup();
			
			for (var i=0; i< xmlData[$ItemElementName].length(); i++)
			{
				var btn:SelectableButton = this["$btn" + i] as SelectableButton;
				btn.Text = i;
				btn.addEventListener(ButtonEvent.ROLLOVER, navButtonEvtHandler);
				btn.addEventListener(ButtonEvent.ROLLOUT, navButtonEvtHandler);
				$NavBtnGroup.addButton(btn);
			}
			$NavBtnGroup.addEventListener(ButtonEvent.SELECT, navButtonEvtHandler);
		}
		
		
		public function updateUI():void
		{
			//
		}
		
		protected function navButtonEvtHandler(evt:ButtonEvent){
			switch(evt.type){
				case ButtonEvent.ROLLOVER:
					break;
				case ButtonEvent.ROLLOUT:
					break;
				case ButtonEvent.SELECT:
					$SelectedIndex = $NavBtnGroup.SelectedIndex;
					dispatchEvent(new ButtonEvent(ButtonEvent.SELECT));
					break;
			}
		}
		
		protected function createUI():void
		{
			
		}
		
		private function onStageResize(evt:Event):void
		{
			updateUI();
		}

	}
}
