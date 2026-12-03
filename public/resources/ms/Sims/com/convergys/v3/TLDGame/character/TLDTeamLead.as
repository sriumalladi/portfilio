package com.convergys.v3.TLDGame.character
{
	//import com.convergys.v3.TLDGame.character.Emotion;
	import flash.display.MovieClip;
	import flash.utils.getDefinitionByName;
	
	import com.greensock.*;
	import com.greensock.easing.*;
	
	import com.convergys.v3.TLDGame.TLDGameEvent;
	import com.convergys.v3.events.ButtonEvent;
	
	public class TLDTeamLead extends TLDCharacter
	{
		
		private var $currentLocation:Number = -1;

		function TLDTeamLead(){
			// com.convergys.v3.TLDGame.character.TLDTeamLead
			
		}
		
		override public function createCharacter(characterName:String):void
		{
			var ClassReference:Class = getDefinitionByName(characterName) as Class;
			$charClip = new ClassReference();
			$charClip.x = $charClip.y = 0;
			this.addChild($charClip);
			
			$charClip.addEventListener(TLDGameEvent.WALK_COMPLETE,tlWalkCompleteHandler);
			$charClip.addEventListener(TLDGameEvent.TL_SPEECH_REQUEST,tlSpcReqHandler);
			$charClip.addEventListener(TLDGameEvent.TL_SPEECH_COMPLETE,tlSpcCompleteHandler);
			$charClip.addEventListener(TLDGameEvent.TL_VALIDATION_COMPLETE,tlValCompleteHandler)
		}
		
		public function reset(){
			$currentLocation = -1;
			$charClip.gotoAndStop(1);
		}
		
		public function walkToAgent(pIntID:Number){
			$charClip.goToInteraction(pIntID);
		}
		
		public function proceedToNext(pIntID:Number):void
		{
			trace("TL Locations " + pIntID +"=="+ $currentLocation);
			if($currentLocation == pIntID){
				dispatchEvent(new TLDGameEvent(TLDGameEvent.WALK_COMPLETE));
			}else{
				$currentLocation = pIntID
				$charClip.goToInteraction($currentLocation);
			}
			/*if(pWeightage == 1 || pWeightage == 0){
				
				$currentLocation += 1;
				$charClip.goToInteraction($currentLocation);
			}else if( pWeightage == 2){
				dispatchEvent(new TLDGameEvent(TLDGameEvent.WALK_COMPLETE));
			}else{
				if($currentLocation > 0){
					$currentLocation -= 1;
					$charClip.moveBack($currentLocation)
				}else{
					$currentLocation = 0;
					dispatchEvent(new TLDGameEvent(TLDGameEvent.WALK_COMPLETE));
				}
			}*/
		}
		
		public function validate(pWeightage:Number):void
		{
			if(pWeightage == 1 || pWeightage == 0){
				dispatchEvent(new TLDGameEvent(TLDGameEvent.TL_VALIDATION_COMPLETE));
			}else if( pWeightage == 2){
				dispatchEvent(new TLDGameEvent(TLDGameEvent.TL_VALIDATION_COMPLETE));
			}else{
				if($currentLocation > 0){
					$currentLocation -= 1;
					$charClip.moveBack($currentLocation)
				}else{
					$currentLocation = 0;
					dispatchEvent(new TLDGameEvent(TLDGameEvent.TL_VALIDATION_COMPLETE));
				}
			}
		}
		
		public function goToUpdate(pIntID:Number){
			$charClip.goToUpdate($currentLocation);
			$currentLocation = 0;
		}
		
		private function tlWalkCompleteHandler(evt:TLDGameEvent){
			dispatchEvent(new TLDGameEvent(TLDGameEvent.WALK_COMPLETE));
		}
		
		private function tlValCompleteHandler(evt:TLDGameEvent){
			dispatchEvent(new TLDGameEvent(TLDGameEvent.TL_VALIDATION_COMPLETE));
		}
		
		
		private function tlSpcCompleteHandler(evt:TLDGameEvent){
			dispatchEvent(new TLDGameEvent(TLDGameEvent.TL_SPEECH_COMPLETE));
		}
		
		// USER clicked the speech ICON.
		private function tlSpcReqHandler(evt:TLDGameEvent):void
		{
			dispatchEvent(new TLDGameEvent(TLDGameEvent.TL_SPEECH_REQUEST));
			
		}
	}
}