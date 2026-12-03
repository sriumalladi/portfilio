package com.convergys.v3.activity.sim{
	
	import flash.display.MovieClip
	import flash.events.Event;
	import flash.events.MouseEvent;
	import flash.geom.Rectangle;
	import com.convergys.v3.activity.sim.CustomerPane;
	
	import com.greensock.*;
	import com.greensock.easing.*;
	
	public class SlidingCustomerPane extends MovieClip
	{
		private var $dragflag:Boolean;
		private var $isOpen:Boolean
		private var $SlidingWidth:int = 320;
		private var $state:Boolean;
		
		//Events
		public static var STEP_COMPLETE:String = "onStepComplete";
		
		public function get Content():CustomerPane{ return CusPane;}
		
		function SlidingCustomerPane(){
			dragButton.buttonMode = true;
			dragButton.enabled = true;
			//dragButton.addEventListener(MouseEvent.MOUSE_DOWN, mousePress); 
			//dragButton.addEventListener(MouseEvent.MOUSE_UP, mouseRelease);
			//dragButton.addEventListener(MouseEvent.MOUSE_OUT,mouseRelease);
			dragButton.addEventListener(MouseEvent.CLICK, onClick);
			this.addEventListener(MouseEvent.MOUSE_MOVE,mouseMoving);
			maskClip.width = $SlidingWidth + 50;
			maskClip.x = -(maskClip.width -10);
			CusPane.mask = maskClip;
			$isOpen = false;
			setState(false);
			
			CusPane.addEventListener(CustomerPane.STEP_COMPLETE , stepCompleteHandler);
		}
		
		public function setState(pState:Boolean){
			/*if(!pState){
				TweenLite.to(disabledClip, 0.5, {alpha:0.5});
			}else{
				TweenLite.to(disabledClip, 0.5, {alpha:0});
			}*/
			$state = pState;
			CusPane.setState(pState);
			dragButton.buttonMode = pState;
			dragButton.enabled = pState;
			
			if(!pState){
				Close();
			}
		}
		
		public function Show():void
		{
			$isOpen = true;
			var n = -$SlidingWidth
			TweenLite.to(CusPane, .75, {x:n, ease:Back.easeOut});
			TweenLite.to(dragButton, .75, {x:n, ease:Back.easeOut});
		}
		
		public function Close():void
		{
			$isOpen = false;
			TweenLite.to(CusPane, .30, {x:0, ease:Back.easeIn, onComplete:onCloseCompleHandler});
			TweenLite.to(dragButton, .30, {x:0, ease:Back.easeIn});
		}
		
		public function goto(pStep:int){
			if(! $state){
				setState(true);
			}
			
			if(! $isOpen){
				Show();
			}
			
			CusPane.goto(pStep);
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
		
		private function onCloseCompleHandler(){
			if(!$state){
				CusPane.clearDisplay();
			}
		}
		
		private function mousePress(event:MouseEvent):void { 
			$dragflag = true;
			var rect = new Rectangle(-195,200,350,0);
			//var item:MovieClip = MovieClip(event.target);     item.startDrag();     item.scaleX = item.scaleY = .95;     var topPos:uint = this.numChildren - 1;     this.setChildIndex(item, topPos);     ilabel.itemName_txt.text = item.objName; 
			//trace(this.x +"--"+ this.y);
			dragButton.startDrag(false,rect);
			
		}   
		
		private function stepCompleteHandler(evt:Event){
			dispatchEvent(new Event("onStepComplete"));
		}
		
		private function mouseRelease(event:MouseEvent):void 
		{     
			
			dragButton.stopDrag();
			$dragflag = false;
		}
		
		private function mouseMoving(event:MouseEvent):void 
		{     
			if($dragflag){    
				//barClip.x = dragButton.x;
				CusPane.x = dragButton.x;
			}
		}
		
	}
	
}