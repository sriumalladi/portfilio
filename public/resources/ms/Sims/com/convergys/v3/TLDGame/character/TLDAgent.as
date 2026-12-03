package com.convergys.v3.TLDGame.character
{
	import flash.display.MovieClip;
	//import com.convergys.v3.TLDGame.character.Emotion;
	import com.convergys.v3.TLDGame.character.TLDCharacter
	import com.convergys.v3.TLDGame.TLDGameEvent;
	import com.convergys.v3.events.ButtonEvent;
	
	public class TLDAgent extends TLDCharacter
	{
		//com.convergys.v3.TLDGame.Charactor.TLDAgent
		private var $isActive:Boolean = false;
		private var $hasCoachingOpp:Boolean = false;
		
		public function set IsActive(bolValue:Boolean):void{ $isActive = bolValue;};
		public function get IsActive():Boolean{ return $isActive;}
		public function set CoachingOpportunity(bolValue:Boolean):void{ $hasCoachingOpp = bolValue;};
		public function get CoachingOpportunity():Boolean{ return $hasCoachingOpp;}

		
		function TLDAgent(){
			$emotionClip = _emotionClip;
			$charClip = _agentClip;
			setEmotion(Emotion.NULL);
			_questionClip.addEventListener(ButtonEvent.CLICK,QstIconClickHandler);
			_CoaOppClip.addEventListener(ButtonEvent.CLICK,QstIconClickHandler);
			_questionClip.visible = false;
			_questionClip.setState(false);
			_CoaOppClip.visible = false;
			_CoaOppClip.setState(false);
			$charClip.addEventListener(TLDGameEvent.AGENT_INTERATCION_COMPLETE,agtIntCompleteHandler);
		}
		
		public function reset():void
		{
			IsActive = false;
			setEmotion(Emotion.NULL);
		}
		
		
		public function changeEmotion(pFlag:String):void
		{
			//trace("called" + pFlag);
			trace(this.name +" -" + CurrentEmotion +"-"+ IsActive);
			switch(pFlag){
				case "CORRECT":
					
					if(CurrentEmotion == Emotion.NULL){
						setEmotion(Emotion.HAPPY);
					}else{
						if(IsActive){
							setEmotion(Emotion.HAPPY);
						}else{
							raisEmotion(true);
						}
					}
					break;
				case "NORMAL":
					if(CurrentEmotion == Emotion.NULL){
						setEmotion(Emotion.UNSURE);
					}else{
						raisEmotion(false);
					}
					break;
				case "INCORRECT":
					if(CurrentEmotion == Emotion.NULL){
						setEmotion(Emotion.ANGRY);
					}else{
						//
						if(IsActive){
							setEmotion(Emotion.ANGRY);
						}else{
							raisEmotion(false);
						}
					}
					break;
				case "SAD":
					if(CurrentEmotion == Emotion.NULL){
						setEmotion(Emotion.SAD);
					}else{
						if(IsActive){
							setEmotion(Emotion.SAD);
						}else{
							raisEmotion(false);
						}
					}
					break;
			}
			
			if(IsActive){
				dispatchEvent(new TLDGameEvent(TLDGameEvent.EMOTION_CHANGE,{isActive:IsActive,emotion:pFlag}));
				
			}
		}
		
		public function forceToHappy():void
		{
			if($currentEmotion == Emotion.SAD || $currentEmotion == Emotion.ANGRY){
				//$emotionClip.setEmotion(Emotion.UNSURE);
				setEmotion(Emotion.UNSURE);
			}else if($currentEmotion == Emotion.UNSURE){
				//$emotionClip.setEmotion(Emotion.HAPPY);
				setEmotion(Emotion.HAPPY);
			}else{
				//$emotionClip.setEmotion(Emotion.HAPPY);
				setEmotion(Emotion.HAPPY);
			}
			if(IsActive){
				dispatchEvent(new TLDGameEvent(TLDGameEvent.EMOTION_FORCE_INCREASE,{isActive:IsActive}));
				$isActive = false;
			}
		}
		
		public function forceToAngry():void
		{
			if($currentEmotion != Emotion.SAD){
				//$emotionClip.setEmotion(Emotion.ANGRY);
				setEmotion(Emotion.ANGRY);
			}
			
			if(IsActive){
				dispatchEvent(new TLDGameEvent(TLDGameEvent.EMOTION_FORCE_DECREASE,{isActive:IsActive}));
				$isActive = false;
			}
		}
		
		public function activate():void{
			//this.gotoAndPlay("active");
			$isActive = true;
			_agentClip.activate();
		}
		
		public function deActivate():void{
			//this.gotoAndPlay("active");
			$isActive = false;
			_agentClip.deActivate();
		}
		
		public function enableQuestion():void{
			//
			$emotionClip.visible = false;
			if(CoachingOpportunity){
				_CoaOppClip.visible = true;
				_CoaOppClip.setState(true);
			}else{
				_questionClip.visible = true;
				_questionClip.setState(true);
			}
		}
		
		private function raisEmotion(pFlag:Boolean):void
		{
			trace(this.name +" - raisEmotion" + pFlag + "Current " + CurrentEmotion);
			var emID;
			
			if(pFlag){
				if(CurrentEmotion == Emotion.SAD){
					setEmotion( Emotion.UNSURE);
				}else{
					emID = (CurrentEmotion + 1 <= Emotion.HAPPY) ? CurrentEmotion + 1 : Emotion.HAPPY;
					setEmotion( emID);
				}
				
			}else{
				
				if(CurrentEmotion == Emotion.SAD){
					return
				}else{
					emID = (CurrentEmotion - 1 < Emotion.ANGRY ) ? Emotion.ANGRY : CurrentEmotion - 1;
					setEmotion( emID);
				}
				//
			}
		}
		
		private function QstIconClickHandler(evt:ButtonEvent):void
		{
			$emotionClip.visible = true;
			evt.target.visible = false;
			evt.target.setState(false);
			dispatchEvent(new TLDGameEvent(TLDGameEvent.REQUEST_QUESTION));
			
		}
		
		private function agtIntCompleteHandler(evt:TLDGameEvent){
			dispatchEvent(new TLDGameEvent(TLDGameEvent.AGENT_INTERATCION_COMPLETE));
		}
	}
}