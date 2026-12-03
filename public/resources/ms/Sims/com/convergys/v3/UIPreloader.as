/**
*  VERSION: 1.0
*  AUTHOR : AJO K JOSE <> ajo.jose@gmail.com
*  DATE: 31-07-2013
* <b>Copyright 2013, Ajo K Jose. All rights reserved.</b> 
**/

package com.convergys.v3{
	import flash.events.Event;
	import flash.display.Sprite;
	
	/**
	 * <b>Copyright 2011, Ajo K Jose. All rights reserved.</b> 
	 * 
	 * @author Ajo K Jose, ajo.jose@gmail.com / ajo.jose@convergys.com
	 */
	 
	public class UIPreloader extends Sprite
	{
		public var isLoaded:Boolean = false;
		
		public function set Message(value:String):void
		{
			txtMessage.text = value;
		}
		
		public function UIPreloader() {
			// com.convergys.v3.UIPreloader
			// constructor code
			addEventListener(Event.ADDED_TO_STAGE, onAddedToStage);
		}
		
		public function showProgress(intProgress:Number):void
		{
			load_txt.text = String(intProgress) + "%";
			loader_mc.gotoAndStop(intProgress);
		}
		
		
		
		private function onAddedToStage(evt:Event):void
		{
			removeEventListener(Event.ADDED_TO_STAGE, onAddedToStage);
			addEventListener(Event.ENTER_FRAME, onEnterFrameHandler);
		}
		
		private function onEnterFrameHandler(event:Event) :void {
			var bytestotal = stage.loaderInfo.bytesTotal;
			var bytesloaded = stage.loaderInfo.bytesLoaded;
			var pctLoaded:int = bytesloaded * 100 / bytestotal;
			load_txt.text = String(pctLoaded) + "%";
			loader_mc.gotoAndStop(pctLoaded);
			if (bytesloaded >= bytestotal) {
				removeEventListener(Event.ENTER_FRAME, onEnterFrameHandler);
				isLoaded = true;
				dispatchEvent(new Event(Event.COMPLETE));
			}
		}

	}
	
}
