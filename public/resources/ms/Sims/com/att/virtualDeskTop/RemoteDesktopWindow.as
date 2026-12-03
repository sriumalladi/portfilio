
/**
*  VERSION: 1.0
*  AUTHOR : AJO K JOSE <> ajo.jose@gmail.com
*  DATE: 31-07-2013
* <b>Copyright 2013, Ajo K Jose. All rights reserved.</b> 
**/

package com.att.virtualDeskTop{

	import flash.display.MovieClip;
	import com.convergys.v3.activity.InteractivePage;
	import com.convergys.v3.events.As3FActivityEvent;
	import com.convergys.v3.controls.As3FButton;
	import com.convergys.v3.activity.MultiPagePane;
	
	import com.att.virtualDeskTop.VirtualDesktopGUI;
	import com.att.virtualDeskTop.controls.MaxToolBar;
	import com.att.virtualDeskTop.controls.RDLogin
	
	
	
	public class RemoteDesktopWindow extends InteractivePage
	{
		protected var uiDeskTop:VirtualDesktopGUI;
		protected var uiToolbar:MaxToolBar;
		protected var uiRDLogin:RDLogin;
		protected var pageController:MultiPagePane;
		private var selectedItemID:Number = -1;
		
		function RemoteDesktopWindow()
		{
			this.stop();
			
			//initializeState();
			//com.att.virtualDeskTop.RemoteDesktopWindow
			pageController = this.asmtPane as MultiPagePane;
			uiToolbar = this.mxToolBar as MaxToolBar;
			uiRDLogin = this.rdLoginScreen as RDLogin;
		}
		
		override public function initialize(xmlData:XML){
			
			//trace("initialize executed with -"+ xmlData);
			$XMLData = xmlData
			//trace("sub"+ xmlData["SubStep"][0]);
			//asmtPane.loadComponents(new XML(XMLData.SimStep.toXMLString()));
			
			//asmtPane.addEventListener(As3FActivityEvent.LOAD_COMPLETE,comLoadCompleHandler);
			//asmtPane.addEventListener(As3FActivityEvent.LOAD_PROGRESS,comLoadProgressHandler);
			pageController.addEventListener(As3FActivityEvent.INIT_COMPLETE,onPageInitCompleHandle);
			pageController.addEventListener(As3FActivityEvent.CLOSE_START,comCloseStarteHandler);
			//asmtPane.addEventListener(As3FActivityEvent.CLOSE_COMPLETE,comCloseCompleHandler);
			//asmtPane.addEventListener(As3FActivityEvent.INSTRUCTION_SHOW,setInstructionHandler);
			//asmtPane.addEventListener(As3FActivityEvent.PAGE_REQUEST, onPageRequestHandler);
			pageController.Controller = this as MovieClip;
			pageController.ShouldMask = true;
			pageController.loadComponents(new XML(xmlData.SimStep.toXMLString()));
			
			
		}
		
		protected function showPage():void{
			//trace("showPage" + selectedItemID);
			
			//asmtPane.x = (stage.stageWidth /2) - 505;
			//asmtPane.y = (stage.stageHeight/2) - 337;
			pageController.goto(selectedItemID + 1);
		}
		
		
		private function onPageRequestHandler(evt:As3FActivityEvent):void
		{
			if(evt.target == uiDeskTop ){
				selectedItemID = evt.params.pageID;
				showPage();
			}else{
				trace("openTask" + evt.params.pageID); 
				uiDeskTop.openTask(evt.params.pageID , evt.params.text);
			}
		}
		
		private function comCloseStarteHandler(evt:As3FActivityEvent):void
		{
			var winID = evt.params.pageID;
			uiDeskTop.closeTaskButton(winID);
		}
		
		private function onPageInitCompleHandle(evt:As3FActivityEvent):void
		{
			uiRDLogin.initialize();
			uiRDLogin.addEventListener(As3FActivityEvent.COMPLETE,onLogInCompleHandle);
		}
		
		private function onLogInCompleHandle(evt:As3FActivityEvent):void{
			uiToolbar.addEventListener(As3FActivityEvent.PAGE_REQUEST, onPageRequestHandler);
			uiToolbar.initialize();

			uiDeskTop = new VirtualDesktopGUIClip();
			uiDeskTop.x = uiDeskTop.y = 0;
			uiDeskTop.addEventListener(As3FActivityEvent.PAGE_REQUEST, onPageRequestHandler);
			this.addChild(uiDeskTop);
			uiDeskTop.openTask(0 , "B Icon");
		}
	}
}