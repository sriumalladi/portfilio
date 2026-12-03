package com.convergys.v3.activity.slider
{

	import com.convergys.v3.events.As3FActivityEvent;
	import com.convergys.v3.events.ButtonEvent;
	import com.convergys.v3.events.As3FCharEvent;
	
	import com.convergys.v3.activity.MultiPageActivity;
	
	import flash.display.MovieClip;
	import flash.utils.Timer;
	
	import com.greensock.*;
	import com.greensock.easing.*;
	import flash.events.MouseEvent;
	import com.convergys.v3.controls.SelectableButton;
	
	
	
	public class Slider extends MovieClip
	{
		
		public function get TotalPages():Number{ return $View.TotalPages;};
		public function get Progress():Number{ return $View.Progress;}
		
		private var $hasViewInit:Boolean = false;
		
		function Slider()
		{
			//com.convergys.v3.activity.slider.Slider
			//$View
			//btnNext.enabled = false;
			
		}
		
		public function initialize(xmlData:XML):void{
			if($hasViewInit){
				var clip:MovieClip = $View.CurrentInteractivityData.getClip("PageClip");
				if(clip != null && clip.Show){
					//$Coach.Show("NoCoach");
					clip.Show();
				}
			}
		}
		
		public function loadComponents(xmlData:XML):void
		{
			$View.IsAutoPlay = false;
			$View.AcvtClipName = "PageClip";
			$View.loadComponents(xmlData);
			$View.addEventListener(As3FActivityEvent.INIT_COMPLETE,onViewInitHandler);
			$View.addEventListener(As3FActivityEvent.LOAD_PROGRESS,onViewLoadProgress);
			$View.addEventListener(As3FActivityEvent.LOAD_COMPLETE,onViewLoadComplete);
			$View.addEventListener(As3FActivityEvent.TRANSITION_COMPLETE, onPageTransComplete)
			$View.addEventListener(As3FActivityEvent.PAGE_COMPLETE,onPageCompleteHandler);
			//As3FActivityEvent.PAGE_COMPLETE
			btnNext.alpha = 0;
			btnNext.setState(false);
			//As3FCharEvent
			$Coach.addEventListener(As3FCharEvent.TURN_COMPLETE, onTurnCompleteHandler);
			$Coach.addEventListener(As3FCharEvent.TURN_BACK_COMPLETE, onTurnBackCompleteHandler);
		}
		
		public function goToNextPage():void	{}
		
		public function goToPreviousPage():void{}
		
		//--------------------------------------------
		private function onViewInitHandler(evt:As3FActivityEvent):void
		{
			$hasViewInit = true;
			//evt.target.goTo(3);
			this.addEventListener(MouseEvent.MOUSE_MOVE,onMouseMoveHandler);
			btnNext.addEventListener(ButtonEvent.SELECT , onNextHandler);
			dispatchEvent(new As3FActivityEvent(As3FActivityEvent.INIT_COMPLETE));
		}
		
		private function onViewLoadProgress(evt:As3FActivityEvent):void
		{
			dispatchEvent(new As3FActivityEvent(As3FActivityEvent.LOAD_PROGRESS));
		}
		
		private function onViewLoadComplete(evt:As3FActivityEvent):void
		{
			dispatchEvent(new As3FActivityEvent(As3FActivityEvent.LOAD_COMPLETE));
		}
		
		private function onPageCompleteHandler(evt:As3FActivityEvent):void{
			// Check if there is any page after this
			// Show the new Page 
			$Coach.Show("trunBack");
		}
		
		private function onPageTransComplete(evt:As3FActivityEvent):void{
			/*var clip:MovieClip = $View.CurrentInteractivityData.getClip("PageClip");
			if(clip != null && clip.Show){
				clip.Show();
			}
			btnNext.Checked = false;
			btnNext.setState(true);*/
			$Coach.Show("turn");
		}
		
		private function onTurnCompleteHandler(evt:As3FCharEvent):void{
			// Start the Page activity
			var clip:MovieClip = $View.CurrentInteractivityData.getClip("PageClip");
			if(clip != null && clip.Show){
				$Coach.Show("NoCoach");
				clip.Show();
			}
			btnNext.Checked = false;
			btnNext.setState(true);
			//
		}
		
	
		private function onTurnBackCompleteHandler(evt:As3FCharEvent):void{
			// Show the new Page 
			$View.goToNextPage();
		}
		
		private function onMouseMoveHandler(evt:MouseEvent):void
		{
			//dispatchEvent(new As3FActivityEvent(As3FActivityEvent.LOAD_PROGRESS));
			if(btnNext.Checked){
				return;
			}
			
			if(evt.stageX > 750){
				btnNext.setState(true);
				TweenLite.to(btnNext, 0.5, {alpha:1});
			}else{
				TweenLite.to(btnNext, 0.5, {alpha:0});
				btnNext.setState(false);
			}
		}
		
		private function onNextHandler(evt:ButtonEvent):void
		{
			TweenLite.to(btnNext, 0.5, {alpha:0});
			btnNext.setState(false);
			$View.goToNextPage();
		}
		
		

	}
}