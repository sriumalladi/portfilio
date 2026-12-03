package com.convergys.v3.views
{
	import com.convergys.v3.core.IPage;
	import com.convergys.v3.activity.ActivityDataProvider;
	import com.convergys.v3.views.NavDirection;
	import com.convergys.v3.events.As3FActivityEvent;
	
	import flash.utils.Timer;
	import flash.events.TimerEvent;
	import flash.display.MovieClip;
	
	import com.greensock.*;
	import com.greensock.easing.*;

	public class ScrollView extends MovieClip implements  IPage
	{
		
		private var $holder:MovieClip;
		private var $PageData:Array;
		private var $configData:XMLList;
		private var $timer:Timer;
		private var $CurrentPage:Number = 0;
		private var $NextPage:Number = 0;
		private var $PreviousPage:Number = 0;
				
		public function set PageData(pageData:Array){ $PageData = pageData;}
		public function set ConfigData(xmlList:XMLList):void{ $configData = xmlList; }
		
		function ScrollView(){
			$holder = this.getChildByName("_holder") as MovieClip;
			if( $holder == null){
				$holder = new MovieClip();
				$holder.name = "_holder";
				$holder.x = $holder.y = 0;
				this.addChild($holder);
			}
		}
		
		public function getContentHolder():MovieClip{ return $holder; }
		// Shows the specified page.
		public function goTo(pID:Number):void 
		{ 
			if(pID <= $PageData.length -1)
			{ 
				$CurrentPage = pID ; 
				changePage();  
			} 
		}
		
		public function goToNextPage():void{};
		public function goToPreviousPage():void{};
		
		public function initialize():void
		{
			for(var i=0; i< $PageData.length; i++){
				var s:ActivityDataProvider = $PageData[i];
				var clip = s.Loader.content;
				s.IsCompleted = false;
				if($configData.attribute("NavDirection") == NavDirection.LEFT || $configData.attribute("NavDirection") == NavDirection.RIGHT){
					clip.x = i * clip.width;
				}else{
					clip.y = i * clip.height;
				}
			}
			initializeTimer();
		}
		
		// Private methods
		private function initializeTimer():void
		{
			var delay = Number($configData.attribute("Timmer"));
			delay = isNaN( delay ) ? 1000 : delay;  
			
			$timer = new Timer(delay);
			$timer.addEventListener(TimerEvent.TIMER,onTimmerEventHandler);
			
			dispatchEvent(new As3FActivityEvent(As3FActivityEvent.INIT_COMPLETE));
			
			var ap:Boolean = ($configData.attribute("IsAutoPlay") == "1") ? true : false;
			
			if(ap){
				$timer.start();
			}
		}
		
		private function changePage():void
		{
			var delay = Number($configData.attribute("Delay"));
			delay = isNaN( delay ) ? 1 : delay; 
			
			var s:ActivityDataProvider;
			s = $PageData[$CurrentPage];
			var xpos:Number = s.Loader.content.x;
			dispatchEvent(new As3FActivityEvent(As3FActivityEvent.TRANSITION_START));
			TweenLite.to(getContentHolder(), delay, {x: -xpos,y:0 , onComplete:onTransitionComplete ,ease:Cubic.easeInOut});
		}
		
		private function onTimmerEventHandler(evt:TimerEvent){
			$timer.stop();

			if($CurrentPage + 1 >= $PageData.length){
				trace("No Page further..")
			}else{
				$PreviousPage = $CurrentPage;
				$CurrentPage ++;
			}

			//Change the Page
			changePage();
		}
		
		private function onTransitionComplete():void
		{
			dispatchEvent(new As3FActivityEvent(As3FActivityEvent.TRANSITION_COMPLETE));
			if( $CurrentPage + 1  >= $PageData.length ){
				trace("No Page further..")
			}else{
				$NextPage = $CurrentPage + 1;
				checkTimer();
			}
		}
		
		private function checkTimer():void
		{
			$PreviousPage = $CurrentPage
			var ap:Boolean = ($configData.attribute("IsAutoPlay") == "1") ? true : false;
			
			if(ap){
				$timer.start();
			}
		}
		
	}
}