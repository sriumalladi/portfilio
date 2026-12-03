/**
*  VERSION: 1.0
*  AUTHOR : AJO K JOSE <> ajo.jose@gmail.com
*  DATE: 31-07-2013
* <b>Copyright 2013, Ajo K Jose. All rights reserved.</b> 
**/

package com.att.producttree.panel{
	
	import flash.display.MovieClip
	//import flash.utils.getDefinitionByName;

	import com.convergys.v3.controls.SelectableButton;
	import com.convergys.v3.events.ButtonEvent;
	import com.convergys.v3.events.As3FActivityEvent
	
	import com.greensock.TweenLite;
	import com.greensock.easing.*;
	
	import com.att.producttree.ATTCustomerProfile;
	
	public class ATTCustomeProfilePanel extends MovieClip
	{
		private var isOpened:Boolean = false;
		private var $profileCount:Number = 12;
		private var $selectedItem:ATTCustomerProfile = null;
		private var $selectedRoleID:Number = -1;
				
		/**
		 * <b>Copyright 2013, Ajo K Jose. All rights reserved.</b> 
		 * 
		 * @author Ajo K Jose, ajo.jose@gmail.com 
		 */
		public function ATTCustomeProfilePanel() {
			//com.att.producttree.ATTCustomeProfilePanel
			// constructor code
			
		}
		
		public function initialize():void {
			//trace("initialize ATT Info Panel UI..");
			
			for(var i=0; i<$profileCount; i++){
				var pf:ATTCustomerProfile = this.getChildByName("$profile"+i) as ATTCustomerProfile;
				pf.ID = i;
				pf.addEventListener(ButtonEvent.SELECT,btnSelectHandler);
			}
			setState(false);
		}
		
		public function setState(blnState:Boolean):void
		{
			for(var i=0; i<$profileCount; i++){
				var pf:ATTCustomerProfile = this.getChildByName("$profile"+i) as ATTCustomerProfile;
				pf.setState(blnState);
			}
			$btnTitle.setState(blnState);
		}
		
		public function setRole(roleID:Number):void{
			$selectedRoleID = roleID;
			for(var i=0; i<$profileCount; i++){
				var pf:ATTCustomerProfile = this.getChildByName("$profile"+i) as ATTCustomerProfile;
				pf.setRole($selectedRoleID);
				
				if(roleID != 2 && i == 11){
					pf.setState(false);
					pf.visible = false;
				}
			}
		}
		
		private function pnlCloseHandler(evt:As3FActivityEvent):void{
			//$msgPanel.close();
			//TweenLite.to($mcDQTitle, 1, {x:0, onComplete:animCompleteHandler, onCompleteParams:[0,1] });
		}
		
		private function btnClickHandler(evt:ButtonEvent):void{
			//$btnClose.visible = false;
			////$btnClose.x = 22;
			//$btnClose.setState(false);
			//$msgPanel.close();
		}
		
		private function btnSelectHandler(evt:ButtonEvent){
			$selectedItem = evt.target as ATTCustomerProfile;
			for(var i=0; i<$profileCount; i++){
				var pf:ATTCustomerProfile = this.getChildByName("$profile"+i) as ATTCustomerProfile;
				if($selectedItem != pf){
					pf.deSelect();
				}
			}
			dispatchEvent(new ButtonEvent(ButtonEvent.SELECT,{Type:"Profile" , ID:$selectedItem.ID ,SelectedIndex:$selectedItem.SelectedIndex }));
			//trace("profile " + $selectedItem.ID +" Solution " + $selectedItem.SelectedIndex);
		}
		
		private function animCompleteHandler(id:Number , flag:Number = 0){
			/*
			switch(flag){
				case 0:
					$btnClose.x = -22;
					$btnClose.visible = true;
					$btnClose.setState(true);
					$msgPanel.Text = "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nunc urna ipsum, volutpat at pretium accumsan, laoreet nec diam. Maecenas ipsum nulla, interdum ut suscipit et, lacinia eu ipsum. Vivamus varius ut sapien iaculis viverra. Sed sit amet leo vestibulum, suscipit libero sit amet, dapibus massa. Curabitur sagittis, nisi et gravida sodales, augue ligula malesuada lorem, et cursus velit ipsum dapibus tellus. Integer ac imperdiet tortor. Nunc ac ligula ac est molestie semper. In facilisis dui ullamcorper, lobortis libero fermentum, suscipit ante. Morbi cursus diam quis leo rutrum vestibulum imperdiet sed metus. Aenean tincidunt aliquet sapien quis consequat. Nulla tincidunt vehicula massa";
					$msgPanel.show();
					break;
				case 1:
					isOpened = false;
					$btnDQs.Checked = false;
					$mcDQTitle.visible = false;
					break;
					
			}*/
		}
		
	}
}