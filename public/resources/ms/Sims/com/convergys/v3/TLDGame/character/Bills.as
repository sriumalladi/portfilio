package com.convergys.v3.TLDGame.character
{
	import com.greensock.*;
	import com.convergys.v3.controls.As3FButton;
	import flash.display.MovieClip;
	import com.convergys.v3.events.ButtonEvent;

	public class Bills extends MovieClip
	{
		private var isOpen:Boolean = false;
		private var isActive:Boolean = false;
		
		function Bills()
		{	// com.convergys.v3.TLDGame.character.PrairieDog
			$DogClip.y = 0;
			$DogClip.mask = $MaskClip;
			$Sparkle.visible = false;
			$BtnSelect.setState(false);
			$BtnSelect.addEventListener(ButtonEvent.CLICK,onClickHandler);
		}
		
		public function reset(){
			isOpen = false;
			isActive = false;
			$DogClip.y = 0;
			$DogClip.visible = true;
			$Sparkle.visible = false;
		}
		
		public function setState(pstate:Boolean):void
		{
			$BtnSelect.setState(pstate);
			if(!pstate && isActive){
				isActive = false
			}
		}
		
		public function setFeedback(isCorrect:Boolean):void
		{
			$DogClip.visible = !isCorrect;
		}
		
		public function Show():void
		{
			TweenLite.to($DogClip, 0.5, {y:-98, onComplete:activateDog});
			isOpen = true;
			isActive = true;
		}

		public function Close():void
		{
			$BtnSelect.setState(false);
			TweenLite.to($DogClip, 0.5, {y:0});
			isOpen = false;
			isActive = false;
		}
		
		private function activateDog():void
		{
			if(isActive){
				$BtnSelect.setState(true);
				$Sparkle.visible = true;
			}
		}
		
		
		
		private function onClickHandler(evt:ButtonEvent){
			$BtnSelect.setState(false);
			$Sparkle.visible = false;
			dispatchEvent(new ButtonEvent(ButtonEvent.CLICK));
		}
		
	}
}