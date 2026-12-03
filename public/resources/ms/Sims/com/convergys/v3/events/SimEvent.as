package com.convergys.v3.events
{
	import flash.events.Event;

	public class SimEvent extends Event
	{
		//Sim Step events
		public static const STEP_COMPLETE:String = "onStepComplete";
		public static const STEP_CHANGE:String = "onStepChange";
		//Sim Load Events
		public static const INIT_COMPLETE:String = "onInitComplete";
		public static const LOAD_COMPLETE:String = "onLoadComplete";
		public static const LOAD_PROGRESS:String = "onLoadProgress";
		//Sim Events
		public static const SIM_COMPLETE:String = "onSimComplete";

		public var params:Object;

		function SimEvent($type:String,$params:Object=null,$bubbles:Boolean=false,$cancelable:Boolean=false)
		{
			super($type,$bubbles,$cancelable);
			this.params = $params;
		}

		public override function clone():Event
		{
			return new SimEvent(type,this.params,bubbles,cancelable);
		}

		public override function toString():String
		{
			return formatToString("CustomEvent","params","type","bubbles","cancelable");
		}
	}
}