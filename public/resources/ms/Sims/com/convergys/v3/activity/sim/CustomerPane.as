package com.convergys.v3.activity.sim{
	
	import flash.display.MovieClip
	import flash.events.Event;
	import flash.events.MouseEvent;
	import flash.geom.Rectangle;
	
	import com.greensock.*;
	import com.convergys.v3.events.SimEvent;
	import com.convergys.v3.activity.sim.SimLoader;
	

	
	public class CustomerPane extends SimLoader
	{
		private var $currentStep:int = 1;
		private var $state:Boolean;
		
		//Events
		public static var STEP_COMPLETE:String = "onStepComplete";
		
		function CustomerPane(){
			this.stop();
			disabledClip.buttonMode = false;
			disabledClip.enabled = false;
			disabledClip.addEventListener(MouseEvent.CLICK, onClick);
			disabledClip.alpha = .5;
			setState(false);
			//contentHolder
		}
		
		public override function getContentHolder():MovieClip
		{
			return this.contentHolder;
		}
		
		protected override function initializeComponents():void
		{
			for(var i=0; i< $InteractivityData.length; i++){
				var st:MovieClip = $InteractivityData[i].getClip("Step");
				st.addEventListener(SimEvent.STEP_COMPLETE,setComplete);
				if(i>0){
					
					st.alpha = 0;
					st.x = 375;
				}
				trace("Agt Name:"+ st.name +"-" + st.parent.name +"-"+ st.parent.parent.name);
	
			}
			dispatchEvent(new SimEvent(SimEvent.INIT_COMPLETE));
		}
		
		public function setState(pState:Boolean){
			if(!pState){
				if($InteractivityData != null ){
					var st:MovieClip = $InteractivityData[ $currentStep -1].getClip("Step");;
					st.gotoAndStop(1);
				}
				
				TweenLite.to(disabledClip, 0.5, {alpha:0.5});
			}else{
				TweenLite.to(disabledClip, 0.5, {alpha:0});
			}
			$state = pState;
		}
		
		public function goto(pStep:int){
			if(! $state){
				setState(true);
			}
			
			var lastStep:int = $currentStep;
			$currentStep = pStep;
			
			var st:MovieClip = $InteractivityData[$currentStep -1].getClip("Step");
			if(lastStep != $currentStep ){
				$InteractivityData[lastStep -1].getClip("Step").alpha = 0;
				$InteractivityData[lastStep -1].getClip("Step").x = 375
			}
			st.x = 15;
			st.alpha = 1;
			st.Show();
		}
		
		public function clearDisplay(){
			//this.gotoAndStop(1);
		}
		
		public function setComplete(evt:SimEvent = null):void{
			dispatchEvent(new SimEvent(SimEvent.STEP_COMPLETE));
		}
		
		
		private function onClick(evt:MouseEvent){

		}
		
	}
}