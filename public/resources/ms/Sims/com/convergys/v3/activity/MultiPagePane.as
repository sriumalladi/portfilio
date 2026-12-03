/**
*  VERSION: 1.0
*  AUTHOR : AJO K JOSE <> ajo.jose@gmail.com
*  DATE: 23-11-2011
* <b>Copyright 2011, Ajo K Jose. All rights reserved.</b> 
**/

package com.convergys.v3.activity{
	
	import flash.display.MovieClip
	import flash.events.MouseEvent;
	import flash.media.SoundTransform;
	import flash.display.Sprite;
	import flash.display.DisplayObject;
	
	import com.convergys.v3.events.As3FActivityEvent;
	import com.convergys.v3.activity.ActivityDataProvider;
	import com.convergys.v3.activity.InteractivityLoader;
	import com.convergys.v3.activity.sim.SimMode;
	import com.greensock.*;

	/**
	 * <b>Copyright 2011, Ajo K Jose. All rights reserved.</b> 
	 * 
	 * @author Ajo K Jose, ajo.jose@gmail.com 
	 */
	public class MultiPagePane extends InteractivityLoader
	{
		
		public static const SDI:String = "SDI";
		public static const MDI:String = "MDI";
		
		private var $currentPage:int = -1;
		private var $previousPage:int = -1;
		private var $state:Boolean;
		private var $isLocked:Boolean = false
		private var $mode:String = SimMode.GUID_ME;
		private var $controller:MovieClip;
		private var $paneInterface:String = "MDI";
		private var $mask:Boolean = false;
		
		public function set ShouldMask(value:Boolean){$mask= value;}
		public function get ShouldMask():Boolean{return $mask;}; 
		
		//ABSOLUTTE METHOD - DO NOT USE //
		public function get CurrentStep():Number{ return $currentPage };
		// NEW 
		public function get CurrentPageID():Number{ return $currentPage };
		
		public function get CurrentActivityData():ActivityDataProvider{return $InteractivityData[$currentPage-1] }
		public function set SimMode(value:String):void{$mode = value;setMode();};
		public function set IsLocked(value:Boolean){$isLocked= value; if($isLocked){goto(InteractivityCount);}}
		public function get IsLocked():Boolean{return $isLocked;};
		
		public function set Controller(value:MovieClip){ $controller = value;}
		public function get Controller():MovieClip{return $controller;};
		public function set PaneInterface(value:String){ $paneInterface = value;}
		public function get PaneInterface():String{ return $paneInterface}
		
		private var $trnsCloseDelay:Number = 0.3;
		
		public function set CloseTransitionDelay(value:Number){$trnsCloseDelay = value;}
		
		
		// Class Constructor
		function MultiPagePane(){
			this.stop();
		}
		
		/*
		* set the status of the pane;
		*/
		public function setState(pState:Boolean){
			if(!pState){
				//disabledClip.visible = true;
				//TweenLite.to(disabledClip, 0.5, {alpha:0.75});
			}else{
				//TweenLite.to(disabledClip, 0.5, {alpha:0 , onComplete:completeHandler});
			}
			$state = pState;
		}
		
		public function setPageComplete(evt:As3FActivityEvent = null):void{
			
			if(evt != null && $InteractivityData[$currentPage -1].IsScorable){
				$InteractivityData[$currentPage -1].Score = evt.target.getScore();
				$InteractivityData[$currentPage -1].InteractionData = evt.target.getUserInteraction();
			}
			
			$InteractivityData[$currentPage -1].IsCompleted = true;
			dispatchEvent(new As3FActivityEvent(As3FActivityEvent.PAGE_COMPLETE));
		}
		//setInstruction
		
		protected function setInstruction(evt:As3FActivityEvent):void{
			dispatchEvent(new As3FActivityEvent(As3FActivityEvent.INSTRUCTION_SHOW ,{Text:evt.params.Text}));
		}
		
		protected function setPageClose(evt:As3FActivityEvent):void{
			var st:MovieClip = evt.target as MovieClip; 
			dispatchEvent(new As3FActivityEvent(As3FActivityEvent.CLOSE_START,{pageID:st.ID}));
			TweenLite.to(st, $trnsCloseDelay, {alpha:0 , onComplete:stepCloseHandler , onCompleteParams:[st]});
		}
		
		public function close():void{
			var st:MovieClip = $InteractivityData[$currentPage -1].getClip($ItemElementName);
			dispatchEvent(new As3FActivityEvent(As3FActivityEvent.CLOSE_START,{pageID:st.ID}));
			TweenLite.to(st, $trnsCloseDelay, {alpha:0 , onComplete:stepCloseHandler , onCompleteParams:[st]});
		}
		
		protected function onStartDrag(evt:As3FActivityEvent):void{
			setTopDepth(evt.target as MovieClip);
		}
		
		protected function onMinimizePage(evt:As3FActivityEvent):void{
			//trace("drag"+ evt.target.name);
			//setTopDepth(evt.target as MovieClip);
			var st:MovieClip = evt.target as MovieClip; 
			st.visible = false;
		}
		
		protected function onMaximizePage(evt:As3FActivityEvent):void{
			//trace("drag"+ evt.target.name);
			//setTopDepth(evt.target as MovieClip);
			//var st:MovieClip = evt.target as MovieClip; 
			//st.visible = false;
		}
		
		protected function onRequestPage(evt:As3FActivityEvent):void{
			//var st:MovieClip = evt.target as MovieClip; 
			//st.visible = false;
			dispatchEvent(new As3FActivityEvent(As3FActivityEvent.PAGE_REQUEST,evt.params));
		}
		
		//
		
		/*
		* set the status of the pane;
		*/
		public function setComplete():void
		{
			for(var i=0; i<$InteractivityData.length; i++){
				$InteractivityData[i].IsCompleted = true;
			}
			dispatchEvent(new As3FActivityEvent(As3FActivityEvent.COMPLETE));
		}
		
		
		public function goto(pStep:int){
			if(pStep > InteractivityCount ){
				trace("No more steps");
				return;
			}
			
			if(! $state){
				setState(true);
			}
			
			var st:MovieClip ;
						
			if($currentPage == pStep && $paneInterface == MultiPagePane.SDI ){
				//alreday on same page
				st = $InteractivityData[$currentPage -1].getClip($ItemElementName);
				
				if(st.alpha < 1 ){
					st.visible = true;
					TweenLite.to(st, 0.4, {alpha:1});
					st.Show();
				}
				return;
			}
			
					
			
			$previousPage = $currentPage;
			$currentPage = pStep;
			
			if($paneInterface == MultiPagePane.SDI ){
				if($previousPage != $currentPage &&  $previousPage > 0){
					var prvClip:MovieClip = $InteractivityData[$previousPage -1].getClip($ItemElementName);
					if(prvClip.Hide){
						prvClip.Hide();
					}
					TweenLite.to(prvClip, 0.3, {alpha:0 , onComplete:stepTransCompleteHandler,onCompleteParams:[prvClip]});
				}
			}
						
			st = $InteractivityData[$currentPage -1].getClip($ItemElementName);
			st.visible = true;
			// Manage the depth...
			setTopDepth(st);
			TweenLite.to(st, 0.4, {alpha:1});
			// incase if child want to access any controlls
			if(st.SetController){
				st.SetController(this);
			}
			st.Show();

			dispatchEvent(new As3FActivityEvent(As3FActivityEvent.PAGE_CHANGE));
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
			
			//ToDO: set variable for display area masking..
			if($mask){
				stepHolder.mask = MaskClip;
			}else{
				MaskClip.visible = false;
			}
			
			var initClipCount:Number = 0;
			
			for(var i=0; i< $InteractivityData.length; i++){
				var s:ActivityDataProvider = $InteractivityData[i];
				var st:MovieClip = s.getClip($ItemElementName);
				if(st != null){
					initClipCount += 1;
					st.ID = i;
					st.addEventListener(As3FActivityEvent.COMPLETE,setPageComplete);
					st.addEventListener(As3FActivityEvent.CLOSE,setPageClose);
					st.addEventListener(As3FActivityEvent.DRAG_ITEM , onStartDrag);
					st.addEventListener(As3FActivityEvent.MINIMIZE , onMinimizePage);
					st.addEventListener(As3FActivityEvent.MAXMIZE , onMaximizePage);
					st.addEventListener(As3FActivityEvent.PAGE_REQUEST , onRequestPage);
					st.addEventListener(As3FActivityEvent.INSTRUCTION_SHOW,setInstruction);
					st.alpha = 0;
					st.visible = false;
					
					if(st.initialize){
						st.initialize(s.XMLData);
					}
				}
				s.IsScorable = Boolean(Number($XmlItemList[i].attribute("isScorable")));
			}
			
			if(initClipCount >= $InteractivityData.length ){
				$isReady = true;
				dispatchEvent(new As3FActivityEvent(As3FActivityEvent.INIT_COMPLETE));
			}else{
				trace("initialize for " + ($InteractivityData.length - initClipCount) +" components failed. \nCan not Continue.");
			}
		}
		
		//----------------------------------------------------------------------------
		//  Private Methods..
		//----------------------------------------------------------------------------
		private function setTopDepth(pClip:MovieClip){
			var container:MovieClip = this.getContentHolder();
			container.setChildIndex(pClip.parent.parent,container.numChildren-1);
		}
		
		private function setMode(){
			for(var i=0; i< $InteractivityData.length; i++){
				var st:MovieClip = $InteractivityData[$previousPage -1].getClip($ItemElementName) as MovieClip;
				//st.setSimMode(_mode);
			}
		}
		
		private function completeHandler(){
			//do nothing
			//disabledClip.visible = false;
		}
		
		private function stepTransCompleteHandler(pageClip:MovieClip){
			pageClip.gotoAndStop(1);
			pageClip.visible = false;
			//pageClip.Stop
		}
		
		private function stepCloseHandler(pageClip:MovieClip){
			pageClip.gotoAndStop(1);
			pageClip.visible = false;
			dispatchEvent(new As3FActivityEvent(As3FActivityEvent.CLOSE_COMPLETE,{pageID:pageClip.ID}));
		}
		
		private function onClick(evt:MouseEvent){
			//do nothing
		}
	}
	
}