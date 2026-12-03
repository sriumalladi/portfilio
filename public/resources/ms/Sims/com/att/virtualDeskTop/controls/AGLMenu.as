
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
	import com.att.virtualDeskTop.controls.AGLMenuPage;
	
	public class AGLMenu extends MovieClip
	{
		
		//private var dropDownMap:Array = new Array(false,true,true,true);
		private var fileIDs:Array ;//= new Array(,,new Array(2,0));
		private var fileTitles:Array;
		
		
		function AGLMenu(){
			//com.att.virtualDeskTop.controls.AGLMenu
			fileIDs = new Array();
			
			fileIDs[0] = new Array(1,2,3,4,5);
			fileIDs[1] = new Array(2,3); // Changed for CISCO
			fileIDs[2] = new Array(6,4,3,13,7,14,5,21,28,29,32,33,8,10);
			fileIDs[3] = new Array(11,21,3,13,20,14,18,22,26,27,15,17,19,22,23,24,8,10);
			fileIDs[4] = new Array(3,13,14,8);
			fileIDs[5] = new Array(30,7);
			
			fileTitles = new Array();
			fileTitles[0] = new Array("BOCRIS" ,"Repair – POTS","RNS" );
			fileTitles[1] = new Array("PAK REGISTRATION" ,"Re-host" );// Changed for CISCO
			fileTitles[2] = new Array("CRM" ,"CSR Admin Tool","Solution Sender" ,"System X","U VERSE CPE MANAGEMENT","WEBPHONE","Complex Escalation Tool","HSIA CRM BILLING","EPCA","BUNDLES CALCULATOR","Broadband Portal Tool","CRM (Release 23)","ATT ESTORE","EXPRESSPAY");
			fileTitles[3] = new Array("HYPERION" ,"HSIA CRM BILLING","Solution Sender" ,"System X","FTM","WEBPHONE","CPSOS","ITM","CCTP","EASE","WHERE'S MY TECH..","CALIBRUS","EXECUSTAR/EXCHANGE PLUS","ITM DIAL-UP","LNP SUPPORT TOOL","SORD","ATT ESTORE","EXPRESSPAY");
			fileTitles[4] = new Array("Solution Sender" ,"System X","WEBPHONE","ATT ESTORE");
			fileTitles[5] = new Array("VMWare - Siebel Max","CPE MANAGEMENT" );

			
			//this.visible = false;
			addEventListener(Event.ADDED_TO_STAGE,onAddedToStage);
		}
		
		public function initialize():void{
			
			for(var i=0; i< fileIDs.length;i++){
				var aglPage:AGLMenuPage = this["aglMenu"+ i] as AGLMenuPage;
				aglPage.ID = i;
				aglPage.ItemCount = fileIDs[i].length;
				aglPage.initialize();
				aglPage.addEventListener(ButtonEvent.CLICK, onPageItemClickHandler)
				aglPage.addEventListener(As3FActivityEvent.CLOSE, onPageCloseHandler)
				//Ajo : Changed for CISCO - old value 0
				if(i==1){
					aglPage.show();
				}
			}
		}
		
				
		protected function onAddedToStage(evt:Event):void
		{
			trace("AgentLaunch Pad Added To Stage");
			removeEventListener( Event.ADDED_TO_STAGE,onAddedToStage );
			
		}
		
		private function onPageItemClickHandler(evt:ButtonEvent){
			var fID:Number = fileIDs[evt.params.ID][evt.params.SelectedIndex];
			if(evt.params.ID == 0){
				var aglPage:AGLMenuPage = this["aglMenu"+ fID] as AGLMenuPage;
				aglPage.show();
				closeOtherPages(fID);
			}else{
				var txt:String = fileTitles[evt.params.ID][evt.params.SelectedIndex];
				dispatchEvent(new As3FActivityEvent(As3FActivityEvent.PAGE_REQUEST, {pageID: fID , text:txt}));
			}
		}
		
		private function onPageCloseHandler(evt:As3FActivityEvent):void{
			var aglPage:AGLMenuPage = this["aglMenu0"] as AGLMenuPage;
			closeOtherPages(0);
			aglPage.show();
		}
		
		private function closeOtherPages(id:Number){
			for(var i=0; i< fileIDs.length;i++){
				var aglPage:AGLMenuPage = this["aglMenu"+ i] as AGLMenuPage;
				if(id != i){
					aglPage.close();
				}
			}
		}
		

	}
}