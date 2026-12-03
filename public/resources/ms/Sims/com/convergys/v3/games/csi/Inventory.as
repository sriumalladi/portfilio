package com.convergys.v3.games.csi {
	
	import flash.display.MovieClip;
	import com.greensock.*;
	import flash.events.Event;
	import com.convergys.v3.events.ButtonEvent;
	import com.convergys.v3.events.As3FActivityEvent;
	
	
	public class Inventory extends MovieClip {
		
		private var $isOpen:Boolean = false;
		private var $invList:Array;
		
				
		public function set AvatarIcon(value:String){$AvatarDisplay.gotoAndStop(value);}
		public function get Items():Array{ return $invList;}
		
		public function Inventory() {
			// constructor code
			addEventListener(Event.ADDED_TO_STAGE, onAddedToStage);
		}
		
		public function addItem(Obj:Object):Boolean{
			for(var i=0;i< $invList.length;i++){
				if($invList[i].Title == Obj.Title){
					return false;
				}
			}
			
			$invList.push(Obj);
			var icon:MovieClip = this["$icon"+ String($invList.length - 1)];
			icon.gotoAndStop(Obj.Type);
			//this.show();
			return true;
		}
		
		public function setSubmitState(pState:Boolean){
			btnSubmit.setState(pState);
		}
		
		protected function onAddedToStage(evt:Event):void
		{
			removeEventListener(Event.ADDED_TO_STAGE, onAddedToStage);
			stage.addEventListener(Event.RESIZE,onStageResize);
			updateUI();
			$invList = new Array();
			btnPolicy1.addEventListener(ButtonEvent.CLICK,onButtonClick);
			//btnPolicy2.addEventListener(ButtonEvent.CLICK,onButtonClick);
			btnSubmit.addEventListener(ButtonEvent.CLICK,onButtonClick);
			setSubmitState(false);
		}
		
		protected function onStageResize(evt:Event):void{
			updateUI();
		}
		
		protected function updateUI(){
			this.x = (stage.stageWidth/2) - (this.width/2)
			this.y = ($isOpen) ? stage.stageHeight - 99 :  stage.stageHeight;
		}
		
		protected function onButtonClick(evt:ButtonEvent){
			switch(evt.target){
				case btnPolicy1:
					close();
					dispatchEvent(new As3FActivityEvent(As3FActivityEvent.PAGE_REQUEST,{pageID:8}));
					break;
				case btnSubmit:
					close();
					dispatchEvent(new As3FActivityEvent(As3FActivityEvent.PAGE_REQUEST,{pageID:9}));
					break;
			}
		}
		
		public function show(){
			$isOpen = true;
			TweenLite.to(this ,.75,{y:(stage.stageHeight- 99)});
		}
		
		public function close(){
			$isOpen = false;
			TweenLite.to(this ,.75,{y:(stage.stageHeight )});
		}
		
		public function toggleDisplay(){
			if($isOpen){
				this.close();
			}else{
				this.show();
			}
		}
	}
	
}
