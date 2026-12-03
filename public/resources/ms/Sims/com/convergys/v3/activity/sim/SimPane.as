package com.convergys.v3.activity.sim
{

	import flash.display.MovieClip;
	import flash.events.Event;

	import com.convergys.v3.activity.sim.AgentPane;
	import com.convergys.v3.activity.sim.DialogPane;
	import com.convergys.v3.activity.assessment.SingleSelectPopup;
	import com.convergys.v3.activity.assessment.MultiSelectPopup;
	import com.convergys.v3.activity.sim.SlidingCustomerPane;
	import com.convergys.v3.activity.sim.CustomerPane;
	import com.convergys.v3.activity.sim.CoachPane;
	import com.convergys.v3.events.SimEvent;
	import com.convergys.v3.activity.sim.SimMode;

	public class SimPane extends MovieClip
	{
		private var $stepInfo:XMLList;
		private var $currentStep:int = 0;
		private var $currentSeq:Array;
		private var $currentActivity:int = 0;
		private var $score:Number ;
		private var $totalAsmt:Number;
		private var $attempt:Number

		private var _cusLoaded:Boolean = false;
		private var _agtLoaded:Boolean = false;
		private var _dlgLoaded:Boolean = false;
		private var _mode:String = SimMode.GUID_ME;

		private var $progress:Number = 1;

		public function get CurrentStep():int{ return $currentStep;}
		public function get Progress():Number{ return getLoadingProgress();}
		public function set Mode(value:String):void{_mode = value; setMode();};
		public function get Mode():String{return _mode;};
		
		public function get Attempt():Number{return $attempt;};
		public function set Attempt(value:Number):void{$attempt = value;};
		

		//Events
		public static var STEP_CHANGE:String = "onStepChange";


		function SimPane()
		{
			this.visible = false;
			$score = 0;
			$totalAsmt = 0;
			$attempt = 1
		}

		public function initialize(xmlData:XML):void
		{
			this.visible = true;
			$stepInfo = xmlData.Step;
			DlgPane.addEventListener(SimEvent.STEP_COMPLETE , comCompleHandler);
			//SINGLE SELECT
			SSPane.addEventListener(SingleSelectPopup.CLOSE_COMPLETE,comCompleHandler);
			SSPane.addEventListener(SingleSelectPopup.COMPLETE,ssCompleHandler);
			SSPane.addEventListener(SingleSelectPopup.SELECT,comSelectHandler);
			//MULTI SELECT
			MSPane.addEventListener(MultiSelectPopup.CLOSE_COMPLETE,comCompleHandler);
			AgtPane.addEventListener(SimEvent.STEP_COMPLETE,comCompleHandler);
			//COACH PANE
			ChPane.addEventListener(SimEvent.STEP_COMPLETE,comCompleHandler);
			ChPane.addEventListener(CoachPane.TRYAGAIN,retakeHandler);
			
			SldCusPane.addEventListener(SlidingCustomerPane.STEP_COMPLETE,comCompleHandler);
			
			//
			goto(1);
		}

		public function loadComponents( xmlData:XML):void
		{
			//Agent Simulations
			AgtPane.addEventListener(SimEvent.LOAD_COMPLETE,comLoadCompleHandler);
			AgtPane.addEventListener(SimEvent.LOAD_PROGRESS,comLoadProgressHandler);
			AgtPane.loadComponents(new XML(xmlData.SimStep.toXMLString()));
			//Customer Simulations;
			var CP:CustomerPane = SldCusPane.Content;
			CP.addEventListener(SimEvent.LOAD_COMPLETE, comLoadCompleHandler);
			CP.addEventListener(SimEvent.LOAD_PROGRESS, comLoadProgressHandler);
			CP.loadComponents(new XML(xmlData.AnimStep.toXMLString()));
			// Agent Customer Dialog
			DlgPane.addEventListener(SimEvent.LOAD_COMPLETE,comLoadCompleHandler);
			DlgPane.addEventListener(SimEvent.LOAD_PROGRESS,comLoadProgressHandler);
			DlgPane.loadComponents(new XML(xmlData.DialogStep.toXMLString()));
		}

		public function setState(pState:Boolean)
		{
			$currentSeq = new Array();
			DlgPane.setState(pState);
			SSPane.setState(pState);
			MSPane.setState(pState);
			AgtPane.setState(pState);
			ChPane.setState(pState);
			SldCusPane.setState(pState);
			TPane.setState(pState);
		}

		public function goto(step:int):void
		{
			if (step > $stepInfo.length())
			{
				//trace("oops no more step");
				
				ChPane.setState(false);
				//Show summary and assmt Start
				var p:Number = 0;
				
				if(_mode == SimMode.GUID_ME){
					ChPane.ShowFrame("Start");
				}else{
					// User is in assmt mode show feedback
					p = ($score/$totalAsmt)*100;
					//trace("SCORE : " + p  +" Attempt: " + $attempt);
					if(p >= 80){
						ChPane.ShowFrame("Complete");
					}else if(p <= 80 && $attempt <= 1){
						ChPane.ShowFrame("Retake");
					}else if($attempt >= 2 && p <= 80){
						ChPane.ShowFrame("Fail");
					}
					
				}
				dispatchEvent(new SimEvent(SimEvent.SIM_COMPLETE,{Mode: _mode ,Attempt:$attempt ,Score: p }));
				return;
			}

			setState(false);

			$currentStep = step;
			$currentSeq = new Array();
			$currentActivity = 0;
			//trace($stepInfo[$currentStep - 1]);
			var tmpStep:XML = $stepInfo[$currentStep - 1];

			for (var i=0; i< tmpStep.children().length(); i++)
			{
				var n = tmpStep.child(i).name();

				if (n == "Dialog")
				{
					$currentSeq.push(DlgPane);
				}
				if (n == "UserInteraction")
				{
					$currentSeq.push(AgtPane);
				}

				if (n == "Question")
				{
					if (tmpStep.child(i).attribute("type") == "single")
					{
						$totalAsmt += 1;
						SSPane.initialize(new XML(tmpStep.Question.toXMLString()));
						$currentSeq.push(SSPane);
					}
					else
					{
						MSPane.initialize(new XML(tmpStep.Question.toXMLString()));
						$currentSeq.push(MSPane);
					}
				}
				if (n == "CustomerPane")
				{
					$currentSeq.push(SldCusPane);
				}

				if (n == "CoachPane")
				{
					$currentSeq.push(ChPane);
				}

				if (n == "Tip")
				{
					TPane.Text = tmpStep.child(i).Text;
					TPane.Show();
				}

			}

			if ($currentSeq[$currentActivity] == AgtPane)
			{
				AgtPane.goto(Number(tmpStep.child("UserInteraction").attribute("showStep")));
			}
			else if ($currentSeq[$currentActivity] == SldCusPane)
			{
				SldCusPane.goto(Number(tmpStep.child("CustomerPane").attribute("showStep")));
			}
			else if ($currentSeq[$currentActivity] == DlgPane)
			{
				DlgPane.goto(Number(tmpStep.child("Dialog").attribute("showStep")));
			}
			else
			{
				$currentSeq[$currentActivity].goto($currentStep);
			}
			dispatchEvent(new Event("onStepChange"));
		}

		private function getLoadingProgress():Number
		{
			var CP:CustomerPane = SldCusPane.Content;
			var obt = (CP.Progress * 100) + (AgtPane.Progress * 100) + (DlgPane.Progress* 100) ;
			
			var p:Number = (obt/300)*100;
			return Math.floor(p);
		}

		private function comLoadCompleHandler(evt:Event):void
		{
			// Need to work on this...
			trace(evt.target.name);
			if (evt.target.name == "AgtPane")
			{
				_agtLoaded = true;
			}

			if (evt.target.name == "DlgPane")
			{
				_dlgLoaded = true;
			}
			if (evt.target.name == "CusPane")
			{
				_cusLoaded = true;
			}
			if (_cusLoaded && _agtLoaded && _dlgLoaded)
			{
				dispatchEvent(new SimEvent(SimEvent.LOAD_COMPLETE));
			}
		}

		private function comLoadProgressHandler(evt:Event):void
		{
			//trace("Progress:" + evt.target.name);
			dispatchEvent(new SimEvent(SimEvent.LOAD_PROGRESS));
		}




		private function comCompleHandler(evt:Event)
		{
			$currentActivity +=  1;

			if ($currentActivity >= $currentSeq.length)
			{
				goto($currentStep + 1);
			}
			else
			{
				var tmpStep:XML = $stepInfo[$currentStep - 1];

				if ($currentSeq[$currentActivity] == AgtPane)
				{
					AgtPane.goto(Number(tmpStep.child("UserInteraction").attribute("showStep")));
				}
				else if ($currentSeq[$currentActivity] == SldCusPane)
				{
					SldCusPane.goto(Number(tmpStep.child("CustomerPane").attribute("showStep")));
				}
				else if ($currentSeq[$currentActivity] == DlgPane)
				{
					DlgPane.goto(Number(tmpStep.child("Dialog").attribute("showStep")));
				}
				else
				{
					$currentSeq[$currentActivity].goto($currentStep);
				}
			}
		}

		private function comSelectHandler(evt:Event)
		{
			//if($currentSeq[$currentActivity -1]== DlgPane){
			//	trace("show feedback " + _mode );
			//if(_mode != SimMode.TEST_ME){
				DlgPane.showFeedback(SSPane.SelectedIndex);
			//}
		}
		
		private function ssCompleHandler(evt:Event)
		{
			if(_mode == SimMode.TEST_ME){
				$score += evt.target.Score;
			}
		}
		
		private function retakeHandler(evt:Event)
		{
			//if(_mode == SimMode.TEST_ME){
			//	$score += evt.target.Score;
			//}
			$score = 0;
			$totalAsmt = 0;
			$attempt += 1;
			goto(4);
		}
		
		private function setMode(){
			AgtPane.Mode = _mode;
			$score = 0;
			$totalAsmt = 0;
		}

	}
}