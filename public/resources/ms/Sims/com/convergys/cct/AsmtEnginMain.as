package com.convergys.cct {
	
	import flash.display.MovieClip;
	import flash.display.Stage;
	import flash.events.Event;
	
	import flash.media.Sound;
	import flash.media.SoundTransform;
	
	import com.convergys.v3.events.ButtonEvent;
	import com.convergys.v3.events.As3FGameEvent;
	import com.convergys.cct.AsmtEngine;
	import com.greensock.loading.LoaderMax;
	
	
	public class AsmtEnginMain extends MovieClip {
		
		private var clip:MovieClip;
		
		public function get AsmtControl():AsmtEngine{ return this.$asmtEngineClip};
		
		public function AsmtEnginMain() {
			// constructor code
			addEventListener(Event.ADDED_TO_STAGE, onAddedToStage);
		}
		
		public function initialize( strXMLData:String = ""):void
		{
			//trace("xml Obj"+ strXMLData);
			var xData:XML = new XML(LoaderMax.getContent( strXMLData ));
			trace("strXMLData" + xData);
			
			//$asmtEngine = new CCTAsmtEngine();
			AsmtControl.ItemElementName = "Category";
			AsmtControl.initialize(new XML(xData.ComprehensionRoot.toXMLString()));
			//ui.Title = xData.ComprehensionRoot.Text;
		}
		
		
		protected function onAddedToStage(evt:Event):void
		{
			removeEventListener(Event.ADDED_TO_STAGE, onAddedToStage);
			this.stop();
			clip = this.parent as MovieClip;
			clip.CurrentPageClip = this;
			stage.addEventListener(Event.RESIZE,onStageResize);
			
			//$gameView.mask = $maskClip;
			
			updateUI();
			Homebtn.addEventListener(ButtonEvent.CLICK,onBtnHandler);
			Homebtn.tabEnabled= false;
			trace("AsmtEnginMain added to stage");

		}
		
		protected function onStageResize(evt:Event):void{
			updateUI();
		}
		
		protected function updateUI(){
			Homebtn.x = stage.stageWidth - (Homebtn.width + 8);
			Homebtn.y = 115;
			/*
			$maskClip.x = 0;
			$maskClip.y = 0;
			$maskClip.width = stage.stageWidth;
			$maskClip.height = 720;
			$gameIntro.x = (stage.stageWidth/2) - 469;
			$gameSummary.x = (stage.stageWidth/2) - 469;*/
			
			$bgClip.x = 0;
			$bgClip.y = 0;
			$bgClip.width = stage.stageWidth;
			$bgClip.height = stage.stageHeight;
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
		
		
	}
	
}
