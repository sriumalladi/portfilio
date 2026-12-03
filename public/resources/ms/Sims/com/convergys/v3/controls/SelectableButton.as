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
	import com.convergys.v3.controls.As3FButton
	import com.convergys.v3.events.ButtonEvent;
	import com.convergys.v3.controls.ButtonIcon;
	
	public class SelectableButton extends As3FButton {
		
		//Events
		
		
		//As3FButton
		private var $Checked:Boolean = false;
		private var $Weightage:Number = 0;
		
		public function get Checked():Boolean{ return $Checked; }
		public function set Checked(value:Boolean){$Checked = value ; updateState(); }
		public function get Icon():ButtonIcon{ return this["$Icon"]};
		public function get Weightage():Number{return $Weightage;}
		public function set Weightage(value:Number):void{$Weightage = value;};
		
		function SelectableButton(){
			//super();
		}
		
		public function select():void
		{
			this.Checked = true;
			dispatchEvent(new ButtonEvent(ButtonEvent.SELECT));
			updateState();
		}
		
		override public function setState(blnState:Boolean):void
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
		
		override internal function createButtonLable():void
		{
			//if(this["txt"] != undefined || this["txt"] != null){
			//	txtLabel = this["txt"];
			//	return;
			//}
			
			if(Boolean(getChildByName("txt"))){
			   txtLabel = getChildByName("txt") as TextField;
			 }
		}
		
		override internal function onClick(evt:MouseEvent):void
		{
			if(! this.buttonMode){
				return;
			}
			
			select();
		}
		
		override internal function onMouseOver(evt:MouseEvent):void
		{
			if(! this.buttonMode || Checked){
				return;
			}
			this.gotoAndStop("over");
			dispatchEvent(new ButtonEvent(ButtonEvent.ROLLOVER));
		}
		
		override internal function onMouseOut(evt:MouseEvent):void
		{
			if(!this.buttonMode || Checked ){
				return;
			}
			this.gotoAndStop("normal");
			dispatchEvent(new ButtonEvent(ButtonEvent.ROLLOUT))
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