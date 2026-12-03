/**
*  VERSION: 1.0
*  AUTHOR : AJO K JOSE <> ajo.jose@gmail.com
*  DATE: 31-07-2013
* <b>Copyright 2013, Ajo K Jose. All rights reserved.</b> 
**/

package com.att.hp {
	
	import flash.events.Event;
	import com.convergys.v3.controls.GUIPanel;
	
	public class ATTShellUI extends GUIPanel 
	{

		override protected function cofigComponents():void{
			titleClip = this.$titleClip;
			footerClip = this.$footerClip;
			backgroundClip = this.$bgClip;
		}
		
		override protected function onAddedToStage(evt:Event):void
		{
			trace("GUI Added To Stage");
			removeEventListener( Event.ADDED_TO_STAGE,onAddedToStage );

			footerClip.x = 0;
			footerClip.y = stage.stageHeight - 50;
			footerClip.width = stage.stageWidth + 40;
			titleClip.y = 0;
			titleClip.x = (stage.stageWidth/2)-(titleClip.width/2);
			backgroundClip.width = stage.stageWidth;
			backgroundClip.height = stage.stageHeight;
		
		}
		
	}
}
