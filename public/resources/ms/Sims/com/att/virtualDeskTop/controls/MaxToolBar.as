
/**
*  VERSION: 1.0
*  AUTHOR : AJO K JOSE <> ajo.jose@gmail.com
*  DATE: 31-07-2013
* <b>Copyright 2013, Ajo K Jose. All rights reserved.</b> 
**/

package com.att.virtualDeskTop.controls{
	import flash.display.MovieClip;
	import flash.events.Event;
	import flash.events.KeyboardEvent;
	import flash.ui.Keyboard;
	import com.convergys.v3.controls.As3FButton;
	import com.convergys.v3.events.ButtonEvent;
	import com.convergys.v3.events.As3FActivityEvent;
	import com.att.virtualDeskTop.controls.MaxDropDownMenu;
	
	public class MaxToolBar extends MovieClip
	{
		
		private var dropDownMap:Array = new Array(false,true,true,true);
		private var fileIDs:Array ;//= new Array(,,new Array(2,0));
		private var fileTitles:Array;
		
		
		function MaxToolBar(){
			//com.att.virtualDeskTop.controls.MaxToolBar
			fileIDs = new Array();
			
			fileIDs[0] = new Array(3,8,9);
			fileIDs[1] = new Array(1,4,5,6,7,10);
			fileIDs[2] = new Array();
			fileIDs[2][0] = 2;
			
			fileTitles = new Array();
			fileTitles[0] = new Array("BOCRIS" ,"Repair – POTS","RNS" );
			fileTitles[1] = new Array(" CC Tool" ,"CPE Enabler","DSL Usage Tool","RTM Notes","SOEG","FastAccess" );
			fileTitles[2] = new Array();
			fileTitles[2][0] = "CRT";
			
			this.visible = false;
			addEventListener(Event.ADDED_TO_STAGE,onAddedToStage);
		}
		
		public function initialize():void{
			
			for(var i=0; i<dropDownMap.length;i++){
				var btn:As3FButton = this["btnMenu" + i] as As3FButton;
				btn.ID = i;
				btn.addEventListener(ButtonEvent.CLICK, onBtnHandler);
			}
			
			for(var j=1; j<=3; j++){
				var menu:MaxDropDownMenu = this["mxMenu" + j] as MaxDropDownMenu;
				menu.ID = (j-1);
				menu.ItemCount = fileIDs[(j-1)].length;
				menu.initialize();
				menu.addEventListener(ButtonEvent.CLICK, onMenuClickHandler);
				
			}
			this.visible = true;
			stage.addEventListener(KeyboardEvent.KEY_DOWN,onKeyDownHandler);
		}
		
		protected function onKeyDownHandler(evt:KeyboardEvent):void{
			var key:uint = evt.keyCode;
			switch(key){
				case Keyboard.A :
					dispatchEvent(new As3FActivityEvent(As3FActivityEvent.PAGE_REQUEST, {pageID: 12 , text:"Siebel"}));
					break;
				case Keyboard.B :
					dispatchEvent(new As3FActivityEvent(As3FActivityEvent.PAGE_REQUEST, {pageID: 9 , text:"RNS"}));
					break;
				case Keyboard.C :
					dispatchEvent(new As3FActivityEvent(As3FActivityEvent.PAGE_REQUEST, {pageID: 1 , text:"BOCRIS"}));
					break;
				case Keyboard.D :
					dispatchEvent(new As3FActivityEvent(As3FActivityEvent.PAGE_REQUEST, {pageID: 10 , text:"FastAccess"}));
					break;
				case Keyboard.G :
					dispatchEvent(new As3FActivityEvent(As3FActivityEvent.PAGE_REQUEST, {pageID: 11 , text:"BAV"}));
					break;
			}
			
		}
		
		protected function onAddedToStage(evt:Event):void
		{
			trace("MaxToolbar Added To Stage");
			removeEventListener( Event.ADDED_TO_STAGE,onAddedToStage );
			
		}
		
		
		
		private function closeOtherDL(id:Number){
			for(var j=1; j<=3; j++){
				var menu:MaxDropDownMenu = this["mxMenu" + j] as MaxDropDownMenu;
				if(id != j){
					menu.close();
				}
			}
		}
		
		private function onMenuClickHandler(evt:ButtonEvent){
			var fID:Number = fileIDs[evt.params.ID][evt.params.SelectedIndex];
			var txt:String = fileTitles[evt.params.ID][evt.params.SelectedIndex];
			dispatchEvent(new As3FActivityEvent(As3FActivityEvent.PAGE_REQUEST, {pageID: fID , text:txt}));
		}
		
		private function onBtnHandler(evt:ButtonEvent):void
		{

			var btn:As3FButton = evt.target as As3FButton;
			closeOtherDL(btn.ID);
			
			if(dropDownMap[btn.ID]){
				var menu:MaxDropDownMenu = this["mxMenu" + btn.ID] as MaxDropDownMenu;
				if(! menu.isOpen){
					menu.show();
				}else{
					menu.close();
				}
			}else{
				dispatchEvent(new As3FActivityEvent(As3FActivityEvent.PAGE_REQUEST, {pageID: 12 , text:"Siebel"}));
			}
		}
	}
}