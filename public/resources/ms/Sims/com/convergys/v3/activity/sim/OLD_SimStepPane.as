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
		public function get CurrentStepData():Object{return $stepData[$currentStep-1] }
		public function set SimMode(value:String):void{$mode = value;setMode();};
		public function set IsLocked(value:Boolean){$isLocked= value; if($isLocked){goto(TotalStep);}}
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
			
			if(evt != null && $stepData[$currentStep -1].IsScorable){
				$stepData[$currentStep -1].Score = evt.target.getScore();
				$stepData[$currentStep -1].Interaction = evt.target.getUserInteraction();
			}
			$stepData[$currentStep -1].IsCompleted = true;
			//$stepStatus[$currentStep -1] = true;
			dispatchEvent(new SimEvent(SimEvent.STEP_COMPLETE));
		}
		
		/*
		* set the status of the pane;
		*/
		public function setComplete():void
		{
			for(var i=0; i<$stepData.length; i++){
				$stepData[i].IsCompleted = true;
			}
			dispatchEvent(new SimEvent(SimEvent.SIM_COMPLETE));
		}
		
		public function goto(pStep:int){
			if(pStep > TotalStep ){
				trace("No more steps");
				return;
			}
			
			if(! $state){
				setState(true);
			}
			$previousStep = $currentStep;
			$currentStep = pStep;
			var st:MovieClip = $stepClips[ $currentStep -1];
			
			if($previousStep != $currentStep ){
				TweenLite.to($stepClips[ $previousStep -1], 0.3, {alpha:0 , onComplete:stepTransCompleteHandler});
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
		internal override function getContentHolder():MovieClip
		{
			return this.stepHolder;
		}
		
		internal override function initializeComponents():void
		{
			stepHolder.mask = MaskClip;
			for(var i=0; i< $stepData.length; i++){
				var s:SimStepDataProvider = $stepData[i];
				var st:MovieClip = s.getClip("Step");
				st.addEventListener(SimEvent.STEP_COMPLETE,setStepComplete);
				if(i>0){
					st.alpha = 0;
					st.visible = false;
				}
				s.IsScorable = Boolean(Number($stepInfo[i].attribute("isScorable")));
			}
			dispatchEvent(new SimEvent(SimEvent.INIT_COMPLETE));
		}
		
		//----------------------------------------------------------------------------
		//  Private Methods..
		//----------------------------------------------------------------------------
		private function setMode(){
			for(var i=0; i< $stepClips.length; i++){
				var st:MovieClip = $stepClips[i] as MovieClip;
				//st.setSimMode(_mode);
			}
		}
		
		private function completeHandler(){
			//do nothing
			disabledClip.visible = false;
		}
		
		private function stepTransCompleteHandler(){
			$stepClips[ $previousStep -1].visible = false;
		}
		
		private function onClick(evt:MouseEvent){
			//do nothing
		}
	}
	
}