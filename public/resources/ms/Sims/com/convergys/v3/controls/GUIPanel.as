/**
*  VERSION: 1.0
*  AUTHOR : AJO K JOSE <> ajo.jose@gmail.com
*  DATE: 31-07-2013
* <b>Copyright 2013, Ajo K Jose. All rights reserved.</b> 
**/

package com.convergys.v3.controls {
	
	import flash.display.MovieClip;
	import flash.events.Event;
	
	public class GUIPanel extends MovieClip 
	{
		
		protected var titleClip:MovieClip;
		protected var footerClip:MovieClip;
		protected var backgroundClip:MovieClip;
		
		public function GUIPanel() {
			// constructor code
			cofigComponents();
			addEventListener(Event.ADDED_TO_STAGE,onAddedToStage);
		}
		
		
		protected function cofigComponents():void{
			
		}
		
		protected function onAddedToStage(evt:Event):void
		{
			trace("GUI Added To Stage");
			stage.addEventListener(Event.RESIZE ,onStageResize);
			removeEventListener( Event.ADDED_TO_STAGE,onAddedToStage );
		}
		
		protected function onStageResize(evt:Event):void
		{
			updateUI();
		}
		
		public function updateUI():void{}
		
	}
	
}