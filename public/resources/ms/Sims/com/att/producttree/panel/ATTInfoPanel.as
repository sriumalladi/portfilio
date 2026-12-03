/**
*  VERSION: 1.0
*  AUTHOR : AJO K JOSE <> ajo.jose@gmail.com
*  DATE: 31-07-2013
* <b>Copyright 2013, Ajo K Jose. All rights reserved.</b> 
**/

package com.att.producttree.panel{
	
	import flash.display.MovieClip
	import flash.utils.getDefinitionByName;

	import com.convergys.v3.controls.As3FButton;
	import com.convergys.v3.events.ButtonEvent;
	
	import com.greensock.TweenLite;
	import com.greensock.easing.*;
	
	public class ATTInfoPanel extends MovieClip
	{
		private var $selectedRoleID:Number = -1;
		private var $isOpen:Boolean;
		private var $xpos:Number;
		
		public function set DiscoveryQuestions(value:String):void{$pnlDQs.Text = value; }
		public function set TransitionState(value:String):void{$pnlTS.Text = value; }
		
		/**
		 * <b>Copyright 2013, Ajo K Jose. All rights reserved.</b> 
		 * 
		 * @author Ajo K Jose, ajo.jose@gmail.com 
		 */
		public function ATTInfoPanel() {
			//com.att.producttree.panel.ATTInfoPanel
			// constructor code
			//$btnDQs.setState(false);
			
		}
		
		public function initialize():void {
			trace("initialize ATT Info Panel UI..");
			$isOpen = true;
			this.y = 0;
			this.x = stage.width - 350;//this.width;
			$xpos = stage.width - 350;
			$bg.x = $bg.y = 0;
			$bg.height = stage.stageHeight;
			$pnlDQs.initialize();
			$pnlTS.initialize();
			$pnlCusProfile.initialize();
			$pnlPD.initialize();
			$pnlCTS.initialize();
			$pnlWTD.initialize();
			$pnlDQs.addEventListener(ButtonEvent.SELECT,btnSelectHandler);
			$pnlTS.addEventListener(ButtonEvent.SELECT,btnSelectHandler);
			$pnlPD.addEventListener(ButtonEvent.SELECT,btnSelectHandler);
			$pnlCTS.addEventListener(ButtonEvent.SELECT,btnSelectHandler);
			$pnlWTD.addEventListener(ButtonEvent.SELECT,btnSelectHandler);
			$pnlCusProfile.addEventListener(ButtonEvent.SELECT,btnSelectHandler);
			
			$btnPnlCtrl.addEventListener(ButtonEvent.CLICK,btnClickHandler);
			$btnLogOut.addEventListener(ButtonEvent.CLICK,btnClickHandler);
			$btnHelp.addEventListener(ButtonEvent.CLICK,btnClickHandler);
		}
		
		public function activate():void {
			$pnlDQs.setState(true);
			$pnlTS.setState(true);
			$pnlCusProfile.setState(true);
			/*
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
			}*/
		}
		
		public function setRole(roleID:Number):void{
			$selectedRoleID = roleID;
			$pnlCusProfile.setRole($selectedRoleID);
			$iconRole.gotoAndStop(roleID+1);
		}
		
		public function setState(blnState:Boolean):void
		{
			$pnlDQs.setState(blnState);
			$pnlCusProfile.setState(blnState);
		}
		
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
		}
		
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
		}
		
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
			TweenLite.to(this, .5, {x:$xpos+345 });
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