package com.convergys.v3.activity.assessment {
	
	import flash.display.MovieClip;
	import flash.events.Event;
	import com.convergys.v3.activity.assessment.SingleSelectGroup;
	import com.convergys.v3.activity.assessment.FeedBack;

	import com.greensock.*;
	import com.greensock.easing.*;
	
	public class SingleSelectPopup extends MovieClip
	{
		private var fbkAction = null;
		private var $state:Boolean;
		private var $hasInitialised:Boolean;
		private var $isopen:Boolean;
		private var $cancelCleanUp:Boolean = false;
		private var $attempt:Number = 0;
		
		//
		internal var asmtFBK:FeedBack;
		//Events
		public static var CLOSE_COMPLETE:String = "onClose_Complete";
		public static var SELECT:String = "onSelect";
		public static const COMPLETE:String = "onComplete";
		
		
		public function get IsCorrect():Boolean{return asmtSSG.IsCorrect;}
		public function get SelectedIndex():Number {return asmtSSG.SelectedIndex }
		public function get Score():Number { 
			trace("$attempt" + $attempt);
			if($attempt > 2){
				return 0;
			}
			return (asmtSSG.IsCorrect)? 1:0; 
		}
		
		function SingleSelectPopup(){
			if(asmtFBK != null){
				asmtFBK.y = (asmtBg.height /2) - (asmtFBK.height/2);
				asmtFBK.x = asmtBg.x + 50;
				asmtFBK.CloseX = asmtFBK.x;
				asmtFBK.OpenX = 518;
			}
			
			this.visible = false;
			this.stop();
			$state = false;
			$isopen = false;
			$hasInitialised = false;
		}
		
		public function initialize(xmlData:XML):void
		{
			trace("$hasInitialised" + $hasInitialised +" $State" + $state);
			if($hasInitialised){
				$hasInitialised = false;
				$cancelCleanUp = true;
				asmtSSG.clean();
			}
			
			$attempt = 0;
			if(xmlData.Feedback){
				if(asmtFBK == null){
					asmtFBK = this["asmtFBK1"];
				}
				
				asmtFBK.initialize(xmlData.Feedback);
				asmtFBK.addEventListener(FeedBack.TRYAGAIN, onTryAgainHandler);
				asmtFBK.addEventListener(FeedBack.NEXT, onNextHandler);
				asmtFBK.addEventListener(FeedBack.CLOSE_COMPLETE, onfeedbackCloseHandler);
				asmtSSG.addEventListener(SingleSelectGroup.SELECT, onSlectHandler);
				asmtSSG.initialize(xmlData);
			}
			//this.scaleX = this.scaleY = 0;
			$hasInitialised = true;
		}
		
		public function Close(){
			$isopen = false;
			$cancelCleanUp = false;
			TweenLite.to(this, .5, {y:680, ease:Back.easeIn, onComplete:onCloseCompleHandler});
		}
		
		public function goto(step:int){
			this.visible = true;
			$state = true;
			$isopen = true;
			$cancelCleanUp = false;
			TweenLite.to(this, .5, {y:230, ease:Back.easeOut});
		}
		
		public function setState(blnState:Boolean):void
		{
			$state = blnState;
			if(!blnState && $isopen){
				Close();
			}
		}
		
		private function onSlectHandler(evt:Event){
			//asmtSSG
			var t:SingleSelectGroup = evt.target as SingleSelectGroup;
			t.setState(false);
			$attempt += 1;
			dispatchEvent(new Event("onSelect"));
			asmtFBK.setFeedback(t.IsCorrect);
			asmtFBK.Show();
		}

		private function onTryAgainHandler(evt:Event){
			fbkAction = FeedBack.TRYAGAIN;
			
		}

		private function onNextHandler(evt:Event){
			fbkAction = FeedBack.NEXT;
			
		}

		private function onfeedbackCloseHandler(evt:Event){
			if(fbkAction == FeedBack.NEXT){
				dispatchEvent(new Event("onComplete"));
				Close();
			}else{
				asmtSSG.setState(true);
			}
			fbkAction = null;
		}
		
		private function onCloseCompleHandler(){
			
			if($hasInitialised && !$cancelCleanUp){
				asmtSSG.clean();
				$hasInitialised = false;
			}
			if($state){
				dispatchEvent(new Event("onClose_Complete"));
			}
		}
	}
}