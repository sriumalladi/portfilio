package com.convergys.v3.activity.assessment {
	
	import flash.display.MovieClip;
	import flash.events.Event;
	import flash.events.MouseEvent;
	
	import com.convergys.v3.activity.assessment.MultiSelectGroup;
	import com.convergys.v3.activity.assessment.FeedBack;

	import com.greensock.*;
	import com.greensock.easing.*;
	
	public class MultiSelectPopup extends MovieClip
	{
		private var fbkAction = null;
		private var $state:Boolean;
		private var $hasInitialised:Boolean;
		private var $isopen:Boolean;
		
		//Events
		public static var CLOSE_COMPLETE:String = "onClose_Complete";
		public static var SELECT:String = "onSelect";
		public static var SUBMIT:String = "onSubmit";
		
		public function get IsCorrect():Boolean{return asmtMSG.IsCorrect;}
		public function get SelectedIndex():Array {return asmtMSG.SelectedIndex }
		
		function MultiSelectPopup(){
			asmtFBK.y = (asmtBg.height /2) - (asmtFBK.height/2);
			asmtFBK.x = asmtBg.x + 50;
			asmtFBK.CloseX = asmtFBK.x;
			asmtFBK.OpenX = 518;
			this.visible = false;
			this.stop();
			$state = false;
			$isopen = false;
			$hasInitialised = false;
			btnSubmit.buttonMode = true;
			btnSubmit.addEventListener(MouseEvent.CLICK , onClick);
			btnSubmit.addEventListener(MouseEvent.MOUSE_OVER,onMouseOver);
			btnSubmit.addEventListener(MouseEvent.MOUSE_OUT,onMouseOut);
		}
		
		public function initialize(xmlData:XML):void
		{
			asmtFBK.initialize(xmlData.Feedback);
			asmtFBK.addEventListener(FeedBack.TRYAGAIN, onTryAgainHandler);
			asmtFBK.addEventListener(FeedBack.NEXT, onNextHandler);
			asmtFBK.addEventListener(FeedBack.CLOSE_COMPLETE, onfeedbackCloseHandler);
			asmtMSG.addEventListener(MultiSelectGroup.SELECT, onSlectHandler);
			
			asmtMSG.initialize(xmlData);
			btnSubmit.buttonMode = false;
			btnSubmit.gotoAndStop("disabled");
			//this.scaleX = this.scaleY = 0;
			$hasInitialised = true;
		}
		
		public function Close(){
			$isopen = false;
			TweenLite.to(this, .5, {y:680, ease:Back.easeIn, onComplete:onCloseCompleHandler});
		}
		
		public function goto(step:int){
			this.visible = true;
			$state = true;
			$isopen = true;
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
			//asmtMSG
			var t:MultiSelectGroup = evt.target as MultiSelectGroup;
			//t.setState(false);
			dispatchEvent(new Event("onSelect"));
			
			if(t.SelectedIndex.length > 0){
				btnSubmit.buttonMode = true;
				btnSubmit.gotoAndStop("normal");
			}else{
				btnSubmit.buttonMode = false;
				btnSubmit.gotoAndStop("disabled");
			}
			
		}

		private function onTryAgainHandler(evt:Event){
			fbkAction = FeedBack.TRYAGAIN;
			
		}

		private function onNextHandler(evt:Event){
			fbkAction = FeedBack.NEXT;
			
		}

		private function onfeedbackCloseHandler(evt:Event){
			if(fbkAction == FeedBack.NEXT){
				Close();
			}else{
				asmtMSG.setState(true);
			}
			fbkAction = null;
		}
		
		private function onCloseCompleHandler(){
			
			if($hasInitialised){
				asmtMSG.clean();
				$hasInitialised = false;
			}
			if($state){
				dispatchEvent(new Event("onClose_Complete"));
			}
		}
		
		private function onClick(evt:MouseEvent):void
		{
			var t:MovieClip = evt.target as MovieClip;
			if(!t.buttonMode){
				return;
			}
			t.gotoAndStop("down");
			t.buttonMode = false
			t.gotoAndStop("disabled");
			asmtMSG.setState(false);
			dispatchEvent(new Event("onSubmit"));
			asmtFBK.setFeedback(asmtMSG.IsCorrect);
			asmtFBK.Show();
		}
		
		private function onMouseOver(evt:MouseEvent):void
		{
			var t:MovieClip = evt.target as MovieClip;
			if(!t.buttonMode){
				return;
			}
			t.gotoAndStop("over");
		}
		
		private function onMouseOut(evt:MouseEvent):void
		{
			var t:MovieClip = evt.target as MovieClip;
			if(!t.buttonMode){
				return;
			}
			t.gotoAndStop("normal");
		}
	}
}