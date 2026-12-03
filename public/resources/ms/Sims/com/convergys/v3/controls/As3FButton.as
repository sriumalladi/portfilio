/**
*  VERSION: 1.0
*  AUTHOR : AJO K JOSE <> ajo.jose@gmail.com
*  DATE: 31-07-2013
* <b>Copyright 2013, Ajo K Jose. All rights reserved.</b> 
**/
package com.convergys.v3.controls {
	
	import flash.display.MovieClip;
	import flash.events.MouseEvent;
	import flash.events.Event;
	import flash.text.TextField;
	import flash.text.TextFieldAutoSize;	
	import com.convergys.v3.events.ButtonEvent;
	
	public class As3FButton extends MovieClip {
		
		//Events
		public static const CLICK:String = "onClick";
		public static const ROLLOVER:String = "onRollOver";
		public static const ROLLOUT:String = "onRollOut";
		//
		internal var txtLabel:TextField;
		
		
		private var id:int;
		
		public function set ID(value:int){id=value;}
		public function get ID():int{return id;}
		public function set Text(value:String){txtLabel.htmlText = value ; txtLabel.wordWrap = true; txtLabel.autoSize = TextFieldAutoSize.LEFT;}
		public function get Text():String{return txtLabel.text;}
		
		
		function As3FButton(){
			this.buttonMode = true;
			this.doubleClickEnabled=true; 
			this.addEventListener(MouseEvent.CLICK , onClick);
			this.addEventListener(MouseEvent.MOUSE_OVER,onMouseOver);
			this.addEventListener(MouseEvent.MOUSE_OUT,onMouseOut);
			this.addEventListener(MouseEvent.DOUBLE_CLICK,onDoubleClick);
			createButtonLable();
			//trace("txtLabel" + txtLabel);
			
		}
		
		public function setState(blnState:Boolean):void
		{
			this.buttonMode = blnState
			if(!blnState){
				this.gotoAndStop("disabled");
			}else{
				this.gotoAndStop("normal");
			}
		}
		
		internal function createButtonLable():void
		{
			if(Boolean(getChildByName("tf"))){
			   txtLabel = getChildByName("tf") as TextField;
			 }
		}
		
		internal function onClick(evt:MouseEvent):void
		{
			if(!this.buttonMode){
				return;
			}
			this.gotoAndStop("down");
			dispatchEvent(new ButtonEvent(ButtonEvent.CLICK));
		}
		
		protected function onDoubleClick(evt:MouseEvent):void
		{
			if(!this.buttonMode){
				return;
			}
			this.gotoAndStop("down");
			dispatchEvent(new ButtonEvent(ButtonEvent.DOUBLE_CLICK));
		}
		
		internal function onMouseOver(evt:MouseEvent):void
		{
			if(!this.buttonMode){
				return;
			}
			this.gotoAndStop("over");
			dispatchEvent(new ButtonEvent(ButtonEvent.ROLLOVER));
		}
		
		internal function onMouseOut(evt:MouseEvent):void
		{
			if(!this.buttonMode){
				return;
			}
			this.gotoAndStop("normal");
			dispatchEvent(new ButtonEvent(ButtonEvent.ROLLOUT));
		}
		
		
	}
}