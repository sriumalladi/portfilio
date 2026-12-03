/**
*  VERSION: 1.0
*  AUTHOR : AJO K JOSE <> ajo.jose@gmail.com
*  DATE: 31-07-2013
* <b>Copyright 2013, Ajo K Jose. All rights reserved.</b> 
**/
package com.convergys.v3.controls {
	
	
	import com.convergys.v3.controls.SelectableButton
	
	
	public class RadioButton extends SelectableButton {
		
		//private var $Checked:Boolean = false;
		//private var $Text:String = "";
		
		//Events
		public static var SELECT:String = "onSelect";
		override public function get Icon():ButtonIcon{ return this["$RadioIcon"]};
		
		
		//public function get Checked():Boolean{ return $Checked; }
		//public function set Checked(value:Boolean){$Checked = value ; updateState(); }
		//public function set Text(value:String){txtLabel.htmlText = value ; txtLabel.wordWrap = true; txtLabel.autoSize = TextFieldAutoSize.LEFT; }
		//public function get Text():String{return txtLabel.text;}
								 
		public function RadioButton() {
			// constructor code
			//this.buttonMode = true;
			//this.addEventListener(MouseEvent.MOUSE_OVER, onMouseOver);
			//this.addEventListener(MouseEvent.CLICK , onClick);
		}
		
		override internal function createButtonLable():void
		{
			//if(this["txt"] != undefined || this["txt"] != null){
			//	txtLabel = this["txt"];
			//	return;
			//}
			
			if(Boolean(getChildByName("tfRadio"))){
			   txtLabel = getChildByName("tfRadio") as TextField;
			 }
		}
		
	}
}
