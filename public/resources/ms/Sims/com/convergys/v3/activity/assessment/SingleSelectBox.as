package com.convergys.v3.activity.assessment {
	
	import flash.display.MovieClip;
	import flash.events.Event;
	import flash.utils.getDefinitionByName;
	import com.convergys.v3.controls.RadioButton;
	import com.convergys.v3.activity.assessment.SingleSelectGroup;
	import com.convergys.v3.events.ButtonEvent;
	import com.convergys.v3.events.As3FActivityEvent;
	import com.convergys.v3.controls.Question;
	
	import flash.events.TimerEvent;
	import flash.utils.Timer;

	import com.greensock.*;
	import com.greensock.easing.*;
	
	public class SingleSelectBox extends MovieClip
	{
		private var fbkAction = null;
		private var $state:Boolean;
		private var $hasInitialised:Boolean;
		private var $isopen:Boolean;
		private var $cancelCleanUp:Boolean = false;
		private var $attempt:Number = 0;
		
		internal var $transition:Object = new Object();
		private var $autoValidate:Boolean = false;
		private var $autoCloseDelay:Number = 3000;
		
		public function get IsCorrect():Boolean{return asmtSSG.IsCorrect;}
		public function get SelectedIndex():Number {return asmtSSG.SelectedIndex }
		public function get QuestionField():Question{ return asmtSSG.QuestionField;}
		public function get SelectedItem():RadioButton {return asmtSSG.SelectedItem }
		public function get CloseDelay():Number {return $autoCloseDelay; }
		public function set CloseDelay(delay:Number):void { $autoCloseDelay = delay; }
		
		protected var $coachClip:MovieClip = null;
		
		/*public function get Score():Number { 
			trace("$attempt" + $attempt);
			if($attempt > 2){
				return 0;
			}
			return (asmtSSG.IsCorrect)? 1:0; 
		}*/
		
		function SingleSelectBox(){
			
			this.visible = false;
			this.alpha = 0;
			this.stop();
			$state = false;
			$isopen = false;
			$hasInitialised = false;
			setDefaultTransition();
		}
		
		internal function setDefaultTransition():void
		{
			var Close:Object = new Object();
			Close.alpha = 0
			Close.onComplete = onCloseCompleHandler;
			
			var Show:Object = new Object();
			Show.alpha = 1
			
			$transition.Close = Close;
			$transition.Show = Show;
		}
		
		internal function onSlectHandler(evt:ButtonEvent){
			//asmtSSG
			var t:SingleSelectGroup = evt.target as SingleSelectGroup;

			if($autoValidate){
				t.setState(false);
				t.validateSelection();
				var timer:Timer = new Timer(CloseDelay,1);
				timer.start();
				timer.addEventListener(TimerEvent.TIMER_COMPLETE, onTimerCompleteHandler);
			}
			dispatchEvent(new ButtonEvent(ButtonEvent.SELECT));
		}
		
		
		public function initialize(xmlData:XML):void
		{
			//trace("$hasInitialised" + $hasInitialised +" $State" + $state);
			
			$autoValidate = (xmlData.attribute("autoValidate")=="1") ? true : false;
			//trace("validate " + $autoValidate);
			
			//$attempt = 0;
			if(xmlData.Feedback){
				initializeFeedback(xmlData.Feedback);
			}
			
			if(xmlData.Coach != undefined){
				
				var c:String = xmlData.Coach.attribute("name");
				var xpos = Number(xmlData.Coach.attribute("x"));
				var ypos = Number(xmlData.Coach.attribute("y"));
				var ClassReference:Class = getDefinitionByName(c) as Class;
				$coachClip = new ClassReference();
				$coachClip.x = xpos;
				$coachClip.y = ypos;
				
				this.addChild($coachClip);
			}
			
			asmtSSG.addEventListener(ButtonEvent.SELECT, onSlectHandler);
			asmtSSG.initialize(xmlData);
			$hasInitialised = true;
		}
		
		
		
		internal function initializeFeedback(xmlData:XMLList):void
		{
			// What you need to do here?!
		}
		
		public function Close(){
			$isopen = false;
			$cancelCleanUp = false;
			TweenLite.to(this, .5,$transition.Close);
		}
		
		public function Show(){
			this.visible = true;
			$state = true;
			$isopen = true;
			$cancelCleanUp = false;
			TweenLite.to(this, .5,$transition.Show);
		}

		public function setState(blnState:Boolean):void
		{
			$state = blnState;
			if(!blnState && $isopen){
				Close();
			}
		}
		
		private function onTimerCompleteHandler(e:TimerEvent):void
		{
			Close();
		}
		
		
		private function onCloseCompleHandler(){
			
			if($hasInitialised && !$cancelCleanUp){
				if($coachClip != null){
					this.removeChild($coachClip);
				}
				asmtSSG.clean();
				$hasInitialised = false;
			}
			this.visible = false;
			
			if($state){
				dispatchEvent(new As3FActivityEvent(As3FActivityEvent.CLOSE_COMPLETE));
			}
		}
	}
}