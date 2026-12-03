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
	import flash.text.TextFieldAutoSize
	
	
	public class RadioButton extends MovieClip {
		
		private var $Checked:Boolean = false;
		//private var $Text:String = "";
		
		//Events
		public static var SELECT:String = "onSelect";
		
		
		public function get Checked():Boolean{ return $Checked; }
		public function set Checked(value:Boolean){$Checked = value ; updateState(); }
		public function set Text(value:String){txtLabel.htmlText = value ; txtLabel.wordWrap = true; txtLabel.autoSize = TextFieldAutoSize.LEFT; }
		public function get Text():String{return txtLabel.text;}
								 
		public function RadioButton() {
			// constructor code
			this.buttonMode = true;
			//this.addEventListener(MouseEvent.MOUSE_OVER, onMouseOver);
			this.addEventListener(MouseEvent.CLICK , onClick);
		}
		
		public function setState(blnState:Boolean):void
		{
			this.buttonMode = blnState
			this.enabled = blnState;
			
	
			if(!blnState){
				if(Checked){
					this.gotoAndStop("disableSelected");
				}else{
					this.gotoAndStop("disabled");
				}
			}else{
				updateState();
			}
		}
		
		private function onMouseOver(evt:MouseEvent):void
		{
			
			
		}
		
		private function onClick(evt:MouseEvent):void
		{
			if(! this.buttonMode){
				return;
			}
			this.Checked = true;
			dispatchEvent(new Event("onSelect"));
		}
		
		private function updateState():void{
			if(Checked){
				this.gotoAndStop("selected");
			}else{
				this.gotoAndStop("normal");
			}
		}

	}
}
