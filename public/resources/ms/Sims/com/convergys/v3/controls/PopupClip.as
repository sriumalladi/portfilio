/**
*  VERSION: 1.0
*  AUTHOR : AJO K JOSE <> ajo.jose@gmail.com
*  DATE: 31-07-2013
* <b>Copyright 2013, Ajo K Jose. All rights reserved.</b> 
**/
package com.convergys.v3.controls {
	
	import flash.display.MovieClip;
	import flash.events.Event;
	import flash.text.TextFieldAutoSize;	
	import com.greensock.*;
	import flash.text.TextField;

	public class PopupClip extends MovieClip {
		
		internal var txtLabel:TextField;
		internal var $transition:Object = new Object();
		
		public function set Text(value:String){txtLabel.htmlText = value ; txtLabel.wordWrap = true; txtLabel.autoSize = TextFieldAutoSize.LEFT;}
		public function set Transition(value:Object){ $transition = value };
		public function set CloseTransition(value:Object){ value.onComplete = onCloseCompleHandler; $transition.Close = value;};
		public function set ShowTransition(value:Object){ $transition.Show = value;};
		
		function PopupClip(){
			this.visible = false;
			createContentField();
			setDefaultTransition();
		}
		
		public function Show():void
		{
			if(! this.visible){
				this.visible = true;
			}
			if($transition.Show.scaleX && this.scaleX > 0){
				this.scaleX = this.scaleY = 0;
			}
			TweenLite.to(this, 0.5, $transition.Show);
		}
		
		public function Close():void
		{
			TweenLite.to(this, .5,$transition.Close);
		}
		
		
		internal function setDefaultTransition():void
		{
			var Close:Object = new Object();
			Close.scaleX = 0
			Close.scaleY = 0
			Close.onComplete = onCloseCompleHandler
			
			var Show:Object = new Object();
			Show.scaleX = 1;
			Show.scaleY = 1;
			
			$transition.Close = Close;
			$transition.Show = Show;
		}
		
		internal function onCloseCompleHandler(){
			this.visible = false;
			dispatchEvent(new Event("onClose_Complete"));
		}
		
		internal function createContentField():void
		{
			if(Boolean(getChildByName("tf"))){
			   txtLabel = getChildByName("tf") as TextField;
			 }
		}
	}
}