package com.convergys.v3.activity.sim{
	
	import flash.display.MovieClip
	import flash.events.Event;
	import flash.events.MouseEvent;
	import com.greensock.*;
	import flash.media.SoundMixer;  
	import com.convergys.v3.activity.sim.SimMode;
	
	public class CoachPane extends MovieClip
	{
		private var $currentStep:int;
		private var $state:Boolean;
		private var _mode:String = SimMode.GUID_ME;
		
		//Events
		public static var STEP_COMPLETE:String = "onStepComplete";
		public static var TRYAGAIN:String = "onTryAgain";
		
		public function set Mode(value:String):void{_mode = value;};
		public function get Mode():String{return _mode;};

		function CoachPane(){
			this.stop();
			setState(false);
		}
		
		public function setState(pState:Boolean){
			if(!pState){
				SoundMixer.stopAll(); 
				TweenLite.to(this, 0.5, {alpha:0,onComplete:completeHandler});
			}else{
				this.visible = true
				TweenLite.to(this, 0.5, {alpha:1});
			}
			$state = pState;
		}
		
		public function setComplete():void{
			setState(false);
			dispatchEvent(new Event("onStepComplete"));
		}
		
		public function goto(pStep:int){
			if(! $state){
				setState(true);
			}

			$currentStep = pStep;
			this.gotoAndStop("S"+ pStep);
		}
		
		public function ShowFrame(pFrame):void
		{
			if(! $state){
				setState(true);
			}
			this.gotoAndStop(pFrame);
		}
		
		public function setEvent(pEvent):void{
			setState(false);
			dispatchEvent(new Event(pEvent));
		}
		
		private function completeHandler(){
			this.gotoAndStop("S0");
			trace("I am off now...");
			this.visible = false;
			
		}
	}
	
}