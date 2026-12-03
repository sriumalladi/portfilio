package com.convergys.v3.activity.sim
{

	import flash.display.MovieClip;
	import flash.events.Event;
	import com.convergys.v3.events.SimEvent;
	import com.convergys.v3.activity.sim.SimStepDataProvider;

	import com.greensock.loading.*;
	import com.greensock.events.LoaderEvent;

	public class SimLoader extends MovieClip
	{
		protected var $XmlItemList:XMLList;
		protected var $ItemElementName:String = "Step";
		protected var $progress:Number = 0;// return the loading progress
		protected var $InteractivityData:Array;
		
		// Public properties
		public function get Progress():Number { return $progress; }
		public function get TotalStep():Number{ return $InteractivityData.length };
		public function get InteractivityCount():Number{ return $InteractivityData.length };
		public function get InteractivityData():Array{ return $InteractivityData; };
				
		/**
		Load all the sim step swf files provided in xmlData, using greenshock LoaderMax and SWFLoader classes
		It dispath onInitComplete event when all loading is complete.
		
		<simStep>
			<Step id="step01" path="path.swf" />
		</simStep>
		
		*/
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
				var clip:MovieClip = getContentHolder()
				var loader:SWFLoader = new SWFLoader(path,{name:id,container:clip,x:0,y:0,estimatedBytes:245760});
				queue.append( loader );
			}
			queue.load();
		}
		
		protected function initializeComponents():void
		{
			dispatchEvent(new SimEvent(SimEvent.INIT_COMPLETE));
		}

		protected function loadProgressHandler(event:LoaderEvent):void
		{
			$progress = event.target.progress;
			dispatchEvent(new SimEvent(SimEvent.LOAD_PROGRESS));
		}

		protected function loadCompleteHandler(evt:LoaderEvent):void
		{
			//contentHolder.mask = MaskClip;
			var t:LoaderMax = evt.target as LoaderMax;
			for (var i=0; i< $XmlItemList.length(); i++)
			{
				var s:SimStepDataProvider = new SimStepDataProvider();
				var tmpStep:XML = $XmlItemList[i];
				var id:String = tmpStep.attribute("id");
				var ld:SWFLoader = t.getLoader(id) as SWFLoader;
				s.ID = id;
				s.Loader = ld;
				s.IsCompleted = false;
				$InteractivityData.push(s)
			}

			dispatchEvent(new SimEvent(SimEvent.LOAD_COMPLETE));
			initializeComponents();
		}

		
		
		public function getContentHolder():MovieClip
		{
			return new MovieClip();
		}

		function loadErrorHandler(event:LoaderEvent):void
		{
			trace("error occured with " + event.target + ": " + event.text);
		}

	}
}