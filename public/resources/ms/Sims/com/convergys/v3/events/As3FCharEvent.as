package com.convergys.v3.events
{
	import flash.events.Event;
	
	public class As3FCharEvent extends Event
	{
		public static const TURN_COMPLETE:String = "onTurnComplete";
		public static const TURN_BACK_COMPLETE:String = "onTurnBackComplete";
		public static const WALK_START:String = "onWalkStart";
		
		public var params:Object;
		
		function As3FCharEvent($type:String,$params:Object=null,$bubbles:Boolean=false,$cancelable:Boolean=false)
		{
			super($type,$bubbles,$cancelable);
			this.params = $params;
		}

		public override function clone():Event
		{
			return new As3FCharEvent(type,this.params,bubbles,cancelable);
		}

		public override function toString():String
		{
			return formatToString("CustomEvent","params","type","bubbles","cancelable");
		}
		
	}
}