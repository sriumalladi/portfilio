package com.convergys.v3.activity.sim
{
	
	import com.convergys.v3.activity.sim.SimStepPane;
	import com.convergys.v3.events.As3FActivityEvent;
	import com.convergys.v3.activity.ActivityDataProvider;
	import com.convergys.v3.controls.CountDownTimer;

	import com.greensock.*;

	import flash.events.Event;
	import flash.events.TimerEvent;
	import flash.display.MovieClip;
	import flash.external.ExternalInterface;

	public class TLDLevel1Sim extends MovieClip
	{
	
		public function get Progress():Number{ return Math.floor(asmtPane.Progress * 100)}
		public function get CurrentStep():Number{ return asmtPane.CurrentStep };
		
		private var $score = 0;
		private var $resumeStep = 1;
		
		function TLDLevel1Sim()
		{
			//this.visible = false;
			//msgClip.alpha = 0;
			//msgClip.visible = false;
			//1800
			TMR.ShowHours = false;
			TMR.setTimer(1800);
		}
		
		public function loadComponents( xmlData:XML):void
		{
			//asmtPane.
			//Agent Simulations
			asmtPane.addEventListener(As3FActivityEvent.LOAD_COMPLETE,activityEventHandler);
			asmtPane.addEventListener(As3FActivityEvent.LOAD_PROGRESS,activityEventHandler);
			asmtPane.addEventListener(As3FActivityEvent.INIT_COMPLETE,activityEventHandler);
			asmtPane.loadComponents(new XML(xmlData.SimStep.toXMLString()));
			receiveData();
		}
		
		public function initialize(xmlData:XML):void
		{
			//
			//this.visible = true;
			asmtPane.addEventListener(As3FActivityEvent.PAGE_COMPLETE,activityEventHandler);
			asmtPane.addEventListener(As3FActivityEvent.PAGE_CHANGE,activityEventHandler);
			TMR.addEventListener(TimerEvent.TIMER_COMPLETE,timerCompleteHandler);
			asmtPane.goto($resumeStep);
		}
		
		public function goto(pStep:int){
			asmtPane.goto(pStep);
		}
		
		//-------------------------------------------------------
		
		private function receiveData():void
		{
			var sd:String = "";
			
			if( ExternalInterface.available ){
				try {
					sd = ExternalInterface.call("TLDGetData");
				} catch(e:Error) {
					trace(e)
				}
			}
			
			if(sd == null || sd == "" || sd == "null" ){
				return;
			}
			var tmp:Array = sd.split("~");
			
			$resumeStep = Number(tmp[0]);
			TMR.setTimer( Number(tmp[2]));
		}
		
		
		private function activityEventHandler(evt:As3FActivityEvent):void{
		
			switch(evt.type){
				case As3FActivityEvent.LOAD_COMPLETE:
					dispatchEvent(new As3FActivityEvent(As3FActivityEvent.LOAD_COMPLETE));
					break;
				
				case As3FActivityEvent.LOAD_PROGRESS:
					dispatchEvent(new As3FActivityEvent(As3FActivityEvent.LOAD_PROGRESS));
					break;
					
				case As3FActivityEvent.INIT_COMPLETE:
					dispatchEvent(new As3FActivityEvent(As3FActivityEvent.INIT_COMPLETE));
					break;
				
				case As3FActivityEvent.PAGE_COMPLETE:
					dispatchEvent(new As3FActivityEvent(As3FActivityEvent.PAGE_COMPLETE));
					var curentPageData:ActivityDataProvider = asmtPane.CurrentStepData as ActivityDataProvider;
					if(curentPageData.IsScorable){
						$score += curentPageData.Score;
						var r:String = (curentPageData.InteractionData.Result) ? "correct" : "incorrect";
						ExternalInterface.call("setInteraction", curentPageData.InteractionData.Description , curentPageData.InteractionData.CorrectResponses , curentPageData.InteractionData.LearnerResponse , r);
						//trace("Interaction.Question :" + curentPageData.InteractionData.Description );
						//trace("Interaction.CorrectResponses :" +curentPageData.InteractionData.CorrectResponses );
						//trace("Interaction.LearnerResponse :" +curentPageData.InteractionData.LearnerResponse );
						//trace("Interaction.Result :"+ curentPageData.InteractionData.Result); 
					};
					// Need to recored step, score,time and interaction
					if( ExternalInterface.available ){
						try {
							ExternalInterface.call("TLDSetData" , asmtPane.CurrentStep , $score ,TMR.CurrentCount );
						} catch(e:Error) {
							trace(e)
						}
					}
					asmtPane.goto(asmtPane.CurrentStep + 1);
					break;
					
				case As3FActivityEvent.PAGE_CHANGE:
					dispatchEvent(new As3FActivityEvent(As3FActivityEvent.PAGE_CHANGE));
					if( asmtPane.CurrentStepData.IsScorable){
						TMR.startTimer();
					}else{
						TMR.stopTimer();
					}
					break;
			}
		
		}
		
		/*
		private function comLoadCompleHandler(evt:Event):void
		{
			dispatchEvent(new SimEvent(SimEvent.LOAD_COMPLETE));
		}

		private function comLoadProgressHandler(evt:Event):void
		{
			dispatchEvent(new SimEvent(SimEvent.LOAD_PROGRESS));
		}
		
		private function comInitCompleHandle(evt:Event):void
		{
			dispatchEvent(new SimEvent(SimEvent.INIT_COMPLETE));
		}
		
		
		private function stepCompleHandler(evt:SimEvent)
		{
			//asmtPane.
			var ssd:SimStepDataProvider = asmtPane.CurrentStepData as SimStepDataProvider;
			if(ssd.IsScorable){
				$score += ssd.Score;
				trace("int" + ssd.Interaction.Question)
				//userInteraction.Question = "";
				//userInteraction.UserSelection = "";
				//userInteraction.Result = "";
			};
			// Need to recored step, score,time and interaction
			if( ExternalInterface.available ){
				try {
					ExternalInterface.call("TLDSetData" , asmtPane.CurrentStep , $score ,TMR.CurrentCount );
				} catch(e:Error) {
					trace(e)
				}
			}
			
			asmtPane.goto(asmtPane.CurrentStep + 1);
		}
		
		private function stepChangeHandler(evt:SimEvent)
		{
			dispatchEvent(new SimEvent(SimEvent.STEP_CHANGE));
			//asmtPane.goto(asmtPane.CurrentStep + 1);
			if( asmtPane.CurrentStepData.IsScorable){
				TMR.startTimer();
			}else{
				TMR.stopTimer();
			}
		}*/
		
		private function timerCompleteHandler(event:TimerEvent) {
			asmtPane.IsLocked = true;
			//dispatchEvent(new TimerEvent(TimerEvent.TIMER_COMPLETE));
			//asmtPane.setState(false);
			//msgClip.visible = true;
			//TweenLite.to(msgClip, 0.5, {alpha:1});
		}
		
		
	}
}