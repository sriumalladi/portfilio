
/**
*  VERSION: 1.0
*  AUTHOR : AJO K JOSE <> ajo.jose@gmail.com
*  DATE: 16-04-2013
* <b>Copyright 2013, Ajo K Jose. All rights reserved.</b> 
**/


package com.convergys.v3.activity{
	
	import com.convergys.v3.events.As3FActivityEvent;
	import com.convergys.v3.events.ButtonEvent;
	import com.convergys.v3.activity.ActivityDataProvider;
	import com.convergys.v3.activity.InteractivityLoader;
	import com.convergys.v3.controls.As3FButton;
	
	import flash.display.MovieClip;
	
	import com.greensock.*;
import com.greensock.easing.*;
	
	public class Accordion extends InteractivityLoader
	{
		
		private var $currentPage:int = 1;
		public function get CurrentPage():Number{ return $currentPage };
		public function get CurrentPageData():Object{return $InteractivityData[$currentPage] }
		
		private var $controller:MovieClip;
		public function set Controller(value:MovieClip){ $controller = value;}
		public function get Controller():MovieClip{return $controller;};
		
		function Accordion(){
			
		}
		
		
		public function goto(pStep:int){
			if(pStep >= InteractivityCount ){
				trace("No more steps");
				return;
			}
			
			$currentPage = pStep;
			
			for(var i=0; i< $InteractivityData.length; i++){
				var s:ActivityDataProvider = $InteractivityData[i];
				var st:MovieClip = s.getClip("Step");
				var btn:MovieClip = this["Acdn"+i];
				
				if( i <= $currentPage ){
					TweenLite.to(st, .5, {x:(i * 70)+70, ease:Expo.easeInOut});
					TweenLite.to(btn, .5, {x:i * 70, ease:Expo.easeInOut});
				}else{
					TweenLite.to(st, .5, {x:450 +(i * 70)+70, ease:Expo.easeInOut});
					TweenLite.to(btn, .5, {x:450+(i * 70), ease:Expo.easeInOut});
				}
			}
			
		}
		
		//----------------------------------------------------------------------------
		//  Overrided methods
		//----------------------------------------------------------------------------
		override public function getContentHolder():MovieClip
		{
			return this.stepHolder;
		}
		
		protected override function initializeComponents():void
		{
			stepHolder.mask = MaskClip;
			for(var i=0; i< $InteractivityData.length; i++){
				var s:ActivityDataProvider = $InteractivityData[i];
				var st:MovieClip = s.getClip("Step");
				var btn:As3FButton = this["Acdn"+i] as As3FButton
				//st.addEventListener(As3FActivityEvent.COMPLETE,setPageComplete);
				//st.addEventListener(As3FActivityEvent.CLOSE,setPageClose);
				//st.addEventListener(As3FActivityEvent.INSTRUCTION_SHOW,setInstruction);
				st.x = (i * 70)+70;
				btn.ID = i;
				btn.x = (i * 70);
				btn.y = 0;
				btn.addEventListener(ButtonEvent.CLICK , onAcdnButtonClick);
				
				s.IsScorable = Boolean(Number($XmlItemList[i].attribute("isScorable")));
			}
			
			dispatchEvent(new As3FActivityEvent(As3FActivityEvent.INIT_COMPLETE));
			goto(0);
		}
		
		//
		
		private function onAcdnButtonClick(evt:ButtonEvent):void
		{
			goto(evt.target.ID);
		}
		
	}
}