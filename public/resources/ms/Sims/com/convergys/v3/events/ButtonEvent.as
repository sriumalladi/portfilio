package com.convergys.v3.events
{
	import flash.events.Event;

	public class ButtonEvent extends Event
	{
		public static const CLICK:String = "onClick";
		public static const ROLLOVER:String = "onRollOver";
		public static const ROLLOUT:String = "onRollOut";
		public static const SELECT:String = "onSelect";
		public static const DRAG_STRAT:String = "onDragStart";
		public static const DRAG_STOP:String = "onDragStop";
		public static const DOUBLE_CLICK:String = "onDoubleClick";
		
		

		public var params:Object;

		function ButtonEvent($type:String,$params:Object=null,$bubbles:Boolean=false,$cancelable:Boolean=false)
		{
			super($type,$bubbles,$cancelable);
			this.params = $params;
		}

		public override function clone():Event
		{
			return new ButtonEvent(type,this.params,bubbles,cancelable);
		}

		public override function toString():String
		{
			return formatToString("CustomEvent","params","type","bubbles","cancelable");
		}
	}
}