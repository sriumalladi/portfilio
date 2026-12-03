package com.convergys.v3.activity.sim
{
	import flash.display.MovieClip;
	import com.convergys.v3.activity.sim.SimStepPane;
	//import com.convergys.v3.activity.sim.SimStepDataProvider;
	//import com.convergys.v3.events.SimEvent;
	import com.convergys.v3.events.ButtonEvent;
	import com.convergys.v3.events.As3FActivityEvent;
	import com.convergys.v3.activity.ActivityDataProvider;
	import com.convergys.v3.activity.assessment.Interaction;

	import com.greensock.*;

	import flash.events.Event;
	import flash.events.TimerEvent;
	import flash.display.MovieClip;
	import flash.external.ExternalInterface;

	public class CallFlowSim extends MovieClip
	{
	
		protected var $StepInfo:XMLList;
		protected var $CurrentStep:int = 0;
		protected var $Attempt:int = 0;
		protected function get SelectionBox():MovieClip{ return selectBox;}
		//
		private var $CurrentActSeq:Array;
		private var $CurrentActId:int = 0;
		private var $Interactions:Array;
		
		
		
		public function get Progress():Number{ return Math.floor(asmtPane.Progress * 100)}
		public function get CurrentStep():Number{ return asmtPane.CurrentStep };
		public function get Interactions():Array {return $Interactions; };
		public function get Attempt():Number{return $Attempt;};
		public function set Attempt(value:Number):void{$Attempt = value;};
		
		private var $score = 0;
		private var $resumeStep = 1;
		
		function CallFlowSim()
		{
			// com.convergys.v3.activity.sim.CallFlowSim
			$Interactions = new Array();
			$btnRetake.addEventListener(ButtonEvent.CLICK , onRetakeHandle);
			$btnRetake.setState(false);
			$btnRetake.visible = false;
		}
		
		public function loadComponents( xmlData:XML):void
		{
			//asmtPane.
			//Agent Simulations
			asmtPane.addEventListener(As3FActivityEvent.LOAD_COMPLETE,comLoadCompleHandler);
			asmtPane.addEventListener(As3FActivityEvent.LOAD_PROGRESS,comLoadProgressHandler);
			asmtPane.addEventListener(As3FActivityEvent.INIT_COMPLETE,comInitCompleHandle);
			asmtPane.Controller = this;
			asmtPane.loadComponents(new XML(xmlData.SimStep.toXMLString()));
			$Attempt = 1;
			//receiveData();
		}
		
		public function initialize(xmlData:XML):void
		{	
			// Strore all the step Info
			$StepInfo = xmlData.Step;
			
			//
			//this.visible = true;
			asmtPane.addEventListener(As3FActivityEvent.PAGE_COMPLETE,stepCompleHandler);
			asmtPane.addEventListener(As3FActivityEvent.PAGE_CHANGE,stepChangeHandler);
			asmtPane.addEventListener(As3FActivityEvent.INSTRUCTION_SHOW,setInstruction);
			// Quize Selection Box
			SelectionBox.addEventListener(ButtonEvent.SELECT, onQizeSelect);
			SelectionBox.addEventListener(As3FActivityEvent.CLOSE_COMPLETE, onQizeClosed);
			SelectionBox.addEventListener(As3FActivityEvent.SUBMIT, onQizeSubmit);
			
			goto(1);
		}
		
		public function goto(pStep:int){
			
			if(pStep > $StepInfo.length()){
				// All the steps are complete...
				if(Attempt < 2){
					$btnRetake.setState(true);
					$btnRetake.visible = true;
				}
			}else{
				instructionPanel.clearInstruction();
				navControl.Text = pStep +" / " + $StepInfo.length();
				//
				$CurrentStep = pStep;
				$CurrentActSeq = new Array();
				$CurrentActId = 0;

				var tmpStep:XML = $StepInfo[$CurrentStep - 1];
				
				for (var i=0; i< tmpStep.children().length(); i++)
				{
					var n = tmpStep.child(i).name();
					
					trace("Steps: "+ n);
					if(n == "Dialog"){
						$CurrentActSeq.push(asmtPane);
						//asmtPane.goto(Number(tmpStep.child("Dialog").attribute("showStep")));
						
					}
					
					if (n == "Question")
					{
						$CurrentActSeq.push(SelectionBox)
					}
				}
				// Show the sim step
				showStep();
			}
		}
		
		//-------------------------------------------------------
		
		protected function setInstruction(evt:As3FActivityEvent):void{
			//dispatchEvent(new As3FActivityEvent(As3FActivityEvent.INSTRUCTION_SHOW ,{Text:evt.params.Text}));
			trace("instruction "+ evt.params.Text);
			instructionPanel.setInstruction(evt.params.Text);
		}
		
		private function proceedToNextInteraction():void
		{
			$CurrentActId += 1;
			if($CurrentActId >= $CurrentActSeq.length){
				goto($CurrentStep + 1);
			}else{
				//$CurrentActSeq[$CurrentActId]
				showStep();
			}
		}
		
		private function showStep():void
		{
			var tmpStep:XML = $StepInfo[$CurrentStep - 1];
			// Activate the first group
			if ($CurrentActSeq[$CurrentActId] == asmtPane){
				asmtPane.setState(true);
				asmtPane.goto(Number(tmpStep.child($CurrentActId).attribute("showStep")));
			}else if ($CurrentActSeq[$CurrentActId] == SelectionBox){
				asmtPane.setState(false);
				SelectionBox.initialize(new XML(tmpStep.child($CurrentActId).toXMLString()));
				selectBox.CloseDelay = 100;
				SelectionBox.Show();
			}
			
		}
		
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
			//TMR.setTimer( Number(tmp[2]));
		}
		
		private function comLoadCompleHandler(evt:Event):void
		{
			dispatchEvent(new As3FActivityEvent(As3FActivityEvent.LOAD_COMPLETE));
		}

		private function comLoadProgressHandler(evt:Event):void
		{
			dispatchEvent(new As3FActivityEvent(As3FActivityEvent.LOAD_PROGRESS));
		}
		
		private function comInitCompleHandle(evt:Event):void
		{
			dispatchEvent(new As3FActivityEvent(As3FActivityEvent.INIT_COMPLETE));
		}
		
		private function stepCompleHandler(evt:As3FActivityEvent):void
		{
			proceedToNextInteraction();
		}
		
		private function stepChangeHandler(evt:As3FActivityEvent)
		{
			dispatchEvent(new As3FActivityEvent(As3FActivityEvent.PAGE_CHANGE));
			//asmtPane.goto(asmtPane.CurrentStep + 1);
			if( asmtPane.CurrentStepData.IsScorable){
				//TMR.startTimer();
			}else{
				//TMR.stopTimer();
			}
		}
		
		
		private function onRetakeHandle(evt:ButtonEvent):void
		{
			Attempt = Attempt + 1;
			$Interactions = new Array();
			$btnRetake.setState(false);
			$btnRetake.visible = false;
			goto(1);
		}
		//------------------------------------------------------------------------------------------------------------
		//                                  Select Box Event Handlers
		//------------------------------------------------------------------------------------------------------------
		protected function onQizeSelect(evt:ButtonEvent):void
		{
		}
		
		protected function onQizeSubmit(evt:As3FActivityEvent):void
		{
			var intra:Interaction = SelectionBox.InteractionData;
			intra.Reason = $StepInfo[$CurrentStep - 1].child($CurrentActId).Reason;
			$Interactions.push(intra);
		}
		
		protected function onQizeClosed(evt:As3FActivityEvent):void
		{
			// over ride as required...
			proceedToNextInteraction();
		}
		
		private function timerCompleteHandler(event:TimerEvent) {
			asmtPane.IsLocked = true;
			//dispatchEvent(new TimerEvent(TimerEvent.TIMER_COMPLETE));
			//asmtPane.setState(false);
			//msgClip.visible = true;
			//TweenLite.to(msgClip, 0.5, {alpha:1});
		}
		
		
	}
}