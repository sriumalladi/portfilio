package com.convergys.v3.activity.sim{
	
	import flash.display.MovieClip;
	import flash.ui.Keyboard;
	import flash.events.KeyboardEvent; 
	import flash.display.Stage;
	import flash.events.Event;
	
	import com.greensock.*;

	public class SimStep extends MovieClip
	{
		private var $currentStep = 0;
		private var $correctText = "zzz";
		var f1:MovieClip;
		var f2:MovieClip;
		
		function SimStep(){
			this.stop();
			//this.stage.addEventListener(KeyboardEvent.KEY_DOWN,keyDownHandler);
			//setState(false);
		}
		
		public function setComplete(){
			dispatchEvent(new Event("onStepComplete"));
		}
		
		public function Show(){
			goToNext();
		}
		
		public function goToNext(){
			$currentStep += 1;
			gotoAndStop("S" + $currentStep);
		}
		
		public function setStep(){
			$correctText = "zzxxzz";
			f2.alpha = 0;
			f1.alpha = 0;
			TweenLite.to(f1, 0.5, {alpha:1});
		}
		
		internal function showInCorrect(){
			TweenLite.to(f1, 0.5, {alpha:0});
			TweenLite.to(f2, 0.5, {alpha:1});
		}
		
		private function keyDownHandler(event : KeyboardEvent) : void
		{
			trace("Keyboard pressed");
			if (event.keyCode == Keyboard.ENTER)
			{
				//if(currectText == input_text.text){
					//goToNext();
				//}
				trace("Keyboard pressed");
			}
		}
	}
}