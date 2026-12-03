package com.convergys.v3.TLDGame.character
{
	import flash.display.MovieClip;
	import com.convergys.v3.TLDGame.character.Emotion;
	import com.convergys.v3.TLDGame.character.TLDAgent;
	import com.convergys.v3.TLDGame.TLDGameEvent;
	
	public class TLDAgentGroup
	{
		private var $agentList:Array = new Array();
		
		public function addAgent(agt:TLDAgent){
			$agentList.push(agt);
			agt.addEventListener(TLDGameEvent.EMOTION_CHANGE , onEmChangeHandler);
			agt.addEventListener(TLDGameEvent.EMOTION_FORCE_INCREASE , onEmFcIncHandler);
			agt.addEventListener(TLDGameEvent.EMOTION_FORCE_DECREASE , onEmFcDecHandler);
		}
		
		
		internal function onEmChangeHandler(evt:TLDGameEvent){

			if(evt.params.emotion =="NORMAL" ){
				return;
			}
			
			for(var i=0; i< $agentList.length ;i++ ){
				if(evt.target != $agentList[i]){
					$agentList[i].changeEmotion(evt.params.emotion);
				}
			}
		}
		
		internal function onEmFcIncHandler(evt:TLDGameEvent){

			if(evt.params.emotion =="NORMAL" ){
				return;
			}
			
			for(var i=0; i< $agentList.length ;i++ ){
				if(evt.target != $agentList[i]){
					$agentList[i].forceToHappy();
				}
			}
		}
		
		internal function onEmFcDecHandler(evt:TLDGameEvent){

			if(evt.params.emotion =="NORMAL" ){
				return;
			}
			for(var i=0; i< $agentList.length ;i++ ){
				if(evt.target != $agentList[i]){
					$agentList[i].forceToAngry();
				}
			}
		}
		
	}
}