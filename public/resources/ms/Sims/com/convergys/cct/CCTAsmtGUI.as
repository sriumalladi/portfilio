
/**
*  VERSION: 1.0
*  AUTHOR : AJO K JOSE <> ajo.jose@gmail.com
*  DATE: 31-07-2013
* <b>Copyright 2013, Ajo K Jose. All rights reserved.</b> 
**/

package com.convergys.cct{
	
	import flash.events.Event;
	import com.convergys.v3.controls.GUIPanel;
	
	public class CCTAsmtGUI extends GUIPanel 
	{
		
		public function set Title(value){
			titleClip.txt.htmlText = value;
		}
		//com.convergys.cct.CCTAsmtGUI
		override protected function cofigComponents():void{
			titleClip = this.$titleClip;
			//$footerClip =
			backgroundClip = this.$bgClip;
		}
		
		override protected function onAddedToStage(evt:Event):void
		{
			trace("GUI Added To Stage");
			removeEventListener( Event.ADDED_TO_STAGE,onAddedToStage );
			titleClip.x = (stage.stageWidth/2)-(titleClip.width/2);
			titleClip.y = (stage.stageHeight/2)-(titleClip.height/2);
			backgroundClip.width = stage.stageWidth;
			backgroundClip.height = stage.stageHeight;
		}
	}
	
}