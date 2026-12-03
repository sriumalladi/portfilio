package com.convergys.v3.activity.assessment {
	import flash.display.MovieClip;
	import flash.events.Event;
	import flash.events.MouseEvent;
	import flash.text.TextFieldAutoSize;
	
	import com.greensock.*;
	import com.greensock.easing.*;
	
	public class FeedBack extends MovieClip
	{
		
		private var openX:int;
		private var closeX:int;
		private var openY:int;
		private var closeY:int;
		private var fbkData:XMLList;
		private var tweenAngle:String ="x";
		
		//Events
		public static var TRYAGAIN:String = "onTryAgain";
		public static var NEXT:String = "onNext";
		public static var CLOSE_COMPLETE:String = "onClose_Complete";
		//
		
		
		public function set OpenX(value:int){openX = value;}
		public function set CloseX(value:int){closeX = value;}
		public function set OpenY(value:int){openY = value;}
		public function set CloseY(value:int){closeY = value;}
		public function set TweenAngle(value:String){tweenAngle = value;}
		public function set Text(value:String){txtLabel.htmlText = value ; txtLabel.wordWrap = true; txtLabel.autoSize = TextFieldAutoSize.LEFT;}
		
		function FeedBack(){
			btnNext.buttonMode = true;
			btnTry.buttonMode = true;
			// TRY
			btnTry.addEventListener(MouseEvent.CLICK , onClick);
			btnTry.addEventListener(MouseEvent.MOUSE_OVER,onMouseOver);
			btnTry.addEventListener(MouseEvent.MOUSE_OUT,onMouseOut);
			// NEXT
			btnNext.addEventListener(MouseEvent.CLICK , onClick);
			btnNext.addEventListener(MouseEvent.MOUSE_OVER,onMouseOver);
			btnNext.addEventListener(MouseEvent.MOUSE_OUT,onMouseOut);
		}
		
		public function initialize(xmlData:XMLList):void
		{
			this.x = closeX;
			btnNext.buttonMode = false;
			btnNext.visible = false;
			btnTry.buttonMode = false;
			btnTry.visible = false;
			fbkData = xmlData;
		}
		
		public function Show():void
		{
			if(tweenAngle == "x"){
				TweenLite.to(this, .75, {x:openX, ease:Back.easeOut});
			}else{
				TweenLite.to(this, .75, {y:openY, ease:Back.easeOut});
			}
		}
		
		public function Close():void
		{
			if(tweenAngle == "x"){
				TweenLite.to(this, .30, {x:closeX, ease:Back.easeIn, onComplete:onCloseCompleHandler});
			}else{
				TweenLite.to(this, .30, {y:closeY, ease:Back.easeIn, onComplete:onCloseCompleHandler});
			}
		}
		
		public function setFeedback(isCorrect:Boolean):void{
			Text = (isCorrect)? fbkData.Correct.Text : fbkData.Incorrect.Text;
			btnNext.buttonMode = isCorrect;
			btnNext.visible = isCorrect;
			btnTry.buttonMode = !isCorrect;
			btnTry.visible = !isCorrect;
		}
		
		public function setInCorrectFeedback(attempt:Number, fbkBtn:String){
			Text = fbkData.Incorrect.Attempt[attempt-1].Text;
			if(fbkBtn == "NEXT"){
				btnNext.visible = true;
				btnNext.buttonMode = true;
				btnTry.buttonMode = false;
				btnTry.visible = false;
			}else{
				btnNext.visible = false;
				btnNext.buttonMode = false;
				btnTry.buttonMode = true;
				btnTry.visible = true;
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
			Close();
			
			if(t.name == "btnNext"){
				dispatchEvent(new Event("onNext"));
			}else{
				dispatchEvent(new Event("onTryAgain"));
			}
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
		
		private function onCloseCompleHandler(){
			dispatchEvent(new Event("onClose_Complete"));
		}

	}
}