/**
*  VERSION: 1.0
*  AUTHOR : AJO K JOSE <> ajo.jose@gmail.com
*  DATE: 31-07-2013
* <b>Copyright 2013, Ajo K Jose. All rights reserved.</b> 
**/

package com.att.producttree.role{
	import flash.events.Event;
	import flash.display.MovieClip;
	import com.convergys.v3.events.As3FActivityEvent;
	import com.convergys.v3.events.ButtonEvent;
	
	import com.greensock.TweenLite;
	import com.greensock.easing.*;
	
	public class ATTRoleSelector extends MovieClip
	{
		
		public function get SelectedIndex():int {return $roleGroup.SelectedIndex; }
		public function set TotalRoles(value:Number):void { $roleGroup.TotalRoles = value;  }
		
		/**
		 * <b>Copyright 2013, Ajo K Jose. All rights reserved.</b> 
		 * 
		 * @author Ajo K Jose, ajo.jose@gmail.com 
		 */
		public function ATTRoleSelector() {
			// constructor code
			//com.att.producttree.role.ATTRoleSelector
			addEventListener(Event.ADDED_TO_STAGE, onAddedToStage);
			$roleGroup.addEventListener(As3FActivityEvent.CLOSE_COMPLETE,roleCloseComplete);
			$roleGroup.addEventListener(ButtonEvent.SELECT,roleSelectHandler);
			$btnHelp.addEventListener(ButtonEvent.CLICK, helpClickHandler);
			$btnHelp.visible = false;
		}
		
		public function initialize():void {
			
			trace("initialize ATT Role Selector UI..");
			var w = stage.stageWidth;
			var h = stage.stageHeight/2
			
			$bottomPanel.width = $topPanel.width = w;
			$bottomPanel.height = $topPanel.height = h;
			
			$topPanel.x = $topPanel.y = $bottomPanel.x = 0;
			$bottomPanel.y = $topPanel.y + $topPanel.height;
			//trace( (stage.stageWidth/2) +"--"+ ($roleGroup.width /2) +"--"+ ((stage.stageWidth/2) - ($roleGroup.width /2 )))
			
			$roleGroup.x = (w/2)
			$roleGroup.y = h 
			
			$roleGroup.initialize();
			
			$btnHelp.visible = true;
			$btnHelp.x = (w/2)
			$btnHelp.y = h + 250;
			
			//$btnHelp
		}
		
		public function closeRoles(){
	
		   var topy:Number = 0-($topPanel.height + 30);
		   var bottomy:Number = stage.height + 30;
		   TweenLite.to($topPanel, .9, {y:topy, onComplete:animCompleteHandler, onCompleteParams:[0,1]  });
		   TweenLite.to($bottomPanel, .9, {y:bottomy, onComplete:animCompleteHandler, onCompleteParams:[1,1]  });
		}
		
		public function showRoles(){
			var bottomy:Number =  0 + $topPanel.height;
			TweenLite.to($topPanel, .9, {y:0, onComplete:animCompleteHandler, onCompleteParams:[2,1]  });
			TweenLite.to($bottomPanel, .9, {y:bottomy, onComplete:animCompleteHandler, onCompleteParams:[3,1]  });
		}
		
		private function onAddedToStage(evt:Event):void
		{
			removeEventListener(Event.ADDED_TO_STAGE, onAddedToStage);
		}
		
		private function roleCloseComplete(evt:As3FActivityEvent):void
		{
			$roleGroup.y = -10;
			closeRoles();
		}
		
		private function roleSelectHandler(evt:ButtonEvent):void
		{
			$btnHelp.visible = false;
			dispatchEvent(new ButtonEvent(ButtonEvent.SELECT));
		}
		
		private function helpClickHandler(evt:ButtonEvent):void
		{
			dispatchEvent(new ButtonEvent(ButtonEvent.CLICK));
		}
		
		private function animCompleteHandler(id:Number , flag:Number = 0){
			
			if( id == 1){
				dispatchEvent(new As3FActivityEvent(As3FActivityEvent.CLOSE_COMPLETE));
			}
			
			if(id==3){
				var w = stage.stageWidth;
				var h = stage.stageHeight/2
				$roleGroup.x = (w/2)
				$roleGroup.y = h 
			
				$roleGroup.showRoles();
			}
		}
		

	}
	
}
