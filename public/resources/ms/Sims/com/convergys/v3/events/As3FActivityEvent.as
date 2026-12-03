package com.convergys.v3.events
{
	import flash.events.Event;
	
	public class As3FActivityEvent extends Event
	{
		//
		public static const SUBMIT:String = "onSubmit";
		public static const RESET:String = "onReset";
		//
		
		public static const COMPLETE:String = "onComplete";
		public static const CLOSE_COMPLETE:String = "onClose_Complete";
		public static const CLOSE_START:String = "onClose_Start";
		public static const CLOSE:String = "onClose";
		public static const MINIMIZE:String = "onMinimize";
		public static const MAXMIZE:String = "onMaxmize";
		//Instruction
		public static const INSTRUCTION_SHOW:String = "onInstruction_Show";
		public static const INSTRUCTION_CLEAR:String = "onInstruction_Clear";
		//
		
		
		//loading
		public static const LOAD_PROGRESS:String = "onloadProgress";
		public static const LOAD_COMPLETE:String = "onloadComplete";
		public static const INIT_COMPLETE:String = "onInitComplete";
		//
		public static const TRANSITION_START:String = "onTransitionStart";
		public static const TRANSITION_COMPLETE:String = "onTransitionComplete";
		//Multipage Event
		public static const PAGE_COMPLETE:String = "onPageComplete";
		public static const PAGE_CHANGE:String = "onPageChange";
		public static const PAGE_REQUEST:String = "onPageRequest";
		//
		public static const DRAG_ITEM:String = "onDragItem";
		public static const DROP_ITEM:String = "onDropItem";
		
		
		public var params:Object;
		
		function As3FActivityEvent($type:String,$params:Object=null,$bubbles:Boolean=false,$cancelable:Boolean=false)
		{
			super($type,$bubbles,$cancelable);
			this.params = $params;
		}

		public override function clone():Event
		{
			return new As3FActivityEvent(type,this.params,bubbles,cancelable);
		}

		public override function toString():String
		{
			return formatToString("CustomEvent","params","type","bubbles","cancelable");
		}
		
	}
}