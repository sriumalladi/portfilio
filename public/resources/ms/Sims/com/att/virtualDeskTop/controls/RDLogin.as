
/**
*  VERSION: 1.0
*  AUTHOR : AJO K JOSE <> ajo.jose@gmail.com
*  DATE: 31-07-2013
* <b>Copyright 2013, Ajo K Jose. All rights reserved.</b> 
**/

package com.att.virtualDeskTop.controls{
	import flash.display.MovieClip;
	import flash.events.Event;
	import com.convergys.v3.controls.As3FButton;
	import com.convergys.v3.events.ButtonEvent;
	import com.convergys.v3.events.As3FActivityEvent;
	import com.att.virtualDeskTop.controls.RDConnectScreen
	
	public class RDLogin extends MovieClip
	{
		
		private var currentDialog:Number = 0;
		private var totalDialog:Number = 3;

		
		
		function RDLogin(){
			//com.att.virtualDeskTop.controls.RDLogin

			this.visible = false;
			this.scaleY = 0.1;
			this.scaleX = 0.1;
			addEventListener(Event.ADDED_TO_STAGE,onAddedToStage);
		}
		
		public function initialize():void{
			
				
			for(var i=0; i < totalDialog; i++){
				var dialog:RDConnectScreen = this["rdScreen" + i] as RDConnectScreen;
				dialog.ID = i;
				dialog.initialize();
				dialog.addEventListener(ButtonEvent.CLICK, onDialogClickHandler);
				
			}
			showDialog();
			this.visible = true;
			this.scaleY = 1;
			this.scaleX = 1;
			trace("Remote Login initialized" );
		}
		
		protected function onAddedToStage(evt:Event):void
		{
			trace("Remote Login Added To Stage");
			removeEventListener( Event.ADDED_TO_STAGE,onAddedToStage );
			
		}
		
		protected function showDialog():void{
			var dialog:RDConnectScreen = this["rdScreen" + currentDialog] as RDConnectScreen;
			dialog.show();
		}
		
		
		private function onDialogClickHandler(evt:ButtonEvent){
			
			currentDialog = evt.params.ID + 1;
			if(currentDialog < totalDialog){
				showDialog();
			}else{
				this.visible = false;
				this.scaleY = 0.1;
				this.scaleX = 0.1;
				dispatchEvent(new As3FActivityEvent(As3FActivityEvent.COMPLETE));
			}
		}
	}
}