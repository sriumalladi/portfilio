package com.convergys.v3.TLDGame
{
	import flash.events.Event;
	
	public class TLDGameEvent extends Event
	{
		public static const EMOTION_CHANGE:String = "onEmotionChange";
		public static const EMOTION_FORCE_INCREASE:String = "onEmotionForceIncrease";
		public static const EMOTION_FORCE_DECREASE:String = "onEmotionForceDecrease";
		
		public static const WALK_COMPLETE:String = "onWalkComplete";
		public static const REQUEST_QUESTION:String = "onReqQuestion";
		public static const AGENT_INTERATCION_COMPLETE:String = "onAgtIntComplete";


		public static const TL_SPEECH_REQUEST:String = "onTLSpeechRequest";
		public static const TL_SPEECH_COMPLETE:String = "onTLSpeechComplete";
		public static const TL_VALIDATION_COMPLETE:String = "onValidationComplete";
		
		public static const TIME_OVER:String = "onTimeOver";
		
		
		public var params:Object;
		
		function TLDGameEvent($type:String,$params:Object=null,$bubbles:Boolean=false,$cancelable:Boolean=false)
		{
			super($type,$bubbles,$cancelable);
			this.params = $params;
		}

		public override function clone():Event
		{
			return new TLDGameEvent(type,this.params,bubbles,cancelable);
		}

		public override function toString():String
		{
			return formatToString("CustomEvent","params","type","bubbles","cancelable");
		}
		
	}
}