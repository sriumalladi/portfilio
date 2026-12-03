/**
*  VERSION: 1.0
*  AUTHOR : AJO K JOSE <> ajo.jose@gmail.com
*  DATE: 31-07-2013
* <b>Copyright 2013, Ajo K Jose. All rights reserved.</b> 
**/

package com.convergys.v3.controls{
	
	import flash.display.MovieClip
	import flash.utils.getDefinitionByName;
	import flash.events.Event;

	import com.convergys.v3.controls.As3FButton;
	import com.convergys.v3.events.ButtonEvent;
	
	import com.greensock.TweenLite;
	import com.greensock.easing.*;
	//com.convergys.v3.controls.InfoPanel
	public class InfoPanel extends MovieClip
	{
		private var $selectedRoleID:Number = -1;
		protected var $isOpen:Boolean;
		private var $xpos:Number;
		
		protected var $bg:MovieClip;
		protected var $Icon:MovieClip;
		protected var $btnPnlCtrl:As3FButton;
		protected var $btnLogOut:As3FButton;
		protected var $btnHelp:As3FButton;
		
		
		//public function set DiscoveryQuestions(value:String):void{$pnlDQs.Text = value; }
		//public function set TransitionState(value:String):void{$pnlTS.Text = value; }
		
		/**
		 * <b>Copyright 2013, Ajo K Jose. All rights reserved.</b> 
		 * 
		 * @author Ajo K Jose, ajo.jose@gmail.com 
		 */
		public function InfoPanel() {
			//com.att.producttree.panel.ATTInfoPanel
			// constructor code
			//$btnDQs.setState(false);
			addEventListener(Event.ADDED_TO_STAGE, onAddedToStage);
			
		}
		
		protected function onAddedToStage(evt:Event):void
		{
			
			this.y = 0;
			this.x = stage.stageWidth - 350;//this.width;
			$xpos = stage.stageWidth - 350;
			$bg.x = $bg.y = 0;
			$bg.height = stage.stageHeight;
			stage.addEventListener(Event.RESIZE ,onStageResize);
			
			removeEventListener(Event.ADDED_TO_STAGE, onAddedToStage);
		}
		
		protected function onStageResize(evt:Event):void
		{
			$isOpen = true;
			this.y = 0;
			this.x = stage.stageWidth - 350;//this.width;
			$xpos = stage.stageWidth - 350;
			$bg.x = $bg.y = 0;
			$bg.height = stage.stageHeight;
		}
		
		public function initialize():void {
			trace("initialize Info Panel UI..");
			$isOpen = true;
			this.y = 0;
			this.x = stage.stageWidth - 350;//this.width;
			$xpos = stage.stageWidth - 350;
			$bg.x = $bg.y = 0;
			$bg.height = stage.stageHeight;
			$btnPnlCtrl.addEventListener(ButtonEvent.CLICK,btnClickHandler);
			$btnLogOut.addEventListener(ButtonEvent.CLICK,btnClickHandler);
			$btnHelp.addEventListener(ButtonEvent.CLICK,btnClickHandler);
		}
		
		/*
		public function activate():void {
			$pnlDQs.setState(true);
			$pnlTS.setState(true);
			$pnlCusProfile.setState(true);
			
			switch($selectedRoleID){
				case 0:
					$pnlCusProfile.setState(true);
					break;
				case 1:
					$pnlDQs.setState(true);
					$pnlCusProfile.setState(true);
					
					break;
				case 2:
					$pnlDQs.setState(true);
					$pnlCusProfile.setState(true);
					break;
			}
		}
		
		public function setRole(roleID:Number):void{
			$selectedRoleID = roleID;
			$pnlCusProfile.setRole($selectedRoleID);
			$iconRole.gotoAndStop(roleID+1);
		}*/
		
		public function setState(blnState:Boolean):void
		{
			//$pnlDQs.setState(blnState);
			//$pnlCusProfile.setState(blnState);
		}
		/*
		public function updatePanels(xmlData:XML, dataID:Number = 0):void
		{
			if(xmlData === null){
				trace("No Data received");
				return;
			}
		
			$pnlPD.Text = xmlData.data[dataID].ProductInfo.Text;
			$pnlCTS.Text = xmlData.data[dataID].AssumeSale.Text;
			$pnlWTD.Text = xmlData.data[dataID].NoResponse.Text;
			$pnlPD.setState(true);
			$pnlCTS.setState(true);
			$pnlWTD.setState(true);
		}*/
		/*
		private function btnSelectHandler(evt:ButtonEvent){
			if(evt.params.Type == "Panel"){
				if(evt.params.Status){
					if(evt.target != $pnlWTD){
						$pnlWTD.close();
					}
					
					if(evt.target != $pnlPD){
						$pnlPD.close();
					}
					
					if(evt.target != $pnlCTS){
						$pnlCTS.close();
					}
					
					if(evt.target != $pnlDQs){
						$pnlDQs.close();
					}
					
					if(evt.target != $pnlTS){
						$pnlTS.close();
					}
				}
			}
			dispatchEvent(new ButtonEvent(ButtonEvent.SELECT,evt.params));
		}*/
		
		public function open():void{
			if($isOpen ){
				return;
			}
			TweenLite.to(this, .5, {x:$xpos });
			$Icon.play();
			$isOpen = true;
		}
		
		public function close():void{
			if(! $isOpen){
				return;
			}
			TweenLite.to(this, .5, {x:$xpos+350 });
			$Icon.play();
			$isOpen = false;
		}
		//$btnLogOut.
		private function btnClickHandler(evt:ButtonEvent){
			var btn:As3FButton = evt.target as As3FButton;
			switch(btn){
				case $btnPnlCtrl:
					if($isOpen){
						close();
					}else{
						open();
					}
					break;
				case $btnLogOut:
					dispatchEvent(new ButtonEvent(ButtonEvent.SELECT,{Type:"LogOut"}));
					break;
				case $btnHelp:
					close();
					dispatchEvent(new ButtonEvent(ButtonEvent.SELECT,{Type:"Help"}));
					break;
				
			}
		}
				
	}
}