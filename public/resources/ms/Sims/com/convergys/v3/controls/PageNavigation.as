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
	
	public class PageNavigation extends MovieClip {
		
		
		protected function get NextButton():As3FButton{return this.$btnNext; }
		protected function get BackButton():As3FButton{return this.$btnBack; }
		protected function get PageIndicator():TextField {return this.$tf;}

		
		
		//private var id:int;
		
		//public function set ID(value:int){id=value;}
		//public function get ID():int{return id;}
		public function set Text(value:String){PageIndicator.htmlText = value ; PageIndicator.wordWrap = true; PageIndicator.autoSize = TextFieldAutoSize.LEFT;}
		public function get Text():String{return PageIndicator.text;}
		
		
		function PageNavigation(){
			//com.convergys.v3.controls.PageNavigation
			NextButton.setState(false);
			BackButton.setState(false);
			Text = "00/00";
		}
		
		public function setState(blnState:Boolean):void
		{
			//this.buttonMode = blnState
			//if(!blnState){
				//this.gotoAndStop("disabled");
			//}else{
				//this.gotoAndStop("normal");
			//}
		}
		
		internal function createButtonLable():void
		{
			//if(Boolean(getChildByName("tf"))){
			//   txtLabel = getChildByName("tf") as TextField;
			// }
		}
		
		internal function onClick(evt:MouseEvent):void
		{
			if(!this.buttonMode){
				return;
			}
			this.gotoAndStop("down");
			dispatchEvent(new ButtonEvent(ButtonEvent.CLICK));
		}
		
		
	}
}