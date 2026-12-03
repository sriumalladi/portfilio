/**
*  VERSION: 1.0
*  AUTHOR : AJO K JOSE <> ajo.jose@gmail.com
*  DATE: 31-07-2013
* <b>Copyright 2013, Ajo K Jose. All rights reserved.</b> 
**/

package com.att.producttree.role{
	
	import flash.display.MovieClip

	import com.convergys.v3.events.As3FActivityEvent;
	import com.convergys.v3.events.ButtonEvent;
	
	import com.greensock.TweenLite;
	import com.greensock.easing.*;
	import com.att.producttree.role.RoleElement;

	
	public class RoleElementGroup extends MovieClip {
		
		private var $totalRoles:Number  = 3;
		private var $SelectedIndex:Number = -1;
		
		public function get SelectedIndex():int {return $SelectedIndex; }
		
		/**
		 * <b>Copyright 2013, Ajo K Jose. All rights reserved.</b> 
		 * 
		 * @author Ajo K Jose, ajo.jose@gmail.com 
		 */
		function RoleElementGroup(){
			//com.att.producttree.role.RoleElementGroup
			$role0.scaleX = $role1.scaleX = $role2.scaleX = 0.01;
			$role0.scaleY = $role1.scaleY = $role2.scaleY = 0.01;
		}
		
		public function setState(blnState:Boolean):void
		{
			//$btnRole.setState(blnState);
		}
		
		public function set TotalRoles(value:Number):void { $totalRoles = value;}
		
		public function initialize():void {
			for (var i=0; i < $totalRoles; i++)
			{
				var role:RoleElement = this.getChildByName("$role" + i) as RoleElement;
				role.ID = i;
				role.addEventListener(ButtonEvent.CLICK , roleBtnClickHandler);
				role.addEventListener(ButtonEvent.SELECT , roleBtnSelectHandler);
			}
			showRoles();
		}
		
		
		public function showRoles(){
			//$isCROpened = true;
			for (var i=0; i < $totalRoles; i++)
			{
				var role:RoleElement = this.getChildByName("$role" + i) as RoleElement;
				role.setState(true);
				TweenLite.to(role, .9, {scaleX:1, scaleY: 1 ,ease:Bounce.easeOut,delay:i*.2,overwrite:false });
			}
		}
		
		public function closeRoles(){
			//$isCROpened = true;
			for (var i=0; i < $totalRoles; i++)
			{
				var role:RoleElement = this.getChildByName("$role" + i) as RoleElement;
				TweenLite.to(role, 1.5, {scaleX:0.01, scaleY: 0.01 ,ease:Bounce.easeOut,delay:i*.3,overwrite:false,onComplete:animCompleteHandler, onCompleteParams:[i,1]  });
			}
		}
		
		private function roleBtnClickHandler(evt:ButtonEvent):void
		{
			var r:RoleElement = evt.target as RoleElement;
			$SelectedIndex = r.ID;
			for (var i=0; i < $totalRoles; i++)
			{
				var role:RoleElement = this.getChildByName("$role" + i) as RoleElement;
				if(r != role){
					role.setState(false);
				}
			}
		}
		
		private function roleBtnSelectHandler(evt:ButtonEvent):void
		{
			dispatchEvent(new ButtonEvent(ButtonEvent.SELECT));
			closeRoles();
		}
		
		private function animCompleteHandler(id:Number , flag:Number = 0){
			
			if( (id+1) == $totalRoles){
				dispatchEvent(new As3FActivityEvent(As3FActivityEvent.CLOSE_COMPLETE));
			}
		}
	}
}