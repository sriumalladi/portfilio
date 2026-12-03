/**
*  VERSION: 1.0
*  AUTHOR : AJO K JOSE <> ajo.jose@gmail.com
*  DATE: 31-07-2013
* <b>Copyright 2013, Ajo K Jose. All rights reserved.</b> 
**/
package com.convergys.cct
{
	import flash.display.MovieClip;
	
	import com.greensock.*;
	import com.greensock.easing.*;
	
	import com.convergys.v3.events.As3FActivityEvent;
	
	
	/**
	 * <b>Copyright 2011, Ajo K Jose. All rights reserved.</b> 
	 * 
	 * @author Ajo K Jose, ajo.jose@gmail.com / ajo.jose@convergys.com
	 */
	public class AsmtActivity extends MovieClip
	{
		protected var $transition:Object = new Object();
		
		public function set CloseTransition(value:Object){ value.onComplete = onCloseCompleHandler; $transition.Close = value;};
		public function set ShowTransition(value:Object){ $transition.Show = value;};
		
		public function AsmtActivity(){
			this.alpha = 0;
			setDefaultTransition();
		}
		
		public function close(){
			//$isopen = false;
			TweenLite.to(this, .5,$transition.Close);
		}
		
		public function show():void{
			TweenLite.to(this, .5,$transition.Show);
		}
		
		protected function setDefaultTransition():void
		{
			//this.alpha = 0;
			
			var Close:Object = new Object();
			Close.alpha = 0
			Close.onComplete = onCloseCompleHandler;
			
			var Show:Object = new Object();
			Show.alpha = 1
			
			$transition.Close = Close;
			$transition.Show = Show;
		}
		
		protected function onCloseCompleHandler(){
			this.visible = false;
			dispatchEvent(new As3FActivityEvent(As3FActivityEvent.CLOSE_COMPLETE));
		}
	}
	
}