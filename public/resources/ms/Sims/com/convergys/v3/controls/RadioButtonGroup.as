/**
*  VERSION: 1.0
*  AUTHOR : AJO K JOSE <> ajo.jose@gmail.com
*  DATE: 31-07-2013
* <b>Copyright 2013, Ajo K Jose. All rights reserved.</b> 
**/
package com.convergys.v3.controls {
	
	import com.convergys.v3.controls.RadioButton;
	import flash.events.Event;
	import flash.events.EventDispatcher;
	
	public class RadioButtonGroup extends EventDispatcher {

		private var $ButtonList:Array = new Array();
		private var $Selected:RadioButton = null;
		private var $SelectedIndex:Number = -1;
		
		//Events
		public static var SELECT:String = "onSelect";
		
		public function RadioButtonGroup() {
			// constructor code
		}
		
		
		public function get SelectedItem():RadioButton {return $Selected; }
		public function get SelectedIndex():Number {return $SelectedIndex; }
		public function get ButtonList():Array {return $ButtonList; }
		
		public function addButton(btn:RadioButton){
			$ButtonList.push(btn);
			btn.addEventListener(RadioButton.SELECT , onSelectOption);
		}
		
		public function setState(blnState:Boolean):void
		{
			for(var i=0; i< $ButtonList.length ;i++ ){
				$ButtonList[i].setState(blnState);
			}
		}
		
		public function clean():void
		{
			$ButtonList = new Array();
		}
		
		private function onSelectOption(evt:Event){
			for(var i=0; i< $ButtonList.length ;i++ ){
				if( evt.target != $ButtonList[i]){
					$ButtonList[i].Checked = false;
				}else{
					$SelectedIndex = i;
				}
			}
			
			$Selected = evt.target as RadioButton;
			dispatchEvent(new Event("onSelect"));
		}
	}
	
}
