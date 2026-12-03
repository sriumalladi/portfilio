package com.convergys.v3.activity{
	
	import flash.display.MovieClip
		
	public class Activity extends MovieClip
	{
		
		internal var $state:Boolean;
		//protected var disabledClip:MovieClip;
		
		function Activity(){
			this.stop();
			initializeState();
		}
		
		public function setState(pState:Boolean){
			$state = pState;
		}
		
		
		internal function initializeState():void {}
		
	}

}