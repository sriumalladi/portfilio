package com.convergys.v3.recruiterSim {
	
	import flash.display.MovieClip;
	import flash.display.Stage;
	import flash.events.Event;
	
	import flash.media.Sound;
	import flash.media.SoundTransform;
	
	import com.convergys.v3.events.ButtonEvent;
	import com.convergys.v3.events.As3FGameEvent;
	import com.convergys.v3.events.As3FActivityEvent;
	
	
	public class SimEnginMain extends MovieClip {
		
		private var clip:MovieClip;
		
		public function get Simulation():MovieClip{ return this.$sim};
		
		public function SimEnginMain() {
			// constructor code
			//com.convergys.v3.recruiterSim.SimEnginMain
			addEventListener(Event.ADDED_TO_STAGE, onAddedToStage);
		}
		
		public function initialize( strXMLData:String = ""):void
		{
			//trace("xml Obj"+ strXMLData);
			//var xData:XML = new XML(LoaderMax.getContent( strXMLData ));
			//trace("strXMLData" + xData);
			
			//$asmtEngine = new CCTAsmtEngine();
			//AsmtControl.ItemElementName = "Category";
			//AsmtControl.initialize(new XML(xData.ComprehensionRoot.toXMLString()));
			//ui.Title = xData.ComprehensionRoot.Text;
		}
		
		
		protected function onAddedToStage(evt:Event):void
		{
			removeEventListener(Event.ADDED_TO_STAGE, onAddedToStage);
			this.stop();
			clip = this.parent as MovieClip;
			clip.CurrentPageClip = this;
			stage.addEventListener(Event.RESIZE,onStageResize);
			
			updateUI();
			Homebtn.addEventListener(ButtonEvent.CLICK,onBtnHandler);
			Homebtn.tabEnabled= false;
			
			$sim.addEventListener(As3FActivityEvent.PAGE_REQUEST,onSimEvtHandler);
			$sim.addEventListener(As3FActivityEvent.COMPLETE,onSimEvtHandler);
		}
		
		protected function onStageResize(evt:Event):void{
			updateUI();
		}
		
		protected function updateUI(){
			Homebtn.x = stage.stageWidth - (Homebtn.width + 8);
			Homebtn.y = 115;
			$bgClip.x = 0;
			$bgClip.y = 0;
			$bgClip.width = stage.stageWidth;
			$bgClip.height = stage.stageHeight;
			
			$sim.x = (stage.stageWidth/2) - ($sim.width/2);
			$sim.y = (stage.stageHeight/2) - ($sim.height/2);
		}
		
		
		private function onBtnHandler(evt:ButtonEvent):void
		{

			switch (evt.target){
				case Homebtn:
					//auGameBgMusic.gotoAndPlay("OFF");
					this.soundTransform = new SoundTransform(0.0,0);
					clip.closePage();
					break;
			}
		}
		
		private function onSimEvtHandler(evt:As3FActivityEvent)
		{
			switch (evt.type){
				case As3FActivityEvent.PAGE_REQUEST:
					//auGameBgMusic.gotoAndPlay("OFF");
					this.soundTransform = new SoundTransform(0.0,0);
					//trace("R"+ evt.params.RequestType);
					clip.requestPage(evt.params);
					break;
				case As3FActivityEvent.COMPLETE:
					this.soundTransform = new SoundTransform(0.0,0);
					clip.setComplete();
					break;
			}
		}
	}
	
}
