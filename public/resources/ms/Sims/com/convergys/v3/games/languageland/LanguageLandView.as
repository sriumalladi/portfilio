package com.convergys.v3.games.languageland
{
	import com.convergys.v3.events.ButtonEvent;
	import com.convergys.v3.events.As3FGameEvent;
	import flash.external.ExternalInterface;
	//import com.convergys.v3.games.ChatBot;
	
	import flash.display.Stage;
	import flash.events.Event;
	import flash.display.MovieClip;

	import com.greensock.*;
	import com.greensock.easing.*;	
	import com.greensock.loading.LoaderMax;
	import flash.media.Sound;
	import flash.media.SoundTransform;
	
	import flash.net.URLRequest;
	import flash.net.URLRequestMethod
	import flash.net.URLVariables;
	import flash.net.URLLoader;
	import flash.net.URLLoaderDataFormat;
	import flash.events.Event;

	
	public class LanguageLandView extends MovieClip {
		// com.convergys.v3.games.languageland.LanguageLandView
		
		private var score:Number = 0;
		private var currentInteraction:int = 0;
		protected var $Selected:Object = null;
		
		//{Lable:xxx , Value:xxx}
		public function get SelectedItem():Object {return $Selected; }
		public function set SelectedItem(value:Object) {$Selected = value; updateSelection();}
		
		

		public function LanguageLandView() {
			// constructor code
			addEventListener(Event.ADDED_TO_STAGE, onAddedToStage);
		}
		
		public function hide(){
			//TweenLite.to($InteractionClip,.5,{ alpha:0 });
			TweenLite.to($bgOverLay,.5,{ alpha:1 });
			//TweenMax.killTweensOf($monster);
		}
		
		protected function onAddedToStage(evt:Event):void
		{
			removeEventListener(Event.ADDED_TO_STAGE, onAddedToStage);
			stage.addEventListener(Event.RESIZE,onStageResize);
			this.stop();
			updateUI();
			//$InteractionClip.addEventListener(As3FGameEvent.ACTION_COMPLETE , interactionEvtHandler)
		}
		
		
		protected function onStageResize(evt:Event):void{
			updateUI();
		}
		
		protected function updateSelection(){
			$bgMain.setBackgound(SelectedItem.Value);
		}
		protected function updateUI(){
			$bgMain.x = 0;
			$bgMain.y = 0;
			$bgMain.width = stage.stageWidth + 10;
			$bgMain.height = stage.stageHeight + 10;
			
			$bgOverLay.x  = 0;
			$bgOverLay.y  = 0;
			$bgOverLay.width = stage.stageWidth + 10;
			$bgOverLay.height = stage.stageHeight + 10;
			
			
			
			$ctrlBox.x  = (stage.stageWidth/2) - ($ctrlBox.width/2);
			$ctrlBox.y  = stage.stageHeight - 176;
			
		}
		
		public function initialize(){
			//$InteractionClip.initialize();
			score = 0;
			currentInteraction = 0;
			
			TweenLite.to($bgOverLay,.5,{ alpha:0 });
			/*
			for(var i=0; i<10;i++){
				var dClip:MovieClip = this["$block"+ i];
				dClip.initialize();
			}*/
			trace("game view initialize");
			//$monster.x = 10;
			//$monster.gotoAndPlay(2);
			//TweenMax.to($monster, 5, {x:1000, repeat:-1, yoyo:true, ease:Linear.easeNone});
		}
		
		public function setOptions(xData:XML){
			//$InteractionClip.setInteraction(xData);
			currentInteraction += 1;
		}

		public function getScore():Number{
			return score;
		}
		
		public function showResult(){
			if(score >= 8){
				//$monster.gotoAndPlay("pass");
			}else{
				/*$monster.gotoAndPlay("fail");
				for(var i=0; i<10;i++){
					var dClip:MovieClip = this["$block"+ i];
					dClip.showFeedBack();
				}*/
			}
		}
/*
		private function interactionEvtHandler(evt:As3FGameEvent){
			var dClip:MovieClip = this["$block"+ (currentInteraction-1)];
			dClip.setText($InteractionClip.correctWord);
			dClip.setResult($InteractionClip.isCorrect);
			if($InteractionClip.isCorrect){
				score += 1;
			}
			
			dispatchEvent(new As3FGameEvent(As3FGameEvent.ACTION_COMPLETE));
		}*/
			


	}
	
}
