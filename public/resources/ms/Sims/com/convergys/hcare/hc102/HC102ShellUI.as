/**
*  VERSION: 1.0
*  AUTHOR : AJO K JOSE <> ajo.jose@gmail.com
*  DATE: 31-07-2013
* <b>Copyright 2013, Ajo K Jose. All rights reserved.</b> 
**/

package com.convergys.hcare.hc102
{
	
	import flash.events.Event;
	import com.convergys.v3.controls.GUIPanel;
	import com.greensock.loading.LoaderMax;
	import com.greensock.*;
	
	import flash.display.StageDisplayState;
	import flash.display.StageAlign;
	import flash.display.StageScaleMode;
	import flash.events.FullScreenEvent;
	import com.convergys.v3.events.ButtonEvent;
	import com.convergys.v3.controls.As3FButton;
	
	public class HC102ShellUI extends GUIPanel 
	{

				
		override protected function cofigComponents():void{
			titleClip = this.$titleClip;
			footerClip = this.$footerClip;
			backgroundClip = this.$bgClip;
			backgroundClip.addChild(LoaderMax.getContent("backgroundImage"));
			btnFS.addEventListener(ButtonEvent.CLICK , btnClickEventHandler);
			btnNS.addEventListener(ButtonEvent.CLICK , btnClickEventHandler);


		}
		
		override protected function onAddedToStage(evt:Event):void
		{
			//com.convergys.hcare.hc102.HC102ShellUI
			trace("GUI Added To Stage");
			removeEventListener( Event.ADDED_TO_STAGE,onAddedToStage );
			titleClip.x = 0;//(stage.stageWidth/2)-(titleClip.width/2);
			titleClip.y = -20;//(stage.stageHeight/2)-(titleClip.height/2);
			titleClip.title_bg.width = stage.stageWidth;
			backgroundClip.width = stage.stageWidth +10;
			backgroundClip.height = stage.stageHeight +10;
			
			$footerClip.x = 0;
			$footerClip.y = stage.stageHeight - 40;
			$footerClip.width = stage.stageWidth;
			$footerClip.height = 40;
			
			
			/*/$bgBottom.width = stage.stageWidth;
			$bgBottom.x = 0;
			$bgBottom.y = 549;
			$bgBottom.height = stage.stageHeight - 549;*/
			
			//obLogo.x = 50;
			//obLogo.y = 60;
			
			cvgLogo.x =  10;//stage.stageWidth - (cvgLogo.width + 50);
			cvgLogo.y = $footerClip.y ;
			
			netAppLogo.x = 10;
			netAppLogo.y = 10
			
			//$globe.y = 75;
			//$globe.x = (stage.stageWidth/2) - ($globe.width/2);
			btnNS.x = -875
			btnNS.setState(false);
			btnFS.x = stage.stageWidth - 200;
			btnFS.y = stage.stageHeight - 30
			
			stage.scaleMode = StageScaleMode.NO_SCALE;
			stage.align = StageAlign.TOP_LEFT;
			stage.addEventListener(Event.RESIZE ,onStageResize);
			
		
		}
		
		override protected function onStageResize(evt:Event):void
		{
			if(stage.displayState == StageDisplayState.FULL_SCREEN || stage.displayState == StageDisplayState.FULL_SCREEN_INTERACTIVE){
				btnFS.setState(false);
				btnFS.x = -875
				btnNS.setState(true);
				btnNS.x = stage.stageWidth - 200;
				btnNS.y = stage.stageHeight - 30
				
			}else{
				btnFS.setState(true);
				btnFS.x = stage.stageWidth - 200;
				btnFS.y = stage.stageHeight - 30
				btnNS.setState(false);
				btnNS.x = -875
				
			}
			
			backgroundClip.width = stage.stageWidth +10;
			backgroundClip.height = stage.stageHeight +10;
			$footerClip.y = stage.stageHeight - 40;
			$footerClip.width = stage.stageWidth;
			titleClip.title_bg.width = stage.stageWidth;
			//cvgLogo.x =  stage.stageWidth - (cvgLogo.width + 50);
			cvgLogo.y = $footerClip.y ;
		}
		
		private function btnClickEventHandler(evt:ButtonEvent):void{
			var btn:As3FButton = evt.target as As3FButton
			if(btn == btnFS){
				//btnFS.setState(false);
				//btnFS.x = -875
				stage.displayState = StageDisplayState.FULL_SCREEN;
			}else{
				//btnNS.setState(false);
				//btnNS.x = -875
				stage.displayState = StageDisplayState.NORMAL;
			}
		}
		
	
		//public function initialize():void{
			//backgroundClip.addChild(LoaderMax.getContent("bgTop"));
			//$bgBottom.addChild(LoaderMax.getContent("bgBottom"));
		//}
		
		public function showActivityUI():void{
			TweenLite.to(titleClip,.5,{y:0})
			//TweenLite.to(obLogo,.5,{y:0 ,  delay:.5});
			TweenLite.to(cvgLogo,.5,{y:10 , delay:.5});
		}
		
	}
}
