package com.convergys.v3.activity.sim{
	
	import flash.display.MovieClip
	import flash.events.Event;
	import flash.events.MouseEvent;
	import flash.text.TextFieldAutoSize
	
	import com.greensock.*;
	import com.greensock.easing.*;
	
	public class TipPane extends MovieClip
	{
		private var $state:Boolean;
		private var $isOpen:Boolean
		private var $SlidingHeight:int;
		
		
		function TipPane(){
			Text = "";
			this.stop();
			disabledClip.buttonMode = false;
			disabledClip.enabled = false;
			disabledClip.addEventListener(MouseEvent.CLICK, onClick);
			disabledClip.alpha = .5;
			
			dragButton.buttonMode = true;
			dragButton.enabled = true;
			dragButton.addEventListener(MouseEvent.CLICK, onClick);
			//titlebtn
			$SlidingHeight = this.y;
			setState(false);
			//trace("xxxxxxx" + this.x);
		}
		
		public function set Text(value:String){
			this.txtLabel.htmlText = value;
			this.txtLabel.wordWrap = true;
			this.txtLabel.autoSize = TextFieldAutoSize.LEFT;
			this.bg.height = this.txtLabel.height + 40;
		}
		
		public function setState(pState:Boolean){
			if(!pState){
				if($isOpen){
					Close();
				}
				disabledClip.visible = true;
				TweenLite.to(disabledClip, 0.5, {alpha:0.5});
			}else{
				TweenLite.to(disabledClip, 0.5, {alpha:0 , onComplete:completeHandler});
			}
			$state = pState;
			dragButton.buttonMode = pState;
			dragButton.enabled = pState;
		}
		
		public function Show():void
		{
			if(!$state){
				setState(true);
			}
			
			$isOpen = true;
			var n = this.y - (this.height - 40)
			TweenLite.to(this, .75, {y:n, ease:Back.easeOut});

		}
		
		public function Close():void
		{
			$isOpen = false;
			TweenLite.to(this, .30, {y:$SlidingHeight, ease:Back.easeIn, onComplete:onCloseCompleHandler});
		}
		
		private function completeHandler(){
			disabledClip.visible = false;
		}
		
		private function onCloseCompleHandler(){
			
		}
		
		private function onClick(evt:MouseEvent){
			var btn:MovieClip = evt.target as MovieClip;
			
			if(!btn.buttonMode){
				return;
			}
			
			if(btn == dragButton){
				if($isOpen){
					Close()
					
				}else{
					Show();
				}
			}
		}
		
	}
}