/**
*  VERSION: 1.0
*  AUTHOR : AJO K JOSE <> ajo.jose@gmail.com
*  DATE: 31-07-2013
* <b>Copyright 2013, Ajo K Jose. All rights reserved.</b> 
**/
package com.convergys.v3.controls {
	
	import flash.events.Event;
	import flash.events.EventDispatcher;
	
	import com.convergys.v3.events.ButtonEvent
	import com.convergys.v3.controls.SelectableButton
	
	public class ButtonGroup extends EventDispatcher {

		protected var $ButtonList:Array = new Array();
		protected var $Selected:SelectableButton = null;
		protected var $SelectedIndex:int  = -1;
		
		//Events
		public static var SELECT:String = "onSelect";
		
		public function ButtonGroup() {
			// constructor code
		}
		
		
		public function get SelectedItem():SelectableButton {return $Selected; }
		public function get SelectedIndex():int {return $SelectedIndex; }
		public function get ButtonList():Array {return $ButtonList; }
		
		public function addButton(btn:SelectableButton){
			$ButtonList.push(btn);
			btn.addEventListener(ButtonEvent.SELECT , onSelectOption);
		}
		
		public function removeButton(btn:SelectableButton){
			var btnLoc:Number = $ButtonList.indexOf(btn);
			if(btnLoc > -1){
				btn.removeEventListener(ButtonEvent.SELECT,onSelectOption);
				$ButtonList.splice(btnLoc,1);
			}
		}
		
		public function setState(blnState:Boolean):void
		{
			for(var i=0; i< $ButtonList.length ;i++ ){
				$ButtonList[i].setState(blnState);
			}
		}
		
		public function dispose():void
		{
			$ButtonList = new Array();
		}
		
		public function reset():void
		{
			for(var i=0; i< $ButtonList.length ;i++ ){
				$ButtonList[i].Checked = false;
			}
		}
		
		protected function onSelectOption(evt:ButtonEvent){
			for(var i=0; i< $ButtonList.length ;i++ ){
				if( evt.target != $ButtonList[i]){
					$ButtonList[i].Checked = false;
				}else{
					$SelectedIndex = i;
				}
			}
			
			$Selected = evt.target as SelectableButton;
			dispatchEvent(new ButtonEvent(ButtonEvent.SELECT));
		}
	}
	
}
