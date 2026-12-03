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
	import com.convergys.v3.controls.As3FButton
	import com.convergys.v3.controls.ButtonIcon;
	import com.convergys.v3.events.ButtonEvent;
	import flash.geom.Rectangle;
	
	
	public class AS3FDragButton extends As3FButton {
		
		private var $bounds:Rectangle = null;
		private var $lockCenter:Boolean = false;
		
		
		public function set Bounds(value:Rectangle):void{ $bounds = value; }
		public function set LockCenter(value:Boolean):void{ $lockCenter = value; }
		public function get Icon():ButtonIcon{ return this["$Icon"]};
		
		function AS3FDragButton(){
			// com.convergys.v3.controls.AS3FDragButton
			this.addEventListener(MouseEvent.MOUSE_DOWN,onMouseDownHandler);
			this.addEventListener(MouseEvent.MOUSE_UP,onMouseUpHandler);
			this.addEventListener(MouseEvent.RELEASE_OUTSIDE , onMouseUpHandler);
			
			//this.addEventListener(MouseEvent.M,onMouseUpHandler);
		}
		
		
		protected function onMouseDownHandler(evt:MouseEvent):void
		{
			if(!this.buttonMode){
				return;
			}
			
			this.startDrag($lockCenter,$bounds);
			this.gotoAndStop("down");
			//setChildIndex(this,numChildren - 1);
			dispatchEvent(new ButtonEvent(ButtonEvent.DRAG_STRAT));
		}
		
		protected function onMouseUpHandler(evt:MouseEvent):void
		{
			if(!this.buttonMode){
				return;
			}
			
			this.stopDrag();
			this.gotoAndStop("normal");
			dispatchEvent(new ButtonEvent(ButtonEvent.DRAG_STOP));
		}
		
		override internal function onClick(evt:MouseEvent):void
		{
			//do nothing
		}
		
		
	}
}