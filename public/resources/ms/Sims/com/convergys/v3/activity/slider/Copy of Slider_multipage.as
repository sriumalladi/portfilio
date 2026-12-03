package com.convergys.v3.activity.slider
{
	import com.convergys.v3.activity.InteractivityLoader;
	import com.convergys.v3.activity.ActivityDataProvider;
	import com.convergys.v3.events.As3FActivityEvent;
	
	import flash.display.MovieClip;
	import flash.display.Sprite;
	import flash.utils.Timer;
	
	import com.greensock.*;
	import com.greensock.easing.*;
	import flash.events.TimerEvent;
	
	
	public class Slider extends InteractivityLoader
	{
		
		protected var $CurrentPage:Number = 0;
		protected var $NextPage:Number = 0;
		protected var $PreviousPage:Number = 0;
		protected var $NavDirection:String = "left";
		protected var $NavDiff:Number = 0;
		protected var $timer:Timer;
		protected var $isAutoPlay:Boolean = true;
		
		public function get TotalPages():Number{ return $InteractivityData.length;};
		
		function Slider()
		{
			
		}
		
		public function goToNextPage():void
		{
			setNavDiff(true);
			$CurrentPage ++;
			changePage();
		}
		
		public function goToPreviousPage():void{
			setNavDiff(false);
			$CurrentPage --;
			changePage();
		}

		
		protected function getNextPageID( pageID:Number ): Number
		{
			if( $NavDirection == "left" || $NavDirection == "up" )
			{
				if( $NavDiff < 0 )
					pageID++;
				else
					pageID--;
			}
			else
			{
				if( $NavDiff > 0 )
					pageID++;
				else
					pageID--;
			}
			return pageID;
		}
		
		private function treat_no( no:Number ): Number
		{
			if( no >= TotalPages ) 
				no = 0;
			if( no < 0 )
				no = TotalPages - 1;
				
			return no;
		}
		
		// Navigation difference.
		private function setNavDiff( isNext:Boolean ): void
		{
			if( isNext )
			{
				$NavDiff = 1;
			
				if( $NavDirection == "up" || $NavDirection == "left" )
					$NavDiff = -1;
			}
			else
			{
				$NavDiff = -1;
			
				if( $NavDirection == "up" || $NavDirection == "left" )
					$NavDiff = 1;
			}
		}
		
		private function set_other_position( clip:Sprite, isNext:Boolean ): void
		{	
			switch( $NavDirection )
			{
				case "left":
					clip.x = clip.width;
					break;
				case "right":
					clip.x = - clip.width;
					break;
				case "up":
					clip.y = clip.height;
					break;
				default:
					clip.y = - clip.height;
					break;
			}
			
			if( !isNext )
			{
				clip.x *= -1;
				clip.y *= -1;
			}
		}
		
		protected function set_third_position( clip:Sprite ): void
		{
			if( $NavDirection == "left" || $NavDirection == "right" )
			{
				if( $NavDiff < 0 )
					clip.x = clip.width;
				else
					clip.x = - clip.width;
			}
			else
			{
				if( $NavDiff < 0 )
					clip.y = clip.height;
				else
					clip.y = - clip.height;
			}
			
			if( clip.x < 0 || clip.y < 0 )
			{
				//left_no = next_no;
				//right_no = previous_no;
			}
			else
			{
				//left_no = previous_no;
				//right_no = next_no;
			}
			// Check the timmer , reset the pages
			checkTimer();
		}
		
		private function positionAlternativeClips(clipID:Number):void
		{
			var s:ActivityDataProvider = $InteractivityData[clipID];
			
			$NextPage = treat_no($CurrentPage + 1);
			$PreviousPage = treat_no($CurrentPage - 1);
			
			if( clipID == $NextPage ){
				set_other_position( s.Loader.content, true );
			}
			else if( clipID == $PreviousPage ){
				set_other_position( s.Loader.content, false );
			}
			
			if( clipID == $CurrentPage )
			{
				positionAlternativeClips($NextPage);
			}
			else if( clipID == $NextPage )
			{
				positionAlternativeClips($PreviousPage);
			}else{
				//Done Loading...
				$PreviousPage = $CurrentPage;
				initializeTimer()
			}
		}
		
		/** TIMER Functions */
		private function initializeTimer():void
		{
			$timer = new Timer(1000);
			$timer.addEventListener(TimerEvent.TIMER,onTimmerEventHandler);
			if($isAutoPlay){
				$timer.start();
			}
		}
		
		private function stopTimer():void
		{
			if($isAutoPlay){
				$timer.reset();
			}
		}
		
		private function checkTimer():void
		{
			//enable_slide( true );
			//photo_on_transit = false;
			$PreviousPage = $CurrentPage
			$NavDiff = 0;
	
			if($isAutoPlay){
				$timer.start();
			}
		}

	
		private function changePage():void
		{
			//photo_on_transit = true;
			$CurrentPage = treat_no( $CurrentPage );
			//enable_slide( false );
			make_transition();
		}
		
		private function make_transition(): void
		{	
			var clip1;
			var clip2;
			var s:ActivityDataProvider = $InteractivityData[$PreviousPage];
			clip1 = s.Loader.content;
			s = $InteractivityData[$CurrentPage];
			clip2 = s.Loader.content;
			
			var temp_x:Number = clip1.x;
			var temp_y:Number = clip1.y;
			
			if( clip2.x > 0  )
				temp_x = - clip1.width;
			else if ( clip2.x < 0 )
				temp_x = clip1.width;
			else if ( clip2.y > 0 )
				temp_y = - clip1.height;
			else if( clip2.y < 0 )
				temp_y = clip1.height;
				
			TweenLite.to(clip1, 4, {x:temp_x,y:temp_y ,ease:Cubic.easeInOut });
			TweenLite.to(clip2, 4, {x:0,y:0 , onComplete:onTransitionComplete, ease:Cubic.easeInOut});
		}
		
		protected function onTransitionComplete():void
		{
			$NextPage = treat_no( getNextPageID( $CurrentPage ) );
			var s:ActivityDataProvider = $InteractivityData[$NextPage];
			set_third_position(s.Loader.content);
		}
		
		
		private function onTimmerEventHandler(evt:TimerEvent){
			$timer.stop();
			setNavDiff(true);
			$PreviousPage = $CurrentPage;
			$CurrentPage ++;
			changePage();
		}
		
		//----------------------------------------------------------------------------
		//  Overrided methods
		//----------------------------------------------------------------------------
		

		override protected function getContentHolder():MovieClip
		{
			return this.stepHolder;
		}
		
		override protected function initializeComponents():void
		{
			//stepHolder.mask = MaskClip;
			for(var i=0; i< $InteractivityData.length; i++){
				var s:ActivityDataProvider = $InteractivityData[i];
				
				if( $NavDirection == "left" || $NavDirection == "right" )
				{
					if( $NavDiff < 0 )
						 s.Loader.content.x =  s.Loader.content.width;
					else
						 s.Loader.content.x = -  s.Loader.content.width;
				}
				else
				{
					if( $NavDiff < 0 )
						 s.Loader.content.y =  s.Loader.content.height;
					else
						 s.Loader.content.y = -  s.Loader.content.height;
				}
				
				if(i==0){
					s.Loader.content.x = s.Loader.content.y = 0;
				}
				//var s:SimStepDataProvider = $stepData[i];
				//var st:MovieClip = s.getClip("Step");
				//st.addEventListener(SimEvent.STEP_COMPLETE,setStepComplete);
				//if(i>0){
					//st.alpha = 0;
					//st.visible = false;
				//}
				//s.IsScorable = Boolean(Number($stepInfo[i].attribute("isScorable")));
			}
			dispatchEvent(new As3FActivityEvent(As3FActivityEvent.INIT_COMPLETE));
			$CurrentPage = 0;
			positionAlternativeClips(0);
		}
	}
}