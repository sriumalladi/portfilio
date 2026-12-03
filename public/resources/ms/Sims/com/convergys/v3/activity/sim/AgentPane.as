package com.convergys.v3.activity.sim{
	
	import flash.display.MovieClip
	import flash.events.MouseEvent;
	
	import com.greensock.*;
	import com.convergys.v3.events.SimEvent;
	import com.convergys.v3.activity.sim.SimLoader;
	import com.convergys.v3.activity.sim.SimStep;
	import com.convergys.v3.activity.sim.SimMode;
	
	public class AgentPane extends SimLoader
	{
		private var $currentStep:int = 1;
		private var $state:Boolean;
		private var _mode:String = SimMode.GUID_ME;
				
		public function set Mode(value:String):void{_mode = value;setMode();};
		
		function AgentPane(){
			this.stop();
			disabledClip.buttonMode = false;
			disabledClip.enabled = false;
			disabledClip.addEventListener(MouseEvent.CLICK, onClick);
			disabledClip.alpha = .5;
			setState(false);
		}
		

		public function setState(pState:Boolean){
			if(!pState){
				disabledClip.visible = true;
				TweenLite.to(disabledClip, 0.5, {alpha:0.75});
				//this.gotoAndStop(1);
			}else{
				TweenLite.to(disabledClip, 0.5, {alpha:0 , onComplete:completeHandler});
			}
			$state = pState;
			//disabledClip.visible = !pState;
		}
		
		public function setComplete(evt:SimEvent = null):void{
			dispatchEvent(new SimEvent(SimEvent.STEP_COMPLETE));
		}
		
		public function goto(pStep:int){
			if(! $state){
				setState(true);
			}
			var lastStep:int = $currentStep;
			$currentStep = pStep;
			var st:MovieClip = $InteractivityData[$currentStep -1].getClip("Step");
			//$stepClips[ $currentStep -1];
			
			if(lastStep != $currentStep ){
				var lc:MovieClip = $InteractivityData[lastStep -1].getClip("Step");
				lc.alpha = 0;
				lc.y = 473
			}
			st.y = 0;
			st.alpha = 1;
			st.Show();
		}
		
		private function setMode(){
			for(var i=0; i< $InteractivityData.length; i++){
				var st:MovieClip = $InteractivityData[i].getClip("Step");
				if(st.setSimMode){
					st.setSimMode(_mode);
				}
			}
		}
		
		
		private function onClick(evt:MouseEvent){
			//do nothing
		}
		
		private function completeHandler(){
			//do nothing
			disabledClip.visible = false;
		}
		
		public override function getContentHolder():MovieClip
		{
			return this.stepHolder;
		}
		
		protected override function initializeComponents():void
		{
			stepHolder.mask = MaskClip;
			for(var i=0; i< $InteractivityData.length; i++){
				var st:MovieClip = $InteractivityData[i].getClip("Step");
				st.addEventListener(SimEvent.STEP_COMPLETE,setComplete);
				if(i>0){
					
					st.alpha = 0;
					st.y = 473;
				}
				trace("Agt Name:"+ st.name +"-" + st.parent.name +"-"+ st.parent.parent.name);
	
			}
			dispatchEvent(new SimEvent(SimEvent.INIT_COMPLETE));
		}
		
	}
}