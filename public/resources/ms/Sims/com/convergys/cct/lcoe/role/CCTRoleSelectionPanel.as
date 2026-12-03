/**
*  VERSION: 1.0
*  AUTHOR : AJO K JOSE <> ajo.jose@gmail.com
*  DATE: 25-01-2014
* <b>Copyright 2014, Ajo K Jose. All rights reserved.</b> 
**/
package com.convergys.cct.lcoe.role{
	
	import com.convergys.omd.obportal.role.RoleElement;
	import com.convergys.omd.obportal.role.RoleSelectionPanel
	import com.convergys.v3.events.ButtonEvent;
	import com.convergys.v3.events.As3FActivityEvent;
	
	import com.greensock.*;
	
	public class CCTRoleSelectionPanel extends RoleSelectionPanel
	{
		//com.convergys.ccl.lcoe.role.CCTRoleSelectionPanel		
		private function proceedToComplete():void{

			for(var i=0; i < $ItemList.length ; i++){
				var r:RoleElement = $ItemList[i];
				if( r != $Selected){
					r.visible = false;
				}
			}
			
			var xPos:Number = (stage.stageWidth / 2 ) ;
			TweenLite.to( $Selected ,.5,{x:xPos, onComplete:animCompleteHandler, onCompleteParams:[$SelectedIndex,4] });
		}
		
		
		
		override protected function animCompleteHandler(id:Number , flag:Number = 0){
			switch(flag){
				case 0:
					break;
				case 1:
					// Completion of First Animation
					var r:RoleElement = $ItemList[id];
					//if(id==1 || id==0){
					r.setState(true);
					//}
					break;
				case 2:
					// Completion of role Selection .. need to show role intro
					if(id == ($ItemList.length -1)){
						
						proceedToComplete();
					}
					break;
				case 3:
					// Ready for Intro Animation
					//$introClip.gotoAndPlay(2);
					break;
				case 4:
					// Ready for menu
					dispatchEvent(new As3FActivityEvent(As3FActivityEvent.COMPLETE));
					break;
			}
		
		}
	}
}