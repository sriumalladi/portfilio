/**
*  VERSION: 1.0
*  AUTHOR : AJO K JOSE <> ajo.jose@gmail.com
*  DATE: 31-07-2013
* <b>Copyright 2013, Ajo K Jose. All rights reserved.</b> 
**/

package com.att.virtualDeskTop  {
	
	import flash.display.MovieClip;
	import flash.events.Event;
	import com.convergys.v3.events.ButtonEvent;
	import com.convergys.v3.events.As3FActivityEvent
	import com.convergys.v3.controls.As3FButton;
	import com.convergys.v3.controls.ButtonGroup;
	import com.convergys.v3.controls.SelectableButton;
	
	public class VirtualDesktopGUI extends MovieClip 
	{

		private var $isStartMenuOn:Boolean = false;
		private var $isAllProgMenuOn:Boolean = false;
		private var $isSubProgMenuOn:Boolean = false;
		private var $isSimMenuOn:Boolean = false;
		private var $currentSubMenu:MovieClip = null;
		private var $currentSimMenu:MovieClip = null;
		
		private var $isTaskOn:Boolean = false;
		private var $scrollPos:Number = 0;
		//winSubMenu0
		
		private var $openWinIDs:Array = new Array();
		private var $openWinSymbols:Array = new Array();
		private var $taskBtnGroup:ButtonGroup = new ButtonGroup();
		
		public function VirtualDesktopGUI() {
			// constructor code
			addEventListener(Event.ADDED_TO_STAGE,onAddedToStage);
			winStartMenu.visible = false;
		}
		
		protected function onAddedToStage(evt:Event):void
		{
			trace("VirtualDesktopGUI Added To Stage");
			removeEventListener( Event.ADDED_TO_STAGE,onAddedToStage );
			
			var h:Number = stage.stageHeight;
			var w:Number = stage.stageWidth;
			
			arrangeGUI(1100,740);
		}
		
		protected function arrangeGUI(w:Number , h:Number ):void
		{
			statusBar.x = 0;
			winBtn.x = 0;
			statusBar.y = h - statusBar.height;
			statusBar.width = w;
			winBtn.y =  statusBar.y;
			
			winStartMenu.x = 0 - winStartMenu.width;
			winStartMenu.y = winBtn.y - winStartMenu.height;
			//winAllProgMenu.x = 0 - 
			//winAllProgMenu.y = winBtn.y - (winAllProgMenu.height + 30 );
			
			//
			taskButtonBar.y = statusBar.y;
			taskButtonBar.x = 120;
			taskButtonMask.x = 120;
			taskButtonMask.y = taskButtonBar.y;
			taskButtonMask.width = w - 240;
			taskButtonBar.mask = taskButtonMask;
			
			winBackArrow.y =  taskButtonBar.y;
			winBackArrow.x = taskButtonMask.x - 10;
			
			winNextArrow.x = taskButtonMask.x+ taskButtonMask.width + 10;
			winNextArrow.y = taskButtonBar.y;
			
			
			winBtn.addEventListener(ButtonEvent.CLICK, onStartClick);
			winStartMenu.addEventListener(ButtonEvent.CLICK, onWinStartMenuClick);
			//winAllProgMenu.addEventListener(ButtonEvent.CLICK, onWinAllProgMenuClick);
			//winSubMenu0.addEventListener(ButtonEvent.CLICK, onWinSubProgMenuClick);
			//winSubMenu1.addEventListener(ButtonEvent.CLICK, onWinSubProgMenuClick);
			//
			//winSubMenu0.y = winAllProgMenu.y; //winBtn.y - (winSubMenu0.height + 30);
			//winSubMenu1.y = winAllProgMenu.y + 30
			//winSimMenu1_0.addEventListener(ButtonEvent.CLICK, onSimButtonClick);
			//winSimMenu1_1.addEventListener(ButtonEvent.CLICK, onSimButtonClick);
			
			winBackArrow.addEventListener(ButtonEvent.ROLLOVER, onArrowBtnOver);
			winNextArrow.addEventListener(ButtonEvent.ROLLOVER, onArrowBtnOver);
			winBackArrow.addEventListener(ButtonEvent.ROLLOUT, onArrowBtnOut);
			winNextArrow.addEventListener(ButtonEvent.ROLLOUT, onArrowBtnOut);
			this.addEventListener(Event.ENTER_FRAME , onEnterFrameHandler);
			
			winBackArrow.setState(false);
			winNextArrow.setState(false);
			winBackArrow.visible = false;
			winNextArrow.visible = false;
		}
		
		public function setInstruction(text:String):void
		{
			//txtInstruction.htmlText = text;
		}
		
		public function clearInstruction():void
		{
			//txtInstruction.htmlText = "";
		}
		
		public function setTitle(text:String):void
		{
			//txtTitle.htmlText = text;
		}
		
		public function closeTaskButton(btnID:int):void
		{
			//var fID:Number = evt.params.fileID;
			if(taskButtonBar.width <= taskButtonMask.width ){
				winBackArrow.setState(false);
				winNextArrow.setState(false);
				winBackArrow.visible = false;
				winNextArrow.visible = false;
				
				taskButtonBar.x = 120;
			}
			
			var btnLoc:Number = $openWinIDs.indexOf(btnID)

			if(btnLoc > -1){
				$taskBtnGroup.removeButton( $openWinSymbols[btnLoc]);
				taskButtonBar.removeChild( $openWinSymbols[btnLoc]);
				$openWinSymbols.splice(btnLoc,1);
				$openWinIDs.splice(btnLoc,1);
				
				for(var i=0; i < $openWinSymbols.length; i++){
					var btn:As3FButton = $openWinSymbols[i];
					btn.x = (i * 160);
				}
			}
			
			if($openWinSymbols.length > 0){
				var winTBtn:SelectableButton = $openWinSymbols[0];
				winTBtn.select();
			}
		}
		
		private function updateStatusBar(fID:Number, txt:String = "Launch Pad.."):void
		{
			closeAllMenu();
			//taskButtonBar
			
			if(taskButtonBar.width >= ( taskButtonMask.width - 20) ){
				winBackArrow.setState(true);
				winNextArrow.setState(true);
				winBackArrow.visible = true;
				winNextArrow.visible = true;
			}
			
			var winTBtn:SelectableButton;

			if($openWinIDs.indexOf(fID) > -1){
				//$openWinSymbols[$openWinIDs.indexOf(fID)].gotoAndStop("selected");
				winTBtn = $openWinSymbols[$openWinIDs.indexOf(fID)];
			}else{
				winTBtn = new winTaskButton();
				winTBtn.y = 0;
				winTBtn.Text = txt;
				winTBtn.x = ($openWinIDs.length * 160) ;
				winTBtn.ID = fID;
				winTBtn.addEventListener(ButtonEvent.SELECT , onTaskBarBtnClick);
				taskButtonBar.addChild(winTBtn);
				$openWinIDs.push(fID);
				$openWinSymbols.push(winTBtn);
				$taskBtnGroup.addButton( winTBtn);
			}
			winTBtn.select();
			dispatchEvent(new As3FActivityEvent(As3FActivityEvent.PAGE_REQUEST, {action:"ShowPage" , pageID: fID , text:txt}));
		}
		
		public function openTask(taskID:Number, taskName:String = "Launch Pad.."):void
		{
			updateStatusBar(taskID , taskName);
		}
		
		//
		private function onArrowBtnOver(evt:ButtonEvent):void
		{
			$isTaskOn = true;
		}
		
		private function onArrowBtnOut(evt:ButtonEvent):void
		{
			$isTaskOn = false;
		}
		
		private function onEnterFrameHandler(evt:Event){
			
			if(taskButtonBar.width <= taskButtonMask.width ){
				return;
			}
			
			if($isTaskOn){
				trace(taskButtonMask.mouseX/taskButtonMask.width);
				
				var mSpeed = 1-(this.mouseX /this.width);
				var speed = 5;
				$scrollPos = Math.round((taskButtonMask.x - taskButtonBar.width + taskButtonMask.width) + mSpeed * (taskButtonBar.width - taskButtonMask.width));
			
				if (taskButtonBar.x == $scrollPos) {
					//delete target.onEnterFrame;
				} else {
					taskButtonBar.x += Math.ceil(($scrollPos - taskButtonBar.x) * (speed / 100));
				}
				trace("$scrollPos" + $scrollPos);
			}
		}
		
		
		private function onStartClick(evt:ButtonEvent):void
		{
			$isStartMenuOn = !$isStartMenuOn;
			
			if($isStartMenuOn){
				winStartMenu.x = 0;
				winStartMenu.visible = true;
			}else{
				closeAllMenu();
			}
		}
		
		private function onWinStartMenuClick(evt:ButtonEvent):void{
			if(evt.params.action == "SimMenu"){
				updateStatusBar(evt.params.fileID , evt.params.text);
				return;
			}
			
			//winAllProgMenu.y = winBtn.y - (winAllProgMenu.height + 30 );
			
			$isAllProgMenuOn = !$isAllProgMenuOn;
			if($isAllProgMenuOn){
				//winAllProgMenu.visible = true;
			}else{
				//winAllProgMenu.visible = false;
				closeSubProgMenu();
			}
		}
		
		//onWinAllProgMenuClick
		private function onWinAllProgMenuClick(evt:ButtonEvent):void{
			if(evt.params.action == "SimMenu"){
				updateStatusBar(evt.params.fileID , evt.params.text);
				return;
			}
			//winSubMenu0.y =  winAllProgMenu.y;
			//winSubMenu1.y =  winAllProgMenu.y + 30;
			
			if($isSubProgMenuOn){
				if(this["winSubMenu" + evt.params.ID ] == $currentSubMenu){
					closeSubProgMenu();
				}else{
					$currentSubMenu.visible = false;
					$currentSubMenu = this["winSubMenu" + evt.params.ID ];
					$currentSubMenu.visible = true;
				}
			}else{
				$isSubProgMenuOn = true;
				$currentSubMenu = this["winSubMenu" + evt.params.ID ];
				$currentSubMenu.visible = true;
			}
		}
		//$isSimMenuOn
		private function onWinSubProgMenuClick(evt:ButtonEvent):void{
			if(evt.params.action == "SimMenu"){
				updateStatusBar(evt.params.fileID , evt.params.text);
				return;
			}
			if($isSimMenuOn){
				//trace()
				if(this["winSimMenu" +evt.params.MenuID+"_"+ evt.params.ID ] == $currentSimMenu){
					closeSimMenu();
				}else{
					$currentSimMenu.visible = false;
					$currentSimMenu = this["winSimMenu" +evt.params.MenuID+"_"+ evt.params.ID ];
					$currentSimMenu.visible = true;
				}
			}else{
				$isSimMenuOn = true;
				$currentSimMenu = this["winSimMenu" +evt.params.MenuID+"_"+ evt.params.ID ];
				$currentSimMenu.visible = true;
			}
		}
		
		private function closeAllMenu():void{
			$isStartMenuOn = false;
			winStartMenu.visible = false;
			winStartMenu.x = 0 - winStartMenu.width;
			// All Programs
			$isAllProgMenuOn = false;
			//winAllProgMenu.visible = false;
			//sub programs
			closeSubProgMenu();
		}
		
		private function closeSubProgMenu():void {
			if($isSubProgMenuOn && $currentSubMenu){
				$currentSubMenu.visible = false;
				$currentSubMenu = null;
				$isSubProgMenuOn = false;
				closeSimMenu();
			}
		}
		
		private function closeSimMenu():void{
			if($currentSimMenu && $isSimMenuOn){
				$currentSimMenu.visible = false;
				$currentSimMenu = null;
				$isSimMenuOn = false;;
			}
		}
		
		
		
		private function onSimButtonClick(evt:ButtonEvent):void
		{
			var fID:Number = evt.params.fileID;
			updateStatusBar(fID , evt.params.text);
			//$openWindows
			//dispatchEvent(new As3FActivityEvent(As3FActivityEvent.PAGE_REQUEST, {action:"ShowPage" , pageID: evt.params.fileID}));
		}
		
		private function onTaskBarBtnClick(evt:ButtonEvent){
			trace("onTaskBarBtnClick");
			var btn:SelectableButton = evt.target as SelectableButton;
			dispatchEvent(new As3FActivityEvent(As3FActivityEvent.PAGE_REQUEST, {action:"ShowPage" , pageID: btn.ID}));
		}
		
	}
}
