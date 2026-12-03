/**
*  VERSION: 1.0
*  AUTHOR : AJO K JOSE <> ajo.jose@gmail.com
*  DATE: 23-11-2011
* <b>Copyright 2011, Ajo K Jose. All rights reserved.</b> 
**/

package com.convergys.v3.activity{
	
	import flash.display.MovieClip
	import flash.events.MouseEvent;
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
		
		private var $currentStep:int = 1;
		private var $previousStep:int = 1;
		private var $state:Boolean;
		private var $isLocked:Boolean = false
		private var $mode:String = SimMode.GUID_ME;
		private var $controller:MovieClip;
		
		public function get CurrentStep():Number{ return $currentStep };
		public function get CurrentStepData():Object{return $InteractivityData[$currentStep-1] }
		public function set SimMode(value:String):void{$mode = value;setMode();};
		public function set IsLocked(value:Boolean){$isLocked= value; if($isLocked){goto(InteractivityCount);}}
		public function get IsLocked():Boolean{return $isLocked;};
		
		public function set Controller(value:MovieClip){ $controller = value;}
		public function get Controller():MovieClip{return $controller;};
		
		
		// Class Constructor
		function MultiPagePane(){
			this.stop();
			//disabledClip.buttonMode = false;
			//disabledClip.enabled = false;
			//disabledClip.addEventListener(MouseEvent.CLICK, onClick);
			//disabledClip.alpha = .5;
			//setState(false);
			//this.visible = false;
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
			
			if(evt != null && $InteractivityData[$currentStep -1].IsScorable){
				$InteractivityData[$currentStep -1].Score = evt.target.getScore();
				$InteractivityData[$currentStep -1].Interaction = evt.target.getUserInteraction();
			}
			
			$InteractivityData[$currentStep -1].IsCompleted = true;
			dispatchEvent(new As3FActivityEvent(As3FActivityEvent.PAGE_COMPLETE));
			
			trace("page completed");
		}
		//setInstruction
		
		protected function setInstruction(evt:As3FActivityEvent):void{
			dispatchEvent(new As3FActivityEvent(As3FActivityEvent.INSTRUCTION_SHOW ,{Text:evt.params.Text}));
		}
		
		protected function setPageClose(evt:As3FActivityEvent):void{
			var st:MovieClip = evt.target as MovieClip; 
			dispatchEvent(new As3FActivityEvent(As3FActivityEvent.CLOSE_START,{pageID:st.ID}));
			TweenLite.to(st, 0.3, {alpha:0 , onComplete:stepCloseHandler , onCompleteParams:[st]});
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
			//$previousStep = $currentStep;
			
			$currentStep = pStep;
						
			var st:MovieClip = $InteractivityData[$currentStep -1].getClip("Step");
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
			//stepHolder.mask = MaskClip;
			MaskClip.visible = false;
			for(var i=0; i< $InteractivityData.length; i++){
				var s:ActivityDataProvider = $InteractivityData[i];
				var st:MovieClip = s.getClip("Step");
				st.ID = i;
				st.addEventListener(As3FActivityEvent.COMPLETE,setPageComplete);
				st.addEventListener(As3FActivityEvent.CLOSE,setPageClose);
				st.addEventListener(As3FActivityEvent.START_DRAG , onStartDrag);
				st.addEventListener(As3FActivityEvent.MINIMIZE , onMinimizePage);
				st.addEventListener(As3FActivityEvent.PAGE_REQUEST , onRequestPage);
				st.addEventListener(As3FActivityEvent.INSTRUCTION_SHOW,setInstruction);
				
				//if(i>0){
					st.alpha = 0;
					st.visible = false;
				//}
				
				if(st.initialize){
					st.initialize(s.XMLData);
				}
				//s.XMLData;
				s.IsScorable = Boolean(Number($XmlItemList[i].attribute("isScorable")));
			}
			dispatchEvent(new As3FActivityEvent(As3FActivityEvent.INIT_COMPLETE));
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
				var st:MovieClip = $InteractivityData[$previousStep -1].getClip("Step") as MovieClip;
				//st.setSimMode(_mode);
			}
		}
		
		private function completeHandler(){
			//do nothing
			//disabledClip.visible = false;
		}
		
		private function stepTransCompleteHandler(){
			$InteractivityData[$previousStep -1].getClip("Step").gotoAndStop(1);
			$InteractivityData[$previousStep -1].getClip("Step").visible = false;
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