/**
*  VERSION: 1.0
*  AUTHOR : AJO K JOSE <> ajo.jose@gmail.com
*  DATE: 31-07-2013
* <b>Copyright 2013, Ajo K Jose. All rights reserved.</b> 
**/

package com.convergys.omd.obportal {
	
	import flash.events.Event;
	import com.convergys.v3.controls.GUIPanel;
	import com.greensock.loading.LoaderMax;
	import com.greensock.*;
	
	public class OBPortalShellUI extends GUIPanel 
	{

				
		override protected function cofigComponents():void{
			titleClip = this.$titleClip;
			//footerClip = this.$footerClip;
			backgroundClip = this.$bgClip;
			backgroundClip.addChild(LoaderMax.getContent("bgTop"));
			$bgBottom.addChild(LoaderMax.getContent("bgBottom"));
		}
		
		override protected function onAddedToStage(evt:Event):void
		{
			trace("GUI Added To Stage");
			removeEventListener( Event.ADDED_TO_STAGE,onAddedToStage );
			
			titleClip.x = 0;//(stage.stageWidth/2)-(titleClip.width/2);
			titleClip.y = 0;//(stage.stageHeight/2)-(titleClip.height/2);
			titleClip.title_bg.width = stage.stageWidth;
			backgroundClip.width = stage.stageWidth +20;
			$bgBottom.width = stage.stageWidth;
			$bgBottom.x = 0;
			$bgBottom.y = 549;
			$bgBottom.height = stage.stageHeight - 549;
			
			obLogo.x = 50;
			obLogo.y = 0;
			
			cvgLogo.x =  stage.stageWidth - (cvgLogo.width + 50);
			cvgLogo.y = 10;
			
			$globe.y = 75;
			$globe.x = (stage.stageWidth/2) - ($globe.width/2);
			stage.addEventListener(Event.RESIZE ,onStageResize);
		
		}
		
		override protected function onStageResize(evt:Event):void
		{
			titleClip.title_bg.width = stage.stageWidth;
			backgroundClip.width = stage.stageWidth +20;
			$bgBottom.width = stage.stageWidth;
			$bgBottom.x = 0;
			$bgBottom.y = 549;
			$bgBottom.height = stage.stageHeight - 549;
			
			cvgLogo.x =  stage.stageWidth - (cvgLogo.width + 50);
			$globe.x = (stage.stageWidth/2) - ($globe.width/2);
		}
		
	
		//public function initialize():void{
			//backgroundClip.addChild(LoaderMax.getContent("bgTop"));
			//$bgBottom.addChild(LoaderMax.getContent("bgBottom"));
		//}
		
		public function showActivityUI():void{
			//TweenLite.to(titleClip,.5,{y:0})
			//TweenLite.to(obLogo,.5,{y:0 ,  delay:.5});
			//TweenLite.to(cvgLogo,.5,{y:10 , delay:.5});
		}
		
	}
}
