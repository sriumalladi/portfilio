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
	
	public class InstructionPanel extends MovieClip {

		protected function get InstructionField():TextField {return this.$tf;}
		
		
		private var id:int;
		
		public function set Text(value:String){InstructionField.htmlText = value ; InstructionField.wordWrap = true; InstructionField.autoSize = TextFieldAutoSize.LEFT;}
		public function get Text():String{return InstructionField.text;}
		
		
		function InstructionPanel(){
			//com.convergys.v3.controls.InstructionPanel
			this.visible = false;
			Text = "";
		}
		
		public function setState(blnState:Boolean):void
		{

		}
		
		public function setInstruction(pText:String):void
		{
			Text = pText;
			this.visible = true;
		}
		
		public function clearInstruction():void
		{
			Text = "";
			this.visible = false;
		}

		
	}
}