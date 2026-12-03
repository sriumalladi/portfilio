/**
*  VERSION: 1.0
*  AUTHOR : AJO K JOSE <> ajo.jose@gmail.com
*  DATE: 31-07-2013
* <b>Copyright 2013, Ajo K Jose. All rights reserved.</b> 
**/

package  com.att.producttree.role{
	import flash.display.MovieClip
	import com.convergys.v3.events.ButtonEvent;
	import com.convergys.v3.events.As3FActivityEvent;
	import com.convergys.v3.controls.SelectableButton;
	
	public class RoleElement extends MovieClip {
		
		private var id:int;
		
		public function set ID(value:int){id=value;$iconRole.gotoAndStop(id+1);}
		public function get ID():int{return id;}
		
		function RoleElement(){
			// com.att.producttree.role.RoleElement
			$btnRole.addEventListener(ButtonEvent.SELECT , onSelectOption);
			$progress.addEventListener(As3FActivityEvent.COMPLETE , onSelectionComplete);
		}
		
		public function setState(blnState:Boolean):void
		{
			$btnRole.setState(blnState);
			if(blnState){
				$progress.gotoAndStop(1);
			}
		}
		
		private function onSelectOption(evt:ButtonEvent){
			dispatchEvent(new ButtonEvent(ButtonEvent.CLICK));
			$progress.gotoAndPlay(2);
		}
		
		private function onSelectionComplete(evt:As3FActivityEvent){
			dispatchEvent(new ButtonEvent(ButtonEvent.SELECT));
		}

	}
}