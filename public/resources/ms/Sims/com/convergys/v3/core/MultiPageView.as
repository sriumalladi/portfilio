
package com.convergys.v3.core
{
	//import com.convergys.v3.activity.InteractivityLoader;
	//import com.convergys.v3.core
	//com.convergys.v3.core.MultiPageView
	import com.convergys.v3.core.IPage;
	import com.convergys.v3.core.MultiPageLoader;
	import com.convergys.v3.views.*;
	import com.convergys.v3.events.As3FActivityEvent;
	
	import flash.display.MovieClip;
	import flashx.textLayout.operations.CompositeOperation;
	import flashx.textLayout.container.ScrollPolicy;
	
	public class MultiPageView extends MovieClip
	{
		private var $View:IPage;
		private var $PageLoader:MultiPageLoader;
		
		function MultiPageView(){
			$View = new ScrollView();
			$PageLoader = new MultiPageLoader();
			this.addChild(getContentHolder());
		}
		// PUBLIC Methods
		public function goTo(pID:Number):void { $View.goTo(pID); }
		public function goToNextPage():void{ $View.goToNextPage();};
		public function goToPreviousPage():void{ $View.goToPreviousPage();};
		public function getContentHolder():MovieClip { return $View.getContentHolder();}
		
		public function loadComponents(xmlData:XML):void
		{
			$PageLoader.ContentHolder = getContentHolder();
			$View.ConfigData = xmlData.Config;
			
			$PageLoader.addEventListener(As3FActivityEvent.LOAD_COMPLETE,onComLoadComplete);
			$PageLoader.loadComponents( xmlData);
			//var xx:XMLList = xmlData.Config;
			//trace("xxx" + xx.attribute("PageInstance"));
		}
		
		
		//Override methods;
		protected function initializeComponents():void
		{
			//$View.PageData = $InteractivityData;
			//$View.initialize();
		}
		
		private function onComLoadComplete(evt:As3FActivityEvent):void
		{
			$View.PageData = $PageLoader.PageData;
			$View.initialize();
		}
		
	}
}


