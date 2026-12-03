package com.convergys.v3.activity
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
	
	
	public class MultiPageActivityTest extends InteractivityLoader
	{
		
		private var $TransitionType:String = "SCORLL";
		protected var $CurrentPage:Number = 0;
		protected var $NextPage:Number = 0;
		protected var $PreviousPage:Number = 0;
		protected var $AcvtClipName:String = "PageClip";
		
		
		protected var $NavDirection:String = "left";
		protected var $NavDiff:Number = 0;
		protected var $timer:Timer;
		protected var $isAutoPlay:Boolean = true;
		
		public function get TotalPages():Number{ return $InteractivityData.length;};
		public function set IsAutoPlay(value:Boolean):void{ $isAutoPlay = value;}
		public function get CurrentInteractivityData():ActivityDataProvider{return $InteractivityData[$CurrentPage] }
		public function set AcvtClipName(value:String){$AcvtClipName = value;}
		
		
		function MultiPageActivityTest(){}
		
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
		
		public function goTo(pageID:Number){
			pageID = treat_no(pageID);
			var isNext:Boolean = (pageID > $CurrentPage)? true : false;
			setNavDiff(isNext);

			var s:ActivityDataProvider = $InteractivityData[pageID];
			set_third_position(s.Loader.content);
			
			$CurrentPage = pageID;
			changePage();
			// buggy ..need to update the possition before tween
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
			if($TransitionType == "SCORLL"){
				if( no >= TotalPages ){
					return TotalPages - 1;
				}
				return no
			}
			
			if( no >= TotalPages ) 
				no = 0;
			if( no < 0 )
				no = TotalPages - 1;
				
			return no;
		}
		
		// Navigation difference.
		private function setNavDiff( isNext:Boolean ): void
		{
			if( isNext ){
				$NavDiff = ( $NavDirection == "up" || $NavDirection == "left" ) ? -1 : 1;
			}else{
				$NavDiff = ( $NavDirection == "up" || $NavDirection == "left" ) ? 1 : -1;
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
			dispatchEvent(new As3FActivityEvent(As3FActivityEvent.INIT_COMPLETE));
			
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
			var s:ActivityDataProvider;
			
			if($TransitionType == "SCORLL"){
				trace("SCORLL"+ $CurrentPage);
				s = $InteractivityData[$CurrentPage];
				var xpos:Number = s.Loader.content.x;
				TweenLite.to(getContentHolder(), 6, {x: -xpos,y:0 , onComplete:onTransitionComplete ,ease:Cubic.easeInOut});
				return;
			}
			
			
			var clip1; // Previous Page - well current display 
			var clip2; // Page to display
			s = $InteractivityData[$PreviousPage];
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
			
			dispatchEvent(new As3FActivityEvent(As3FActivityEvent.TRANSITION_START));
			//,ease:Cubic.easeInOut
			TweenLite.to(clip1, 6, {x:temp_x,y:temp_y ,ease:Cubic.easeInOut });
			TweenLite.to(clip2, 6, {x:0,y:0 , onComplete:onTransitionComplete ,ease:Cubic.easeInOut});
		}
		
		protected function onTransitionComplete():void
		{
			dispatchEvent(new As3FActivityEvent(As3FActivityEvent.TRANSITION_COMPLETE));
			$NextPage = treat_no( getNextPageID( $CurrentPage ) );
			var s:ActivityDataProvider = $InteractivityData[$NextPage];
			set_third_position(s.Loader.content);
			checkTimer();
		}
		
		
		private function onTimmerEventHandler(evt:TimerEvent){
			$timer.stop();
			switch($TransitionType){
				case "SCORLL":
					if($CurrentPage >= TotalPages){
						
					}else{
						$PreviousPage = $CurrentPage;
						$CurrentPage ++;
					}
					
					break;
				case "SLIDE":
					setNavDiff(true);
					$PreviousPage = $CurrentPage;
					$CurrentPage ++;
					break;
			}
			//Change the Page
			changePage();
		}
		
		private function onPageComplete(evt:As3FActivityEvent){
			dispatchEvent(new As3FActivityEvent(As3FActivityEvent.PAGE_COMPLETE));
		}
		
		//----------------------------------------------------------------------------
		//  Overrided methods
		//----------------------------------------------------------------------------
		

		override public function getContentHolder():MovieClip
		{
			return this.stepHolder;
		}
		
		override protected function initializeComponents():void
		{
			//stepHolder.mask = MaskClip;
			/*
			for(var i=0; i< $InteractivityData.length; i++){
				var s:ActivityDataProvider = $InteractivityData[i];
				var clip:MovieClip = s.getClip($AcvtClipName);
				if(clip != null){
					clip.addEventListener(As3FActivityEvent.COMPLETE,onPageComplete);
				}
				
				
				//if(i==0){
					//s.Loader.content.x = s.Loader.content.y = 0;
				//}else{
					//set_third_position(s.Loader.content);
				//}
			}
			$CurrentPage = 0;
			//positionAlternativeClips(0);
			*/
			setScorllClipPositions();
		}
		
		//-------------------------------------------------------------
		private function setScorllClipPositions():void{
			for(var i=0; i< $InteractivityData.length; i++){
				var s:ActivityDataProvider = $InteractivityData[i];
				var clip = s.Loader.content;
				if( $NavDirection == "left" || $NavDirection == "right" )
				{
					clip.x = i * clip.width;
				}else{
					clip.y = i * clip.height;
				}
			}
			
			initializeTimer();
		}
		//-------------------------------------------------------------
	}
}