/**
*  VERSION: 1.0
*  AUTHOR : AJO K JOSE <> ajo.jose@gmail.com
*  DATE: 31-07-2013
* <b>Copyright 2013, Ajo K Jose. All rights reserved.</b> 
**/
package com.convergys.v3.controls {
	
	import flash.display.MovieClip;
	import com.convergys.v3.events.CountdownEvent;
	import com.convergys.v3.utils.CountdownTimer;
	
	/**
	 * ...
	 * @author Ajo K Jose << ajo.jose@gmail.com >>
	 */
	
	public class CountDownTimerClip extends MovieClip {
		
		
		private var _countdown:CountdownTimer;
		
		function CountDownTimerClip(){
			
			var targetDate:Date = new Date();
			targetDate.seconds = targetDate.seconds + 600;
			
			_countdown = new CountdownTimer(targetDate , false);
			_countdown.addEventListener(CountdownEvent.COUNTDOWN_UPDATE, onCountdownUpdate);
			_countdown.addEventListener(CountdownEvent.COUNTDOWN_COMPLETE, onCountdownComplete);
			$Seconds.titleText.text = "Sec";
			$Minutes.titleText.text = "Min";
			//com.convergys.v3.controls.CountDownTimerClip.startTimer
		}
		
		public function setTimer(Sec:int){
			var targetDate:Date = new Date();
			targetDate.seconds = targetDate.seconds + Sec;
			_countdown.updateEndDate(targetDate);
		}
		
		public function startTimer():void
		{
			_countdown.startTimer();
		}
		
		public function stopTimer():void
		{
			_countdown.stopTimer();
		}
		
		private function onCountdownUpdate(e:CountdownEvent):void {
			//timerObj.days.numberText.text=countdown.days;
			//timerObj.hours.numberText.text=countdown.hours;
			$Minutes.numberText.text = _countdown.minutes;
			$Seconds.numberText.text = _countdown.seconds;
		}

		private function onCountdownComplete(e:CountdownEvent):void {
			//trace("Done..");
			//targetDate.fullYear += 1;
			//timerObj.eventText.text = "Christmas " + (targetDate.fullYear);
			//countdown.updateEndDate(targetDate);
			dispatchEvent(new CountdownEvent(CountdownEvent.COUNTDOWN_COMPLETE));
		}
	}
}