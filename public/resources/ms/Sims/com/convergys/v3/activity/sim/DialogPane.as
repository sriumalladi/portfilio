package com.convergys.v3.activity.sim{
	
	import flash.display.MovieClip
	import flash.events.Event;
	import flash.events.MouseEvent;
	import com.greensock.*;
	import com.convergys.v3.events.SimEvent;
	import com.convergys.v3.activity.sim.SimLoader;
	
	public class DialogPane extends SimLoader
	{
		private var $currentStep:int = 1;
		private var $state:Boolean;
		
		function DialogPane(){
			this.stop();
			disabledClip.buttonMode = false;
			disabledClip.enabled = false;
			disabledClip.addEventListener(MouseEvent.CLICK, onClick);
			disabledClip.alpha = .5;
			setState(false);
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
			//disabledClip.visible = !pState;
			$state = pState;
		}
		
		public function showFeedback(fID:int){
			var st:MovieClip = $InteractivityData[ $currentStep -1].getClip("Step");
			st.showFeedback(fID);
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
			
			var st:MovieClip = $InteractivityData[ $currentStep -1].getClip("Step");
			if(lastStep != $currentStep ){
				$InteractivityData[lastStep -1].getClip("Step").alpha = 0;
				$InteractivityData[lastStep -1].getClip("Step").x = 1016
			}
			st.x = 0;
			st.alpha = 1;
			st.Show();
		}
		
		public override function getContentHolder():MovieClip
		{
			return this.contentHolder;
		}
		
		protected override function initializeComponents():void
		{
			contentHolder.mask = MaskClip;
			for(var i=0; i< $InteractivityData.length; i++){
				var st:MovieClip = $InteractivityData[i].getClip("Step");
				st.addEventListener(SimEvent.STEP_COMPLETE,setComplete);
				if(i>0){
					st.alpha = 0;
					st.x = 1016;
				}
				trace("DLG Name:"+ st.name +"-" + st.parent.name);
				
			}
			dispatchEvent(new SimEvent(SimEvent.INIT_COMPLETE));
		}
		
		
		private function onClick(evt:MouseEvent){
			//do nothing
		}
	}
}