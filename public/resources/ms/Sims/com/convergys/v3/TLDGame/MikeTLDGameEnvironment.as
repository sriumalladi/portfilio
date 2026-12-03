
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
	import flash.text.TextFieldAutoSize;	
	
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
	
	import com.greensock.*;
	import com.greensock.easing.*;

	public class MikeTLDGameEnvironment extends MovieClip
	{

		//Interaction values
		private var $InteractionWeightage:Array;
		private var $currentInteraction:Number = 0;
		private var $InteractionList:XMLList;
		
		// Update Values
		private var $UpadteList:XMLList;
		private var $UpdatePositions:Array = new Array(3,6);
		private var $currentUpdate:Number = 0;
		private var $currentIntType:String = "INT";
		
		//Coaching Opp
		private var $CacOppList:XMLList;
		private var $CacOppLogicProvider:Array = new Array();
		private var $CacOppPositions:Array = new Array(3,5,8);
		private var $CacOppStatus:Array;
		private var $currentCacOpp:Number = 0;
		private var $CacOppAgtList:Array;
		
		//
		private var $TLPosition:Number = 0;
		private var $ActivityType:String;

		private var $AgentList:Array;
		private var $AvatarID:int = 0;
		
		
		
		private var $AHT:Number = 261;
		private var $ACW:Number = 9;
		private var $Hold:Number = 19;
		
		private var mtf:MarqueeTextField;
		private var $delay:Number = 1000;
		
		
		public function updateTicker(){
			mtf.text = "AHT: " + $AHT + "sec. ACW: "+ $ACW + "sec. Hold: " + $Hold+ "sec  ";
		}

		function MikeTLDGameEnvironment()
		{	
			addToBegugger("TLDGameEnvironment starting.");
			adjustGUI();
		}
		
		function addToBegugger(pvalue:String){
			debugtxt.appendText( "\n"  + pvalue);
		}
		
		public function initialize(xmlData:XML):void
		{
			$InteractionWeightage = new Array();
			$InteractionList = xmlData.Interaction.Question;
			$CacOppList = xmlData.CoachingOpp.Question;
			$UpadteList = xmlData.Update.Question;
			
			SSBox.QuestionField.reSize(500,21);
			SSBox.addEventListener(ButtonEvent.SELECT, onQizeSlectHandler);
			SSBox.addEventListener(As3FActivityEvent.CLOSE_COMPLETE, onQizeCloseHandler);
			//<>
			SSUpdateBox.QuestionField.reSize(500,21);
			SSUpdateBox.addEventListener(ButtonEvent.SELECT, onUpdateSlectHandler);
			//SSUpdateBox.addEventListener(As3FActivityEvent.CLOSE_COMPLETE, onUpdateCloseHandler);
			
			
			
			$TeamLeader.addEventListener(TLDGameEvent.WALK_COMPLETE,tlWalkCompleteHandler);
			$TeamLeader.addEventListener(TLDGameEvent.TL_SPEECH_REQUEST,tlSpeechRequestHandler);
			$TeamLeader.addEventListener(TLDGameEvent.TL_SPEECH_COMPLETE,tlSpcReqCompleteHandler);
			$TeamLeader.addEventListener(TLDGameEvent.TL_VALIDATION_COMPLETE , tlValCompleteHandler);
			
			var Close:Object = new Object();
			Close.y = 662
			
			var Show:Object = new Object();
			Show.y = 274
			
			msgBox.CloseTransition = Close;
			msgBox.ShowTransition = Show;
			//msgBox.alpha = 0;
			msgBox.addEventListener(MessageBox.CLOSE_COMPLETE, onMsgCloseHandler);
			
			var FbKClose:Object = new Object();
			FbKClose.y = -142;
			var FbKShow:Object = new Object();
			FbKShow.y = 22;
			fbkBox.CloseTransition = FbKClose;
			fbkBox.ShowTransition = FbKShow;
			
			createLogic();
			createAgents();
			createCoachingOpp();
			$ActivityType = "INT";
			
			if(xmlData.AvatarSeletion){
				avatarClip.AutoAlign = false;
				avatarClip.initialize(new XML(xmlData.AvatarSeletion.toString()));
				avatarClip.addEventListener(ButtonEvent.SELECT, onAvatarSelectHandler);
			}else{
				//START GAME
				$TeamLeader.proceedToNext($currentInteraction);
				$AgentList[$currentInteraction].activate();
			}
		}
		


		//private methods
		
		private function createCoachingOpp():void
		{
			$CacOppStatus = new Array();
			$CacOppAgtList = new Array();
			
			for(var i=0; i < $CacOppList.length(); i++){
				$CacOppStatus.push(false);
				var agt:TLDAgent = getChildByName("agentC" + i) as TLDAgent;
				if(agt){
					agt.CoachingOpportunity = true
					agt.addEventListener(TLDGameEvent.REQUEST_QUESTION,agentQstReqHandler);
					agt.addEventListener(TLDGameEvent.AGENT_INTERATCION_COMPLETE,agentIntCompleteHandler);
					$CacOppAgtList.push(agt);
				}
			}
		}
		
		private function createLogic():void
		{
			var txt1:String;
			var txt2:String;
			var txt3:String;
			
			txt1 = "Because you have earned Sean’s trust, he has focused on applying your feedback. Your team’s ACW is reduced by 4 seconds.";
			txt2 = "Sean isn’t sure whether to trust you or not but gave you the benefit of the doubt. He put an average amount of effort into applying your feedback. Your team’s ACW is reduced by 2 seconds."
			txt3 ="Because Sean doesn’t trust you, he has put only minimal effort into applying your feedback. Your team’s ACW is reduced by 1 seconds."
			var objCorrect = new Array({Propery:"$ACW", Value:4 ,Text:txt1},{Propery:"$ACW", Value:2 ,Text:txt2},{Propery:"$ACW", Value:1 ,Text:txt3});
			txt1 = "Because you have earned Sean’s trust, he has focused on applying your feedback. Your team’s Hold Time is reduced by 9 seconds.";
			txt2 = "Sean isn’t sure whether to trust you or not but gave you the benefit of the doubt. He put an average amount of effort into applying your feedback. Your team’s Hold Time is reduced by 5 seconds.";
			txt3 = "Because Sean doesn’t trust you, he has put only minimal effort into applying your feedback. Your team’s Hold Time is reduced by 1 second.";
			var objInCorrect = new Array({Propery:"$Hold", Value:9,Text:txt1},{Propery:"$Hold", Value:5,Text:txt2},{Propery:"$Hold", Value:1,Text:txt3});
			var tmp:Array = new Array();
			tmp[0] = objCorrect;
			tmp[1] = objInCorrect;
			$CacOppLogicProvider.push(tmp);
			
			txt1="Because you have earned Fabio’s trust, he has focused on applying your feedback. Your team’s ACW is reduced by 2 seconds.";
			txt2="Fabio isn’t sure whether to trust you or not but gave you the benefit of the doubt. He put an average amount of effort into applying your feedback. Your team’s ACW is reduced by 1 seconds.";
			txt3="Because Fabio doesn’t trust you, he hasn’t put any effort into applying your feedback. Your team’s ACW is increased by 1 second.";
			var objCorrect1 = new Array({Propery:"$ACW", Value:2,Text:txt1},{Propery:"$ACW", Value:1,Text:txt2},{Propery:"$ACW", Value:1,Text:txt3});
			txt1="Because you have earned this Fabio’s trust, he has focused on applying your feedback. Your team’s AHT is reduced by 13 seconds.";
			txt2="Fabio isn’t sure whether to trust you or not but gave you the benefit of the doubt. He put an average amount of effort into applying your feedback. Your team’s AHT is reduced by 10 seconds.";
			txt3="Because Fabio doesn’t trust you, he hasn’t put any effort into applying your feedback. Your team’s AHT is increased by 2 seconds.";
			var objInCorrect1 = new Array({Propery:"$AHT", Value:13,Text:txt1},{Propery:"$AHT", Value:10,Text:txt2},{Propery:"$AHT", Value:2,Text:txt3});
			var tmp1:Array = new Array();
			tmp1[0] = objCorrect1;
			tmp1[1] = objInCorrect1;
			$CacOppLogicProvider.push(tmp1);
			
			txt1="Because you have earned Zoe’s trust, she has focused on applying your feedback. Your team’s ACW is reduced by 3 seconds.";
			txt2="Zoe isn’t sure whether to trust you or not but gave you the benefit of the doubt. She put an average amount of effort into applying your feedback. Your team’s ACW is reduced by 1 seconds.";
			txt3="Because Zoe doesn’t trust you, she hasn’t put any effort into applying your feedback. Your team’s ACW remains the same.";
			var objCorrect2 = new Array({Propery:"$ACW", Value:3,Text:txt1},{Propery:"$ACW", Value:1,Text:txt2},{Propery:"$ACW", Value:0,Text:txt3});
			txt1="Because you have earned this Zoe’s trust, he has focused on applying your feedback. Your team’s AHT is reduced by 16 seconds.";
			txt2="Zoe isn’t sure whether to trust you or not but gave you the benefit of the doubt. She put an average amount of effort into applying your feedback. Your team’s AHT is reduced by 13 seconds.";
			txt3="Because Zoe doesn’t trust you, she has only put minimal effort into applying your feedback. Your team’s AHT is reduced by 1 second.";
			var objInCorrect2 = new Array({Propery:"$AHT", Value:16,Text:txt1},{Propery:"$AHT", Value:13,Text:txt2},{Propery:"$AHT", Value:1,Text:txt3});
			var tmp2:Array = new Array();
			tmp2[0] = objCorrect2;
			tmp2[1] = objInCorrect2;
			$CacOppLogicProvider.push(tmp2);
		}
		
		protected function createAgents(){
			$AgentList = new Array();
			var Ag01:TLDAgentGroup = new TLDAgentGroup();
			var Ag02:TLDAgentGroup = new TLDAgentGroup();
			var Ag03:TLDAgentGroup = new TLDAgentGroup();
			
			for(var i=0; i < $InteractionList.length(); i++){
				var agt:TLDAgent = getChildByName("agent" + i) as TLDAgent;
				if(agt){
					agt.addEventListener(TLDGameEvent.REQUEST_QUESTION,agentQstReqHandler);
					agt.addEventListener(TLDGameEvent.AGENT_INTERATCION_COMPLETE,agentIntCompleteHandler);
					$AgentList.push(agt);
				}
			}
			
			Ag01.addAgent(agent0);
			Ag01.addAgent(agent5);
			Ag01.addAgent(agent8);
			Ag01.addAgent(agentC2);
			Ag01.addAgent(agent10);
			
			Ag02.addAgent(agent1);
			Ag02.addAgent(agent3);
			Ag02.addAgent(agent9);
			Ag02.addAgent(agentC1);
			Ag02.addAgent(agent11);
			
			Ag03.addAgent(agent2);
			Ag03.addAgent(agentC0);
			Ag03.addAgent(agent6);
			Ag03.addAgent(agent4);
			Ag03.addAgent(agent7);

			mtf = new MarqueeTextField();
			//mtf.text = "AHT ";
			mtf.y = 5;
			mtf.marquee(300);
			mtf.defaultTextFormat = new TextFormat("Arial", 16, 0x72FF00,true);
			this.addChild(mtf)
			updateTicker();
			mtf.autoSize = TextFieldAutoSize.LEFT
			mtf.x =  1200 - (mtf.width + 50);
			
			
		}
		//-------------- TL AVATAR EVENT Handlers -------------------------
		private function onAvatarSelectHandler(evt){
			$AvatarID = avatarClip.SelectedIndex;
			$TeamLeader.createCharacter("TLCharClip" + $AvatarID);
			TweenLite.to(avatarClip, 0.5, {alpha:0 , onComplete:onAvatarComplete});
		}
		
		private function onAvatarComplete(){
			avatarClip.visible = false;
			//START GAME
			$TeamLeader.proceedToNext($currentInteraction);
			$AgentList[$currentInteraction].activate();;
		}

		//-------------- TL EVENT Handlers -------------------------
		
		private function tlWalkCompleteHandler(evt:TLDGameEvent){
			//trace("TL walk complete on $TLPosition" + $TLPosition);
			//if($CacOppPositions.indexOf( $TLPosition ) > -1 ){
			if($CacOppPositions[$currentCacOpp] == $TLPosition  ){
				if(! $CacOppStatus[$currentCacOpp ]){
					// Show Coching Index
					$ActivityType = "COP";
					//$currentInteraction -= 1; // need to reduce one
					$CacOppStatus[$currentCacOpp ] = true;
					$CacOppAgtList[$currentCacOpp].enableQuestion();
				}else{
					// Show other question.
					$ActivityType = "INT";
					$AgentList[$currentInteraction].enableQuestion();
				}
				
			}else{
				$ActivityType = "INT";
				$AgentList[$currentInteraction].enableQuestion();
			}
		}
		
		// Fired when one interaction complete...
		private function tlValCompleteHandler(evt:TLDGameEvent){
			if($UpdatePositions[$currentUpdate] == ($currentInteraction + 1)){
				var ind:Number = ($currentUpdate == 0) ? 0:5;
				if($InteractionWeightage[ind] != 3 ){
						SSUpdateBox.initialize($UpadteList[$currentUpdate]);
						SSUpdateBox.CloseDelay = $delay;
						SSUpdateBox.Show();
					}else{
						proceedInteraction();
					}
			}else{
				proceedInteraction();
			}
		}
		
		// Called when user click the update button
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
			if($ActivityType == "COP"){
				SSBox.initialize($CacOppList[$currentCacOpp]);
			}else{
				SSBox.initialize($InteractionList[$currentInteraction]);
			}
			fbkBox.Close();
			SSBox.CloseDelay = $delay;
			SSBox.Show();
		}
		
		private function agentIntCompleteHandler(evt:TLDGameEvent){
			
			/*if($currentIntType == "UPD"){
				$currentIntType = "INT";
				return;
			}
			
			if($currentInteraction == 2 || $currentInteraction == 6 ){
				//TODO
				//$currentIntType = "UPD";
				var qID = ($currentUpdate == 0) ? 15 : 16;
				SSUpdateBox.initialize($InteractionList[qID]);
				SSUpdateBox.CloseDelay = $delay;
				SSUpdateBox.Show();
			}else{
				proceedInteraction();
			}*/
		}
		
		//-------------- INTERACTION EVENT Handlers -------------------------
		private function onQizeSlectHandler(evt:ButtonEvent)
		{
			if($ActivityType == "COP"){
				var em = $CacOppAgtList[$currentCacOpp].CurrentEmotion;
				if( SSBox.SelectedItem.Weightage == 2){
					if( em == Emotion.HAPPY){
						// Happy & Trusting
						this[$CacOppLogicProvider[$currentCacOpp][0][0].Propery] = this[$CacOppLogicProvider[$currentCacOpp][0][0].Propery] - $CacOppLogicProvider[$currentCacOpp][0][0].Value;
						fbkBox.Text = $CacOppLogicProvider[$currentCacOpp][0][0].Text;
					}else if(em == Emotion.ANGRY || em == Emotion.SAD ){
						this[$CacOppLogicProvider[$currentCacOpp][0][1].Propery] = this[$CacOppLogicProvider[$currentCacOpp][0][1].Propery] - $CacOppLogicProvider[$currentCacOpp][0][1].Value;
						fbkBox.Text = $CacOppLogicProvider[$currentCacOpp][0][2].Text;
					}else{
						this[$CacOppLogicProvider[$currentCacOpp][0][2].Propery] = this[$CacOppLogicProvider[$currentCacOpp][0][2].Propery] - $CacOppLogicProvider[$currentCacOpp][0][2].Value;
						fbkBox.Text = $CacOppLogicProvider[$currentCacOpp][0][1].Text;
					}
				}else{
					if(em == Emotion.HAPPY){
						// Happy & Trusting
						this[$CacOppLogicProvider[$currentCacOpp][1][0].Propery] = this[$CacOppLogicProvider[$currentCacOpp][1][0].Propery] - $CacOppLogicProvider[$currentCacOpp][1][0].Value;
						fbkBox.Text = $CacOppLogicProvider[$currentCacOpp][1][0].Text;
					}else if(em == Emotion.ANGRY || em == Emotion.SAD ){
						this[$CacOppLogicProvider[$currentCacOpp][1][1].Propery] = this[$CacOppLogicProvider[$currentCacOpp][1][1].Propery] - $CacOppLogicProvider[$currentCacOpp][1][1].Value;
						fbkBox.Text = $CacOppLogicProvider[$currentCacOpp][1][2].Text;
					}else{
						this[$CacOppLogicProvider[$currentCacOpp][1][2].Propery] = this[$CacOppLogicProvider[$currentCacOpp][1][2].Propery] - $CacOppLogicProvider[$currentCacOpp][1][2].Value;
						fbkBox.Text = $CacOppLogicProvider[$currentCacOpp][1][1].Text;
					}
				}
				fbkBox.Show();
				updateTicker();
			}else{
				if(SSBox.SelectedItem.Weightage == 3 || SSBox.SelectedItem.Weightage == 4){
					$TLPosition = ($TLPosition > 0) ? $TLPosition - 1 : 0;
				}else if(SSBox.SelectedItem.Weightage == 1){
					$TLPosition += 1;
				}
				$InteractionWeightage.push(SSBox.SelectedItem.Weightage);
				$AgentList[$currentInteraction].changeEmotion(getFlag(SSBox.SelectedItem.Weightage));
			}
		}

		private function onQizeCloseHandler(evt:As3FActivityEvent)
		{
			if($ActivityType == "COP"){
				var star:MovieClip = getChildByName("goldStar" + $currentCacOpp) as MovieClip;
				star.gotoAndStop(2);
				$CacOppAgtList[$currentCacOpp].deActivate();
				$currentCacOpp += 1;
				$TLPosition += 1;
				$TeamLeader.validate(1);
			}else{
				$AgentList[$currentInteraction].deActivate();
				$TeamLeader.validate($InteractionWeightage[$currentInteraction]);
			}
			
		}
		
		
		private function onMsgCloseHandler(evt:Event){
			trace("onMsgCloseHandler - reset" );
			$AHT = 261;
			$ACW = 9;
			$Hold = 19;
			$InteractionWeightage = new Array();
			$currentInteraction = 0;
			$TLPosition = 0;
			
			$TeamLeader.reset();
			
			// Reset the CacOpp.
			for(var i=0; i < $CacOppList.length(); i++){
				$CacOppStatus[i] = false;
				var agtc:TLDAgent = getChildByName("agentC" + i) as TLDAgent;
				if(agtc){
					agtc.reset();
				}
				var star:MovieClip = getChildByName("goldStar" + $currentCacOpp) as MovieClip;
				star.gotoAndStop(1);
			}
			
			// Reset Agents
			for(var j=0; j < $InteractionList.length(); j++){
				var agt:TLDAgent = getChildByName("agent" + j) as TLDAgent;
				if(agt){
					agt.reset();
				}
			}
			
			updateTicker();
			
			$TeamLeader.proceedToNext($currentInteraction);
			$AgentList[$currentInteraction].activate();/**/
			
		}
		
		//-------------- UPDATE EVENT Handlers -------------------------
		private function onUpdateSlectHandler(evt:ButtonEvent)
		{
			// Hard coded code ..need to update latter
			if(SSUpdateBox.IsCorrect){
				
				if($currentUpdate == 0){
					$TeamLeader.goToUpdate(0);
					$AgentList[0].activate();
					$AgentList[0].forceToHappy();
					$TLPosition = 0;
				}else{
					$TLPosition =($TLPosition > 0)? $TLPosition-1 : 0;
					$currentUpdate +=1;
					proceedInteraction();
				}
				
			}else{
				if($currentUpdate == 0){
					$AgentList[0].IsActive = true;
					$AgentList[0].forceToAngry();
					$AgentList[0].IsActive = false;
				}else{
					$AgentList[6].IsActive = true;
					$AgentList[6].forceToAngry();
					$AgentList[6].IsActive = false;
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
		
		private function adjustGUI():void
		{
			var w:Number = 1200;
			var h:Number = 650;
			$TitleBG.width = w;
			$FloorBG.width = w;
			$WallBG.width = w;
			$TitleBG.x = $TitleBG.y = 0;
			$FloorBG.x = $WallBG.x = $WallBG.y = 0;
			//$FloorBG.y = stage.stageHeight - $FloorBG.height;
			$FloorBG.height = h - $FloorBG.y;
			$WallBG.height = $FloorBG.y + 3;
			//btnMin.x = btnMax.x = w;
			$Door.y = $FloorBG.y;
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
			//trace($currentInteraction +">"+ $InteractionList.length() +"||"+ $TLPosition);
			if($currentInteraction >= $InteractionList.length() || $TLPosition > 9){
					var msg:String;
					if($TLPosition > 9 && $currentInteraction < $InteractionList.length()){
						if($AHT <= 235 && $ACW <= 5){
							msg = "Congratulations! You have met all of your goals! You reached your desk in "+ $currentInteraction +" interactions, reduced your AHT to "+ $AHT +" seconds, and reduced your ACW to "+ $ACW+" seconds! Great job!";
						}else{
							msg = "Nice try! While you didn’t meet all of your goals, you did meet some. You reduced your AHT to "+ $AHT +" seconds, and reduced your ACW to "+ $ACW+" seconds!. Always remember the importance of trust in the workplace.";
						}
					}else if($TLPosition > 0){
						msg = "Nice try! While you didn’t meet all of your goals, you did meet some. You reduced your AHT to "+ $AHT +" seconds, and reduced your ACW to "+ $ACW+" seconds!. Always remember the importance of trust in the workplace.";
					}else{
						msg = "Unfortunately, you did not meet any of your goals. In the future, try focusing harder on building and sustaining trusting relationships.";
					}
					msgBox.Text = msg;
					msgBox.Show();
					trace(msg);
			}else{
					// continue with next interaction
					//trace(" proceeding interaction " + $currentInteraction +" TL Loc" + $TLPosition);
					$TeamLeader.proceedToNext($TLPosition);
					if($CacOppPositions[$currentCacOpp] == $TLPosition  && ! $CacOppStatus[$currentCacOpp ] ){
						$currentInteraction -= 1;
						$CacOppAgtList[$currentCacOpp].activate();
					}else{
						$AgentList[$currentInteraction].activate();
					}
			}
		}
		
	}
}