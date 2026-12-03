/**
*  VERSION: 1.0
*  AUTHOR : AJO K JOSE <> ajo.jose@gmail.com
*  DATE: 31-07-2013
* <b>Copyright 2013, Ajo K Jose. All rights reserved.</b> 
**/

package com.convergys.v3.controls  {
	import flash.display.MovieClip;
	import flash.text.TextField;
	import flash.text.TextFieldAutoSize;
	
	import com.convergys.v3.events.As3FActivityEvent;
	
	import com.greensock.*;
	import com.greensock.easing.*;
	
	
	//com.convergys.v3.controls.MessagePanel
	public class MessagePanel extends MovieClip
	{
		protected var txtLabel:TextField;
		protected var $transition:Object = new Object();
		//txtLabel.wordWrap = true; txtLabel.autoSize = TextFieldAutoSize.LEFT
		public function set Text(value:String){txtLabel.wordWrap = true; txtLabel.htmlText = value ; ;}
		public function set Transition(value:Object){ $transition = value };
		public function set CloseTransition(value:Object){ value.onComplete = onCloseCompleHandler; $transition.Close = value;};
		public function set ShowTransition(value:Object){ value.onComplete = onShowCompleHandler; $transition.Show = value;};
		
		/**
		 * <b>Copyright 2013, Ajo K Jose. All rights reserved.</b> 
		 * 
		 * @author Ajo K Jose, ajo.jose@gmail.com 
		 */
		public function MessagePanel() {
			this.visible = false;
			createContentField();
			setDefaultTransition();
		}
		
		public function show():void{
			
			if(this.scaleY > 0){
				this.scaleY = 0;
			}
			txtLabel.visible = true;
			
			if(! this.visible){
				this.visible = true;
			}

			TweenLite.to(this, 0.5, $transition.Show);
		}
		
		public function close():void
		{
			txtLabel.visible = false;
			dispatchEvent(new As3FActivityEvent(As3FActivityEvent.CLOSE_START));
			TweenLite.to(this, .5,$transition.Close);
		}
		
		protected function setDefaultTransition():void
		{
			var Close:Object = new Object();
			Close.scaleX = 1
			Close.scaleY = 0
			Close.onComplete = onCloseCompleHandler
			
			var Show:Object = new Object();
			Show.scaleX = 1;
			Show.scaleY = 1;
			Show.onComplete = onShowCompleHandler;
			
			$transition.Close = Close;
			$transition.Show = Show;
		}
		
		protected function onShowCompleHandler(){
			//this.visible = false;
			//dispatchEvent(new As3FActivityEvent(As3FActivityEvent.CLOSE_COMPLETE));
			sb.update();
		}
		
		protected function onCloseCompleHandler(){
			this.visible = false;
			dispatchEvent(new As3FActivityEvent(As3FActivityEvent.CLOSE_COMPLETE));
		}
		
		protected function createContentField():void
		{
			if(Boolean(getChildByName("tf"))){
			   txtLabel = getChildByName("tf") as TextField;
			 }
		}
		
	}
	
}