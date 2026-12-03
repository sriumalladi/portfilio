/**
*  VERSION: 1.0
*  AUTHOR : AJO K JOSE <> ajo.jose@gmail.com
*  DATE: 31-07-2013
* <b>Copyright 2013, Ajo K Jose. All rights reserved.</b> 
**/
package com.convergys.v3.controls {
	
	import flash.display.MovieClip;
	
	public class ButtonIcon extends MovieClip {
		//Events
		public static const CORRECT:String = "correct";
		public static const INCORRECT:String = "incorrect";
		public static const NORMAL:String = "normal";
		
		public function showState(blnState:String):void
		{
			this.gotoAndStop(blnState);
		}
		
	}
}