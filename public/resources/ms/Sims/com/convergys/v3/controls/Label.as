/**
*  VERSION: 1.0
*  AUTHOR : AJO K JOSE <> ajo.jose@gmail.com
*  DATE: 31-07-2013
* <b>Copyright 2013, Ajo K Jose. All rights reserved.</b> 
**/

package com.convergys.v3.controls {
	import flash.display.MovieClip;
	import flash.text.TextField;
	import flash.text.TextFieldAutoSize;
	
	//com.convergys.v3.controls.Label
	public class Label extends MovieClip {
		
		private var txtLabel:TextField;
		// 
		protected function set LabelField(value:TextField):void{txtLabel = value;}
		protected function get LabelField():TextField{ return txtLabel;}
		public function set Text(value:String){LabelField.htmlText = value ; LabelField.wordWrap = true; LabelField.autoSize = TextFieldAutoSize.LEFT;}
		public function get Text():String{return LabelField.text;}
		
		function Label(){
			if(Boolean(getChildByName("tf"))){
			   LabelField = getChildByName("tf") as TextField;
			 }
		}
	}
}