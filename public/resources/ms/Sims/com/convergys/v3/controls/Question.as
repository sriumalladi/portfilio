/**
*  VERSION: 1.0
*  AUTHOR : AJO K JOSE <> ajo.jose@gmail.com
*  DATE: 31-07-2013
* <b>Copyright 2013, Ajo K Jose. All rights reserved.</b> 
**/
package com.convergys.v3.controls {
	
	import flash.display.MovieClip;
	import flash.text.TextFieldAutoSize
	import flash.text.TextFormat;
	
	
	public class Question extends MovieClip {
		
		private var $Text:String = "";
		//private var 
		
		public function set Text(value:String){
			//this.txtLabel.html = true;
			//this.txtLabel.wordWrap = "left";
			this.txtLabel.htmlText = value;
			this.txtLabel.wordWrap = true;
			this.txtLabel.autoSize = TextFieldAutoSize.LEFT;
			
		}
		
		public function get Text():String{ return this.txtLabel.text;}
		
		public function reSize(w:int , h:int):void
		{
			this.txtLabel.width = w;
			this.txtLabel.height = h;
		}
		
		public function getTextFormat():TextFormat
		{
			return this.txtLabel.defaultTextFormat;
		}
		
		public function setDefaultTextFormat(tf:TextFormat):void
		{
			this.txtLabel.defaultTextFormat = tf;
			trace("Aplying the defaultformat..");
		}
		
		public function setTextFormat(tf:TextFormat):void
		{
			this.txtLabel.setTextFormat(tf);
			trace("Aplying the format..");
		}
		
		public function Question() {
			// constructor code
		}
		
		
	}
	
}
