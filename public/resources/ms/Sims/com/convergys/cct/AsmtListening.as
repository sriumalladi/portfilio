/**
*  VERSION: 1.0
*  AUTHOR : AJO K JOSE <> ajo.jose@gmail.com
*  DATE: 31-07-2013
* <b>Copyright 2013, Ajo K Jose. All rights reserved.</b> 
**/
package com.convergys.cct
{
	import flash.display.MovieClip;
	import flash.events.Event;
	import flash.media.Sound;
	import flash.media.SoundChannel;
	
	import com.convergys.v3.controls.GUIPanel;
	import com.convergys.v3.controls.As3FButton
	import com.convergys.v3.events.ButtonEvent;
	import com.convergys.v3.events.As3FActivityEvent;
	import com.convergys.cct.AsmtActivity;
	
	import com.greensock.loading.LoaderMax;
	
	import flash.utils.Timer;
	import flash.events.TimerEvent;

	/**
	 * <b>Copyright 2011, Ajo K Jose. All rights reserved.</b> 
	 * 
	 * @author Ajo K Jose, ajo.jose@gmail.com / ajo.jose@convergys.com
	 */
	public class AsmtListening extends AsmtActivity
	{
		private var $attempt:Number = 0;
		private var $allowedAttempt:Number;
		private var $soundObj:Sound;
		private var $soundChanel:SoundChannel;
		private var $positionTimer:Timer;
		
		public function get Attempt():Number{return $attempt;}
		public function set Attempt(value:Number):void{$attempt = value;}
		
		public function AsmtListening()
		{
			// com.convergys.cct.AsmtListening
			btnPlay.visible = false;
			btnPlay.setState(false);
			btnPlay.addEventListener(ButtonEvent.CLICK,btnClickHandler);
			btnStart.visible = false;
			btnStart.setState(false);
			btnStart.addEventListener(ButtonEvent.CLICK,btnClickHandler);
			ctrlAudioProgress.visible = false;
		}
		
		public function initialize(xmlData:XML):void
		{
			//trace();
			$allowedAttempt = Number(xmlData.Audio.attribute("alowedAttempt"));
			$soundObj = LoaderMax.getContent(xmlData.Audio.attribute("id"));
			
			$positionTimer = new Timer(50);
            $positionTimer.addEventListener(TimerEvent.TIMER, positionTimerHandler);
			
			// Check if alreday exceeded the attempt
			if($attempt >= $allowedAttempt){
				btnStart.visible = true;
				btnStart.setState(true);
			}else{
				btnPlay.visible = true;
				btnPlay.setState(true);
			}
			
			show();
			
		}
		
		private function soundCompleteHandler(evt:Event):void{
			$positionTimer.stop();
			$soundChanel = null;
			ctrlAudioProgress.visible = false;
			if($attempt >= $allowedAttempt){
				dispatchEvent(new As3FActivityEvent(As3FActivityEvent.COMPLETE));
			}else{
				btnPlay.visible = true;
				btnPlay.setState(true);
				btnStart.visible = true;
				btnStart.setState(true);
			}
		}
		
		private function positionTimerHandler(evt:TimerEvent):void {
			ctrlAudioProgress.setProgress(($soundChanel.position/ $soundObj.length)*100);
        }
		
		private function btnClickHandler(evt:ButtonEvent):void{
			if(evt.target == btnPlay){
				$attempt += 1;
				btnPlay.visible = false;
				btnPlay.setState(false);
				btnStart.visible = false;
				btnStart.setState(false);
				ctrlAudioProgress.visible = true;
				$soundChanel = $soundObj.play();
				$soundChanel.addEventListener(Event.SOUND_COMPLETE,soundCompleteHandler);
				$positionTimer.start();
			}else{
				//btnPlay.visible = false;
				btnPlay.setState(false);
				btnStart.setState(false);
				dispatchEvent(new As3FActivityEvent(As3FActivityEvent.COMPLETE));
			}
		}
		
	}
}