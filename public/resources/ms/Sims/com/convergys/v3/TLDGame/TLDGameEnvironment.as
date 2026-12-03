
package com.convergys.v3.TLDGame
{
	import flash.display.MovieClip;
	import flash.display.Stage;
	import flash.display.StageDisplayState;
	import flash.display.StageAlign;
	import flash.display.StageScaleMode;
	import flash.events.Event;
	import flash.text.TextField;
	import flash.text.TextFormat;
	
	import com.convergys.v3.controls.SelectableButton;
	import com.convergys.v3.events.ButtonEvent;
	import com.convergys.v3.events.As3FActivityEvent;
	import com.convergys.v3.controls.MessageBox;

	import com.convergys.v3.TLDGame.TLDGameEvent;
	import com.convergys.v3.TLDGame.character.TLDTeamLead;
	import com.convergys.v3.TLDGame.character.TLDAgent;
	import com.convergys.v3.TLDGame.character.TLDAgentGroup;
	import com.convergys.v3.TLDGame.character.Emotion;
	import com.convergys.v3.TLDGame.MarqueeTextField;
	
	
	//import com.greensock.*;
	//import com.greensock.easing.*;

	public class TLDGameEnvironment extends MovieClip
	{

		private var $QuestionList:XMLList;
		private var $AgentList:Array;
		private var $currentInteraction:Number = 0;
		private var $currentUpdate:Number = 0;
		private var $currentIntType:String = "INT";
		private var $currentCacOpp:Number = 0;
		
		private var $CacOppLogicProvider:Array = new Array();
		private var $AHT:Number = 261;
		private var $ACW:Number = 15;
		private var $Hold:Number = 19;
		
		private var mtf:MarqueeTextField;
		//private var $updateAgentID:Array = new Array(0,1);
		
		private var $delay:Number = 1000;
		
		
		public function updateTicker(){
			mtf.text = "AHT: " + $AHT + "sec. ACW: "+ $ACW + "sec. Hold: " + $Hold+ "sec  ";
		}

		function TLDGameEnvironment()
		{	
			addToBegugger("TLDGameEnvironment starting.");
			
			/*
			this.stage.addEventListener(Event.RESIZE, onReSizeEvent);
			this.stage.align = StageAlign.TOP_LEFT;
			this.stage.scaleMode = StageScaleMode.NO_SCALE;
			this.stage.displayState = StageDisplayState.FULL_SCREEN;
			addToBegugger("Stage seting completed.");*/
			
			btnMin.addEventListener(ButtonEvent.CLICK,NavBtnClickHandler);
			btnMax.addEventListener(ButtonEvent.CLICK,NavBtnClickHandler);
			createAgents();
			adjustGUI();
			
		}
		
		function addToBegugger(pvalue:String){
			debugtxt.appendText( "\n"  + pvalue);
		}
		
		public function initialize(xmlData:XML):void
		{
			addToBegugger("Called init ");
			//com.convergys.v3.TLDGame.TLDGameEnvironment
			SSBox.QuestionField.reSize(500,21);
			SSBox.addEventListener(ButtonEvent.SELECT, onQizeSlectHandler);
			SSBox.addEventListener(As3FActivityEvent.CLOSE_COMPLETE, onQizeCloseHandler);
			//<>
			SSUpdateBox.QuestionField.reSize(500,21);
			SSUpdateBox.addEventListener(ButtonEvent.SELECT, onUpdateSlectHandler);
			//SSUpdateBox.addEventListener(As3FActivityEvent.CLOSE_COMPLETE, onUpdateCloseHandler);
			
			$QuestionList = xmlData.Question;
			//
			//START the game;
			$TeamLeader.addEventListener(TLDGameEvent.WALK_COMPLETE,tlWalkCompleteHandler);
			$TeamLeader.addEventListener(TLDGameEvent.TL_SPEECH_REQUEST,tlSpeechRequestHandler);
			$TeamLeader.addEventListener(TLDGameEvent.TL_SPEECH_COMPLETE,tlSpcReqCompleteHandler);
			
			createLogic();
			addToBegugger("Requesting walk..");
			$TeamLeader.walkToAgent($currentInteraction);
			$AgentList[$currentInteraction].activate();
			addToBegugger("Requested walk ");
			
		}
		


		//private methods
		
		private function createLogic():void
		{
			
			var objCorrect = new Array({Propery:"$AHT", Value:18},{Propery:"$AHT", Value:10},{Propery:"$AHT", Value:3});
			var objInCorrect = new Array({Propery:"$ACW", Value:7},{Propery:"$ACW", Value:4},{Propery:"$ACW", Value:1});
			var tmp:Array = new Array();
			tmp[0] = objCorrect;
			tmp[1] = objInCorrect;
			$CacOppLogicProvider.push(tmp);
			
			var objCorrect1 = new Array({Propery:"$ACW", Value:8},{Propery:"$ACW", Value:5},{Propery:"$ACW", Value:1});
			var objInCorrect1 = new Array({Propery:"$Hold", Value:9},{Propery:"$Hold", Value:6},{Propery:"$Hold", Value:2});
			var tmp1:Array = new Array();
			tmp1[0] = objCorrect1;
			tmp1[1] = objInCorrect1;
			$CacOppLogicProvider.push(tmp1);
			
			var objCorrect2 = new Array({Propery:"$ACW", Value:6},{Propery:"$ACW", Value:3},{Propery:"$ACW", Value:0});
			var objInCorrect2 = new Array({Propery:"$AHT", Value:19},{Propery:"$AHT", Value:13},{Propery:"$AHT", Value:1});
			var tmp2:Array = new Array();
			tmp2[0] = objCorrect2;
			tmp2[1] = objInCorrect2;
			$CacOppLogicProvider.push(tmp2);
			addToBegugger("logic created ");
			
		}
		
		private function createAgents(){
			addToBegugger("Creating agents... ");
			$AgentList = new Array();
			var Ag01:TLDAgentGroup = new TLDAgentGroup();
			var Ag02:TLDAgentGroup = new TLDAgentGroup();
			var Ag03:TLDAgentGroup = new TLDAgentGroup();
			
			for(var i=0; i < 15; i++){
				var agt:TLDAgent = getChildByName("agent" + i) as TLDAgent;
				if(agt){
					agt.addEventListener(TLDGameEvent.REQUEST_QUESTION,agentQstReqHandler);
					agt.addEventListener(TLDGameEvent.AGENT_INTERATCION_COMPLETE,agentIntCompleteHandler);
					//AGENT_INTERATCION_COMPLETE
					$AgentList.push(agt);
				}
			}
			Ag01.addAgent($AgentList[0]);
			Ag01.addAgent($AgentList[3]);
			Ag01.addAgent($AgentList[6]);
			Ag01.addAgent($AgentList[9]);
			Ag01.addAgent($AgentList[12]);
			
			Ag02.addAgent($AgentList[1]);
			Ag02.addAgent($AgentList[4]);
			Ag02.addAgent($AgentList[7]);
			Ag02.addAgent($AgentList[10]);
			Ag02.addAgent($AgentList[13]);
			
			Ag03.addAgent($AgentList[2]);
			Ag03.addAgent($AgentList[5]);
			Ag03.addAgent($AgentList[8]);
			Ag03.addAgent($AgentList[11]);
			Ag03.addAgent($AgentList[14]);
			
			$AgentList[3].CoachingOpportunity = true;
			$AgentList[8].CoachingOpportunity = true;
			addToBegugger("Agt creation completed ");
			mtf = new MarqueeTextField();
			//mtf.text = "AHT ";
			mtf.y = 5;
			mtf.marquee(300);
			mtf.defaultTextFormat = new TextFormat("_typewriter", 24, 0x000000,true);
			this.addChild(mtf)
			addToBegugger("marquee created ");
			updateTicker();
			mtf.x =  btnMax.x - (mtf.width + 50);
			
			
		}

		//-------------- TL EVENT Handlers -------------------------
		private function tlWalkCompleteHandler(evt:TLDGameEvent){
			$AgentList[$currentInteraction].enableQuestion();
		}
		
		private function tlSpeechRequestHandler(evt:TLDGameEvent){
			// Hard code stuff need to correct latter
			if($currentUpdate == 0){
				$AgentList[0].deActivate();
			}
		}
		
		private function tlSpcReqCompleteHandler(evt:TLDGameEvent){
			// Hard code stuff need to correct latter
			$currentUpdate +=1
			proceedInteraction();
		}
		
		//-------------- AGENT EVENT Handlers -------------------------
		private function agentQstReqHandler(evt:TLDGameEvent){
			SSBox.initialize($QuestionList[$currentInteraction]);
			SSBox.CloseDelay = $delay;
			SSBox.Show();
		}
		
		private function agentIntCompleteHandler(evt:TLDGameEvent){
			
			if($currentIntType == "UPD"){
				$currentIntType = "INT";
				return;
			}
			
			if($currentInteraction == 2 || $currentInteraction == 6 ){
				//TODO
				var qID = ($currentUpdate == 0) ? 15 : 16;
				SSUpdateBox.initialize($QuestionList[qID]);
				SSUpdateBox.CloseDelay = $delay;
				SSUpdateBox.Show();
			}else{
				proceedInteraction();
			}
		}
		
		private function onQizeSlectHandler(evt:ButtonEvent)
		{
			if($AgentList[$currentInteraction].CoachingOpportunity){
				//
				//CoLogic :$ACW 8 , $ACW 5 , $ACW 1
				var em = $AgentList[$currentInteraction].CurrentEmotion;
				if( SSBox.SelectedItem.Weightage == 2){
					if( em == Emotion.HAPPY){
						// Happy & Trusting
						this[$CacOppLogicProvider[$currentCacOpp][0][0].Propery] = this[$CacOppLogicProvider[$currentCacOpp][0][0].Propery] - $CacOppLogicProvider[$currentCacOpp][0][0].Value;
						//updateTicker();
					}else if(em == Emotion.ANGRY || em == Emotion.SAD ){
						this[$CacOppLogicProvider[$currentCacOpp][0][1].Propery] = this[$CacOppLogicProvider[$currentCacOpp][0][1].Propery] - $CacOppLogicProvider[$currentCacOpp][0][1].Value;
					}else{
						this[$CacOppLogicProvider[$currentCacOpp][0][2].Propery] = this[$CacOppLogicProvider[$currentCacOpp][0][2].Propery] - $CacOppLogicProvider[$currentCacOpp][0][2].Value;
					}
				}else{
					if(em == Emotion.HAPPY){
						// Happy & Trusting
						this[$CacOppLogicProvider[$currentCacOpp][1][0].Propery] = this[$CacOppLogicProvider[$currentCacOpp][1][0].Propery] - $CacOppLogicProvider[$currentCacOpp][1][0].Value;
					}else if(em == Emotion.ANGRY || em == Emotion.SAD ){
						this[$CacOppLogicProvider[$currentCacOpp][1][2].Propery] = this[$CacOppLogicProvider[$currentCacOpp][1][2].Propery] - $CacOppLogicProvider[$currentCacOpp][1][2].Value;
					}else{
						this[$CacOppLogicProvider[$currentCacOpp][1][3].Propery] = this[$CacOppLogicProvider[$currentCacOpp][1][3].Propery] - $CacOppLogicProvider[$currentCacOpp][1][3].Value;
					}
				}
				updateTicker();
				$currentCacOpp += 1;
				
			}else{
				$AgentList[$currentInteraction].changeEmotion(getFlag(SSBox.SelectedItem.Weightage));
			}
		}

		private function onQizeCloseHandler(evt:As3FActivityEvent)
		{
			$AgentList[$currentInteraction].deActivate();
		}
		
		
		
		private function onUpdateSlectHandler(evt:ButtonEvent)
		{
			// Hard coded code ..need to update latter
			if(SSUpdateBox.IsCorrect){
				
				if($currentUpdate == 0){
					$currentIntType = "UPD";
					$TeamLeader.goToUpdate(0);
					$AgentList[0].activate();
					$AgentList[0].forceToHappy();
				}else{
					proceedInteraction();
				}
				
			}else{
				if($currentUpdate == 0){
					$AgentList[0].IsActive = true;
					$AgentList[0].forceToAngry();
					//$AgentList[0].IsActivate = false;
				}else{
					$AgentList[6].IsActive = true;
					$AgentList[6].forceToAngry();
				}
				$currentUpdate +=1;
				proceedInteraction();
			}
			SSUpdateBox.Close();
		}

		private function onUpdateCloseHandler(evt:As3FActivityEvent)
		{
			//$AgentList[$currentInteraction].deActivate();
		}

		private function onReSizeEvent(evt:Event):void
		{
			adjustGUI();
		}
		
		private function NavBtnClickHandler(evt:ButtonEvent):void
		{
			if(evt.target.name == "btnMax"){
				stage.displayState = StageDisplayState.FULL_SCREEN;
			}else{
				stage.displayState = StageDisplayState.NORMAL ; 
			}
		}

		private function adjustGUI():void
		{
			var w:int = stage.stageWidth - 34;
			$TitleBG.width = stage.stageWidth;
			$FloorBG.width = stage.stageWidth;
			$WallBG.width = stage.stageWidth;
			$TitleBG.x = $TitleBG.y = 0;
			$FloorBG.x = $WallBG.x = $WallBG.y = 0;
			//$FloorBG.y = stage.stageHeight - $FloorBG.height;
			$FloorBG.height = stage.stageHeight - $FloorBG.y;
			$WallBG.height = $FloorBG.y + 3;
			btnMin.x = btnMax.x = w;
			$Door.y = $FloorBG.y;
			if (stage.displayState == StageDisplayState.FULL_SCREEN)
			{
				btnMax.setState(false);
				btnMin.setState(true);
				btnMax.visible = false;
				btnMin.visible = true;
			}
			else
			{
				btnMax.setState(true);
				btnMin.setState(false);
				btnMin.visible = false;
				btnMax.visible = true;
			}
			
			if(mtf != null){
				mtf.x =  btnMax.x - (mtf.width + 50);
			}
		}
		
		private function getFlag(vlu:Number):String
		{
			var flg:String = "NORMAL";
			switch(vlu){
				case 1:
					flg = "CORRECT";
					break;
				case 2:
					flg = "NORMAL";
					break;
				case 3:
					flg = "INCORRECT";
					break;
				case 4:
					flg = "SAD";
					break;
			}
			return flg;
		}
		
		private function proceedInteraction():void{
				$currentInteraction += 1;
				if($currentInteraction >= 15){
					trace("Game Complete");
				}else{
					// continue with next interaction
					trace(" proceeding interaction " + $currentInteraction);
					$TeamLeader.walkToAgent($currentInteraction);
					$AgentList[$currentInteraction].activate();
				}
		}
		
	}
}