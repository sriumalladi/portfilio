/**
*  VERSION: 1.0
*  AUTHOR : AJO K JOSE <> ajo.jose@gmail.com
*  DATE: 23-11-2011
* <b>Copyright 2011, Ajo K Jose. All rights reserved.</b> 
**/

package com.convergys.v3.activity
{
	import flash.display.MovieClip;
	import com.convergys.v3.events.As3FActivityEvent;
	import com.convergys.v3.activity.ActivityDataProvider;
	
	import com.greensock.loading.*;
	import com.greensock.events.LoaderEvent;
	import flash.display.Sprite;
	
	/**
	 * <b>Copyright 2011, Ajo K Jose. All rights reserved.</b> 
	 * 
	 * @author Ajo K Jose, ajo.jose@gmail.com / ajo.jose@convergys.com
	 */
	public class InteractivityLoader extends MovieClip
	{
		protected var $XmlItemList:XMLList;
		protected var $ItemElementName:String = "Step";
		protected var $progress:Number = 0;// return the loading progress
		protected var $InteractivityData:Array;
		protected var $isReady:Boolean = false;
		
		
		// Public properties
		public function get IsReady():Boolean { return $isReady; }
		public function get Progress():Number { return $progress; }
		public function get TotalStep():Number{ return $InteractivityData.length };
		public function get InteractivityCount():Number{ return $InteractivityData.length };
		public function get InteractivityData():Array{ return $InteractivityData; };
		public function set ItemElementName(value:String){ $ItemElementName = value;}
		private var queue:LoaderMax;
		
				
		
		public function loadComponents(xmlData:XML):void
		{
			queue = new LoaderMax({name:"mainQueue",onProgress:loadProgressHandler,onComplete:loadCompleteHandler,onError:loadErrorHandler});
			$XmlItemList = xmlData[$ItemElementName];
			$InteractivityData = new Array();
		
			for (var i=0; i< $XmlItemList.length(); i++)
			{
				var tmpStep:XML = $XmlItemList[i];
				var path:String = tmpStep.attribute("path");
				var id:String = tmpStep.attribute("id");
				var clip:MovieClip = getContentHolder()
				var loader:SWFLoader = new SWFLoader(path,{name:id,container:clip,x:0,y:0,estimatedBytes:1048576});
				queue.append( loader );
				//trace("path" + path);
			}
			queue.load();
		}
		
		public function distroy():void
		{
			queue.empty(true,true);
		}
		
		protected function initializeComponents():void
		{
			$isReady = true;
			dispatchEvent(new As3FActivityEvent(As3FActivityEvent.INIT_COMPLETE));
		}
		
		protected function loadProgressHandler(event:LoaderEvent):void
		{
			$progress = event.target.progress;
			dispatchEvent(new As3FActivityEvent(As3FActivityEvent.LOAD_PROGRESS));
		}
		
		protected function loadCompleteHandler(evt:LoaderEvent):void
		{
			//contentHolder.mask = MaskClip;
			var t:LoaderMax = evt.target as LoaderMax;

			for (var i=0; i< $XmlItemList.length(); i++)
			{
				var s:ActivityDataProvider = new ActivityDataProvider();
				var tmpStep:XML = $XmlItemList[i];
				var id:String = tmpStep.attribute("id");
				var ld:SWFLoader = t.getLoader(id) as SWFLoader;
				s.XMLData = tmpStep;
				s.ID = id;
				s.Loader = ld;
				s.IsCompleted = false;
				$InteractivityData.push(s)
				
			}

			dispatchEvent(new As3FActivityEvent(As3FActivityEvent.LOAD_COMPLETE));
			initializeComponents();
		}
		
		
		
		public function getContentHolder():MovieClip
		{
			return new MovieClip();
		}

		protected function loadErrorHandler(event:LoaderEvent):void
		{
			trace("error occured with " + event.target + ": " + event.text);
		}
	}
	
}
