
/**
*  VERSION: 1.0
*  AUTHOR : AJO K JOSE <> ajo.jose@gmail.com
*  DATE: 31-07-2013
* <b>Copyright 2013, Ajo K Jose. All rights reserved.</b> 
**/

package com.att.virtualDeskTop.controls{
	
	import flash.display.MovieClip;
	import com.convergys.v3.events.ButtonEvent;
	import com.convergys.v3.events.As3FActivityEvent;
	import com.convergys.v3.controls.As3FButton;
	
	public class AGLMenuPage extends MovieClip
	{
		
		private var $isOpen:Boolean = false;
		private var $id:Number;
		protected var $totalButton:Number;
		
		public function get isOpen():Boolean{ return $isOpen; }
		public function get ID():Number{ return $id; }
		public function set ID(value:Number):void{ $id = value; }
		public function set ItemCount(value:Number):void{ $totalButton = value; }
		
		
		function AGLMenuPage(){
			//com.att.virtualDeskTop.controls.AGLMenuPage
			this.stop();
			this.visible = false;
			this.scaleY = 0.1;
			this.scaleX = 0.1;
		}
		
		public function initialize():void
		{
			for(var i=0; i< $totalButton; i++){
				var btn:As3FButton = this["mxbtn" + i] as As3FButton;
				btn.ID = i;
				btn.addEventListener(ButtonEvent.CLICK,onBtnClick);
			}
			
			mxbtnClose.addEventListener(ButtonEvent.CLICK,onBtnClick);
		}
		
		public function show():void
		{
			if($isOpen){
				return;
			}
			
			$isOpen = true;
			this.visible = true;
			this.scaleY = 1;
			this.scaleX = 1;
		}
		
		public function close():void
		{
			if(! $isOpen){
				return;
			}
			
			$isOpen = false;
			this.visible = false;
			this.scaleY = 0.1;
			this.scaleX = 0.1;
		}
		
		protected function onBtnClick(evt:ButtonEvent){
			//close();
			var btn:As3FButton = evt.target as As3FButton;
			if(btn == mxbtnClose){
				dispatchEvent(new As3FActivityEvent(As3FActivityEvent.CLOSE));
			}else{
				dispatchEvent(new ButtonEvent(ButtonEvent.CLICK ,{ID:$id ,SelectedIndex:btn.ID}));
			}
		}
		
	}
		
}