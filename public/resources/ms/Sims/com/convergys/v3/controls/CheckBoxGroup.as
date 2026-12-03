/**
*  VERSION: 1.0
*  AUTHOR : AJO K JOSE <> ajo.jose@gmail.com
*  DATE: 31-07-2013
* <b>Copyright 2013, Ajo K Jose. All rights reserved.</b> 
**/
package com.convergys.v3.controls {
	
	import com.convergys.v3.controls.CheckBox;
	import flash.events.Event;
	import flash.events.EventDispatcher;
	
	public class CheckBoxGroup extends EventDispatcher {

		private var $ButtonList:Array = new Array();

		private var $SelectedIndexs:Array = null;
		
		//Events
		public static var SELECT:String = "onSelect";
		
		public function CheckBoxGroup() {
			// constructor code
		}
		
		
		public function get SelectedItem():Array {return getSelected("ITEM"); }
		public function get SelectedIndex():Array {return getSelected("INDEX"); }
		public function get ButtonList():Array {return $ButtonList; }
		
		public function addButton(btn:CheckBox){
			$ButtonList.push(btn);
			btn.addEventListener(CheckBox.SELECT , onSelectOption);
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
		
		public function reset():void
		{
			for(var i=0; i< $ButtonList.length ;i++ ){
				$ButtonList[i].Checked = false;
			}
		}
		
		private function onSelectOption(evt:Event){
			dispatchEvent(new Event("onSelect"));
		}
		
		private function getSelected(flag:String):Array{
			var tmp:Array = new Array();
			for(var i=0; i< $ButtonList.length ;i++ ){
				if($ButtonList[i].Checked){
					if(flag == "ITEM"){
						tmp.push( $ButtonList[i]);
					}else{
						tmp.push(i);
					}
				}
			}
			
			return tmp;
		}
	}
	
}
