/**
*  VERSION: 1.0
*  AUTHOR : AJO K JOSE <> ajo.jose@gmail.com
*  DATE: 31-07-2013
* <b>Copyright 2013, Ajo K Jose. All rights reserved.</b> 
**/
package com.convergys.v3.controls {
	import flash.display.MovieClip;
	import flash.utils.Timer;
	import flash.events.TimerEvent;
	
	public class CountDownTimer extends MovieClip {
		
		private var timer:Timer;
		private var $Hours:Boolean = true;
		
		public function get CurrentCount():Number{ return timer.repeatCount - timer.currentCount;}
		public function set ShowHours(value:Boolean){ $Hours = value;};
		
		
		function CountDownTimer(){
			timer = new Timer(1000);
			timer.addEventListener(TimerEvent.TIMER, countdown);
			timer.addEventListener(TimerEvent.TIMER_COMPLETE,timerCompleteHandler);
			this.visible = false;
		}
		
		public function setTimer(Sec:int){
			//
			timer.reset();
			timer.repeatCount = Sec;
			timer.delay = 1000;
			txtLabel.text = timeFormat(Sec);
		}
		
		public function startTimer():void
		{
			this.visible = true;
			timer.start();
		}
		
		public function stopTimer():void
		{
			timer.stop();
		}
		
		private function countdown(event:TimerEvent) {
    		var totalSecondsLeft:Number = timer.repeatCount - timer.currentCount;
   			 txtLabel.text = timeFormat(totalSecondsLeft);
		}
		
		private function timerCompleteHandler(event:TimerEvent) {
			dispatchEvent(new TimerEvent(TimerEvent.TIMER_COMPLETE));
		}
		
		private function timeFormat(seconds:int):String {
			var minutes:int = Math.floor(seconds / 60);
			var hour:int = Math.floor(seconds / 3600);
			
			var sHour:String = (hour > 23)? String(hour % 24): String(hour);
			sHour  = (sHour.length == 1) ? "0" + sHour : sHour
			//Min
			var sMinutes:String = (minutes > 59) ? String(minutes % 60): String(minutes);
			sMinutes = (sMinutes.length == 1) ? "0"+ sMinutes : sMinutes;
			//Sec
			var sSeconds:String = (seconds > 59) ? String(seconds % 60) : String(seconds);
			sSeconds = (sSeconds.length == 1) ? "0" + sSeconds : sSeconds

			var rv:String = "";
			if($Hours){
				rv += sHour+ ":";
			}
			
			rv += sMinutes + ":" + sSeconds;
			return rv; 
		}
		
	}
}