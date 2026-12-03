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
	import com.convergys.v3.controls.As3FButton;
	import com.convergys.v3.controls.PopupClip;
	import com.greensock.*;

	
	public class MessageBox extends PopupClip {
		
		

		//public function set Text(value:String){txtLabel.htmlText = value ; txtLabel.wordWrap = true; txtLabel.autoSize = TextFieldAutoSize.LEFT;}
		public static const CLOSE_COMPLETE:String = "onClose_Complete";
		public function set Lable(value:String){btnOK.Text = value;}
		public function set ShowButton(value:Boolean){btnOK.visible = value; btnOK.buttonMode = value; };
		
		function MessageBox(){
			this.visible = false;
			btnOK.addEventListener(As3FButton.CLICK ,onClick);
			//txtLabel = this.tf;
		}
		
		
		private function onClick(evt:Event):void
		{
			Close();
		}
	}
}