package com.convergys.v3.activity.sim{
	
	import flash.display.MovieClip
	import flash.events.MouseEvent;
	
	import com.greensock.*;
	import com.convergys.v3.events.SimEvent;
	import com.convergys.v3.activity.sim.SimLoader;
	import com.convergys.v3.activity.sim.SimMode;
	
	public class SimStepPane extends SimLoader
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
		function SimStepPane(){
			this.stop();
			disabledClip.buttonMode = false;
			disabledClip.enabled = false;
			disabledClip.addEventListener(MouseEvent.CLICK, onClick);
			disabledClip.alpha = .5;
			setState(false);
			//this.visible = false;
		}
		
		/*
		* set the status of the pane;
		*/
		public function setState(pState:Boolean){
			if(!pState){
				disabledClip.visible = true;
				TweenLite.to(disabledClip, 0.5, {alpha:0.75});
			}else{
				TweenLite.to(disabledClip, 0.5, {alpha:0 , onComplete:completeHandler});
			}
			$state = pState;
		}
		
		public function setStepComplete(evt:SimEvent = null):void{
			
			if(evt != null && $InteractivityData[$currentStep -1].IsScorable){
				$InteractivityData[$currentStep -1].Score = evt.target.getScore();
				$InteractivityData[$currentStep -1].Interaction = evt.target.getUserInteraction();
			}
			
			$InteractivityData[$currentStep -1].IsCompleted = true;
			dispatchEvent(new SimEvent(SimEvent.STEP_COMPLETE));
		}
		
		/*
		* set the status of the pane;
		*/
		public function setComplete():void
		{
			for(var i=0; i<$InteractivityData.length; i++){
				$InteractivityData[i].IsCompleted = true;
			}
			dispatchEvent(new SimEvent(SimEvent.SIM_COMPLETE));
		}
		
		public function goto(pStep:int){
			if(pStep > InteractivityCount ){
				trace("No more steps");
				return;
			}
			
			if(! $state){
				setState(true);
			}
			$previousStep = $currentStep;
			$currentStep = pStep;
			var st:MovieClip = $InteractivityData[$currentStep -1].getClip("Step");

			if($previousStep != $currentStep ){
				TweenLite.to($InteractivityData[$previousStep -1].getClip("Step"), 0.3, {alpha:0 , onComplete:stepTransCompleteHandler});
			}
			
			st.visible = true;
			TweenLite.to(st, 0.4, {alpha:1});
			// incase if child want to access any controlls
			if(st.SetController){
				st.SetController(this);
			}
			st.Show();
			
			dispatchEvent(new SimEvent(SimEvent.STEP_CHANGE));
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
				var s:SimStepDataProvider = $InteractivityData[i];
				var st:MovieClip = s.getClip("Step");
				st.addEventListener(SimEvent.STEP_COMPLETE,setStepComplete);
				if(i>0){
					st.alpha = 0;
					st.visible = false;
				}
				s.IsScorable = Boolean(Number($XmlItemList[i].attribute("isScorable")));
			}
			dispatchEvent(new SimEvent(SimEvent.INIT_COMPLETE));
		}
		
		//----------------------------------------------------------------------------
		//  Private Methods..
		//----------------------------------------------------------------------------
		private function setMode(){
			for(var i=0; i< $InteractivityData.length; i++){
				var st:MovieClip = $InteractivityData[$previousStep -1].getClip("Step") as MovieClip;
				//st.setSimMode(_mode);
			}
		}
		
		private function completeHandler(){
			//do nothing
			disabledClip.visible = false;
		}
		
		private function stepTransCompleteHandler(){
			$InteractivityData[$previousStep -1].getClip("Step").visible = false;
		}
		
		private function onClick(evt:MouseEvent){
			//do nothing
		}
	}
	
}