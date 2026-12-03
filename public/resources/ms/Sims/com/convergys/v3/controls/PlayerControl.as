/**
*  VERSION: 1.0
*  AUTHOR : AJO K JOSE <> ajo.jose@gmail.com
*  DATE: 31-07-2013
* <b>Copyright 2013, Ajo K Jose. All rights reserved.</b> 
**/
package com.convergys.v3.controls {
	
	import flash.display.MovieClip;
	import flash.events.MouseEvent;
	import flash.events.Event;
	import com.convergys.v3.events.ButtonEvent;
	
	public class PlayerControl extends MovieClip {
		
		
		protected function get PlayButton():As3FButton{return this.$btnPlay; }
		protected function get PauseButton():As3FButton{return this.$btnPause; }
		protected function get RePlayButton():As3FButton{return this.$btnReplay; }
		
		public function set Content(value:MovieClip){$Content = value;playClip(); RePlayButton.setState(true);}
		
		
		private var $IsPlaying:Boolean = false;
		private var $Content:MovieClip;
		
		function PlayerControl(){
			//com.convergys.v3.controls.PlayerControl
			PlayButton.ID = 1;
			PauseButton.ID = 2;
			RePlayButton.ID = 3;
			PlayButton.setState(false);
			PauseButton.setState(false);
			PauseButton.visible = false;
			RePlayButton.setState(false);
			PlayButton.addEventListener(ButtonEvent.CLICK,onButtonClickHandler);
			PauseButton.addEventListener(ButtonEvent.CLICK,onButtonClickHandler);
			RePlayButton.addEventListener(ButtonEvent.CLICK,onButtonClickHandler);
			this.addEventListener(Event.ENTER_FRAME,onProgressHandler);
		}
		
		//public function set
		
		public function setState(blnState:Boolean):void
		{
			PlayButton.setState(blnState);
			PauseButton.setState(blnState);
			RePlayButton.setState(blnState);
		}
		
		public function playClip():void
		{
			if(!$IsPlaying){
				$Content.play();
				$IsPlaying = true;
				PlayButton.setState(false);
				PlayButton.visible = false;
				PauseButton.setState(true);
				PauseButton.visible = true;
			}
		}
		
		public function pauseClip():void
		{	
			if($IsPlaying){
				$Content.stop();
				$IsPlaying = false;
				PlayButton.setState(true);
				PlayButton.visible = true;
				PauseButton.setState(false);
				PauseButton.visible = false;
			}
		}
		
		public function rewindClip():void
		{
			$Content.gotoAndPlay(1);
			$IsPlaying = false;
			playClip();
		}
		
		internal function createButtonLable():void
		{
			//if(Boolean(getChildByName("tf"))){
			//   txtLabel = getChildByName("tf") as TextField;
			// }
		}
		
		internal function onButtonClickHandler(evt:ButtonEvent):void
		{
			var tmp:int = As3FButton(evt.target).ID;
			switch(tmp){
				case 1:
					playClip();
					break;
				case 2:
					pauseClip();
					break;
				case 3:
					rewindClip();
					break;
			}
		}
		
		internal function onProgressHandler(evt:Event){
			if($IsPlaying){
				
				if($Content.currentFrame >= $Content.totalFrames){
					trace("completed..");
					$IsPlaying = false;
					PauseButton.setState(false);
				}
			}
		}
	}
}