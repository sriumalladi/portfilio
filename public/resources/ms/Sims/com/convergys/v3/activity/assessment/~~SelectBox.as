package com.convergys.v3.activity.assessment {
	
	import flash.display.MovieClip;
	import flash.events.Event;
	import flash.utils.getDefinitionByName;
	import com.convergys.v3.controls.RadioButton;
	import com.convergys.v3.activity.assessment.SingleSelectGroup;
	import com.convergys.v3.events.ButtonEvent;
	import com.convergys.v3.events.As3FActivityEvent;
	import com.convergys.v3.controls.Question;
	import com.convergys.v3.activity.assessment.Interaction;
	import com.convergys.v3.controls.MessageBox;
	
	import flash.events.TimerEvent;
	import flash.utils.Timer;

	import com.greensock.*;
	import com.greensock.easing.*;
	
	public class SelectBox extends MovieClip
	{
		protected var $SelectType:String;
		protected var $SelectionClip:MovieClip;
		protected var $FeedbackList:XMLList;
		
		private var fbkAction = null;
		private var $state:Boolean;
		private var $hasInitialised:Boolean;
		private var $isopen:Boolean;
		private var $cancelCleanUp:Boolean = false;
		private var $attempt:Number = 0;
		
		
		internal var $transition:Object = new Object();
		private var $autoValidate:Boolean = false;
		private var $autoCloseDelay:Number = 3000;
		
		public function get IsCorrect():Boolean{return $SelectionClip.IsCorrect;}
		public function get Text():String {return $SelectionClip.Text;}
		public function get SelectedIndex():Number {return $SelectionClip.SelectedIndex }
		public function get QuestionField():Question{ return $SelectionClip.QuestionField;}
		public function get SelectedItem():RadioButton {return $SelectionClip.SelectedItem }
		public function get CloseDelay():Number {return $autoCloseDelay; }
		public function set CloseDelay(delay:Number):void { $autoCloseDelay = delay; }
		public function get InteractionData():Interaction{ return $SelectionClip.InteractionData;}
		//
		public function set CloseTransition(value:Object){ value.onComplete = onCloseCompleHandler; $transition.Close = value;};
		public function set ShowTransition(value:Object){ $transition.Show = value;};
		
		protected function get MessageBoxInstance():MovieClip{ return $MsgBox;}
		;//;
		
		protected var $coachClip:MovieClip = null;
		
		/*public function get Score():Number { 
			\\trace("$attempt" + $attempt);
			if($attempt > 2){
				return 0;
			}
			return ($SelectionClip.IsCorrect)? 1:0; 
		}*/
		
		function SelectBox(){
			
			this.visible = false;
			asmtSSG.visible = false;
			asmtMSG.visible = false;
			this.alpha = 0;
			this.stop();
			$state = false;
			$isopen = false;
			$hasInitialised = false;
			setDefaultTransition();
			//Submit button
			$btnSubmit.setState(false);
			$btnSubmit.addEventListener(ButtonEvent.CLICK , onSubmitHandler);
			MessageBoxInstance.addEventListener(MessageBox.CLOSE_COMPLETE, onMessageClosed);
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
		
		internal function onSelectHandler(evt:ButtonEvent){
			//$SelectionClip
			var t = evt.target ;
			
			$btnSubmit.setState(true);
			
			if($autoValidate){
				//t.setState(false);
				//t.validateSelection();
				//var timer:Timer = new Timer(CloseDelay,1);
				//timer.start();
				//timer.addEventListener(TimerEvent.TIMER_COMPLETE, onTimerCompleteHandler);
			}
			
			dispatchEvent(new ButtonEvent(ButtonEvent.SELECT));
		}
		
		
		public function initialize(xmlData:XML):void
		{
			//trace("$hasInitialised" + $hasInitialised +" $State" + $state);
			//$attempt = 0;
			$autoValidate = (xmlData.attribute("autoValidate")=="1") ? true : false;
			$SelectType = (xmlData.attribute("type")=="single") ? "SINGLE" : "MULTIPLE";
			var clip:String = ($SelectType == "SINGLE") ? "SingleSelectGroup01" : "MultiSelectGroup01";
			var SelectClassReference:Class = getDefinitionByName(clip) as Class;
			//trace("clip:" + clip 
			$SelectionClip = new SelectClassReference();
			$SelectionClip.x = 12;
			$SelectionClip.y = 12;
			//$SelectionClip.QuestionField.reSize(500,21);
			this.addChild($SelectionClip);
			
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
			
			
			
			$SelectionClip.addEventListener(ButtonEvent.SELECT, onSelectHandler);
			$SelectionClip.initialize(xmlData);
			$hasInitialised = true;
			
			$btnSubmit.setState(false);
			
			//if($SelectionClip.height + $SelectionClip.y > $btnSubmit.y ){
				$btnSubmit.y = $SelectionClip.height + $SelectionClip.y + 10;
			//}
		}
		
		public function setQuestionSize(Width:Number,Height:Number):void
		{
			
		}
		
		protected function initializeFeedback(xmlData:XMLList):void
		{
			// What you need to do here?!
			$FeedbackList = xmlData;
			//trace("$FeedbackList" + $FeedbackList.Tip.Text);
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
		
		private function onMessageClosed(evt:Event){
			Close();
		}
		
		private function onTimerCompleteHandler(e:TimerEvent):void
		{
			Close();
		}
		
		private function onSubmitHandler(evt:ButtonEvent):void
		{
			$btnSubmit.setState(false);
			$SelectionClip.setState(false);
			
			$SelectionClip.validateSelection();
			if($autoValidate){
				var timer:Timer = new Timer(CloseDelay,1);
				timer.start();
				timer.addEventListener(TimerEvent.TIMER_COMPLETE, onTimerCompleteHandler);
			
			}else{
				// Will show a feedback with close button
				MessageBoxInstance.Text = $FeedbackList.Tip.Text;
				MessageBoxInstance.Show();
			}
			
			dispatchEvent(new As3FActivityEvent(As3FActivityEvent.SUBMIT));
		}
		
		private function onCloseCompleHandler(){
			
			if($hasInitialised && !$cancelCleanUp){
				if($coachClip != null){
					trace("...... ...... ..... .....");
					this.removeChild($coachClip);
				}
				$SelectionClip.clean();
				this.removeChild($SelectionClip);
				$hasInitialised = false;
			}
			this.visible = false;
			
			if($state){
				dispatchEvent(new As3FActivityEvent(As3FActivityEvent.CLOSE_COMPLETE));
			}
		}
	}
}