package com.convergys.v3.core
{
	import com.greensock.loading.*;
	import com.greensock.events.LoaderEvent;
	import flash.display.MovieClip;
	import com.convergys.v3.events.As3FActivityEvent;
	import com.convergys.v3.activity.ActivityDataProvider;
	import flash.events.EventDispatcher;
	
	public class MultiPageLoader extends EventDispatcher
	{
		protected var $progress:Number = 0;// return the loading progress
		protected var $InteractivityData:Array;
		protected var $ItemElementName:String = "Step";
		protected var $XmlItemList:XMLList;
		private var $holder:MovieClip;
		
		public function get Progress():Number{ return $progress;}
		public function get TotalPages():Number{ return $InteractivityData.length;};
		public function set ContentHolder(holder:MovieClip):void{ $holder = holder; }
		public function get PageData():Array{ return $InteractivityData;}
		
		public function loadComponents(xmlData:XML):void
		{
			var queue:LoaderMax = new LoaderMax({name:"mainQueue",onProgress:loadProgressHandler,onComplete:loadCompleteHandler,onError:loadErrorHandler});
			$XmlItemList = xmlData[$ItemElementName];
			$InteractivityData = new Array();
		
			for (var i=0; i< $XmlItemList.length(); i++)
			{
				var tmpStep:XML = $XmlItemList[i];
				var path:String = tmpStep.attribute("path");
				var id:String = tmpStep.attribute("id");
				var clip:MovieClip = $holder;
				var loader:SWFLoader = new SWFLoader(path,{name:id,container:clip,x:0,y:0,estimatedBytes:245760});
				queue.append( loader );
			}
			queue.load();
		}
		
		protected function initializeComponents():void
		{
			dispatchEvent(new As3FActivityEvent(As3FActivityEvent.INIT_COMPLETE));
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
				s.ID = id;
				s.Loader = ld;
				s.IsCompleted = false;
				$InteractivityData.push(s)
			}

			dispatchEvent(new As3FActivityEvent(As3FActivityEvent.LOAD_COMPLETE));
			initializeComponents();
		}
		
		protected function loadProgressHandler(event:LoaderEvent):void
		{
			$progress = event.target.progress;
			dispatchEvent(new As3FActivityEvent(As3FActivityEvent.LOAD_PROGRESS));
		}
		
		protected function loadErrorHandler(event:LoaderEvent):void
		{
			trace("error occured with " + event.target + ": " + event.text);
		}
		
	}
	
}