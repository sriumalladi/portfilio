package com.convergys.v3.events
{
	import flash.events.Event;
	
	public class As3FGameEvent extends Event
	{
		public static const SUCCESS:String = "onSuccess";
		public static const FAILED:String = "onFailed";
		public static const TIMEOUT:String = "onFailed";
		public static const START:String = "onStart";
		public static const ACTION_COMPLETE:String = "onActionComplete";
		public static const COMPLETE:String = "onComplete";
		public static const REQUEST:String = "onRequest";
		public static const RESPOND:String = "onRespond";
		
		
		
		public var params:Object;
		
		function As3FGameEvent($type:String,$params:Object=null,$bubbles:Boolean=false,$cancelable:Boolean=false)
		{
			super($type,$bubbles,$cancelable);
			this.params = $params;
		}

		public override function clone():Event
		{
			return new As3FGameEvent(type,this.params,bubbles,cancelable);
		}

		public override function toString():String
		{
			return formatToString("CustomEvent","params","type","bubbles","cancelable");
		}
		
	}
}