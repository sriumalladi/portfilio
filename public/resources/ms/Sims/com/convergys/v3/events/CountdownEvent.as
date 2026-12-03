package com.convergys.v3.events
{
	import flash.events.Event;
	
	/**
	 * ...
	 * @author Ajo K Jose
	 */
	public class CountdownEvent extends Event 
	{
		public static const COUNTDOWN_UPDATE:String = "countdownUpdate";
		public static const COUNTDOWN_COMPLETE:String = "countdownComplete";
		
		public var params:Object;
		
		public function CountdownEvent(type:String,$params:Object=null, bubbles:Boolean=false, cancelable:Boolean=false) 
		{ 
			super(type, bubbles, cancelable);
			this.params = $params;
		} 
		
		public override function clone():Event 
		{ 
			return new CountdownEvent(type, this.params, bubbles, cancelable);
		} 
		
		public override function toString():String 
		{ 
			return formatToString("CountdownEvent", "params","type","bubbles","cancelable"); 
		}
		
	}
}