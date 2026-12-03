package com.convergys.v3.activity{
	
	import flash.display.MovieClip
	import flash.events.MouseEvent;
	
	import com.convergys.v3.activity.Activity
	import com.convergys.v3.controls.As3FButton;
	import com.convergys.v3.controls.PopupClip;
	
	import com.greensock.*;
	import flash.events.Event;

	
	public class MouseOver extends Activity
	{
		
		private var $popupList:Array;
		
		function MouseOver(){
			
		}
		
		public function initialize(xmlData:XML):void
		{

			var MouseOverItem:XMLList = xmlData.MouseOverItem;
			$popupList = new Array();
			
			for(var i=0; i < MouseOverItem.length() ;i++){
				
				var btnID:String = MouseOverItem[i].HotSpot.attribute("id");
				var popupID:String = MouseOverItem[i].Popup.attribute("id");
				
				var btn:As3FButton;
				var popup:PopupClip;
				// Add Buttons
				if(btnID != null && btnID !=""){
					btn = this[btnID] as As3FButton;
				}else{
					btn = new As3FButton();
					this.addChild(btn);
				}
	
				// Add Popup Clip
				if(popupID != null && popupID !=""){
					popup = this[popupID] as PopupClip;
				}else{
					popup = new PopupClip();
					this.addChild(popup);
				}
				
				popup.Text = MouseOverItem[i].Popup.Text;
				$popupList.push(popup);
				
				btn.ID = i;
				btn.addEventListener(As3FButton.ROLLOVER,rollOverHandler);
				btn.addEventListener(As3FButton.ROLLOUT,rollOutHandler);
				 
				/*rb.Text = MouseOverItem[i].Text;
				
				if(autoAlign){
					rb.x = 20;
					rb.y = hightOffSet;
					var h:int = (rb.height > 20)? rb.height : 20;
					hightOffSet = hightOffSet + h + OptionGap;
				}
				
				
				rbg.addButton(rb);

				if(Number(MouseOverItem[i].attribute("isCorrect")) == 1){
					correctAnswerIndex = i;
				}*/
			}
			//rbg.addEventListener(RadioButtonGroup.SELECT,onSelectOption);
			//adjustCtrls();
		}
		
		override internal function initializeState():void
		{
			this.stop();
			disabledClip.buttonMode = false;
			disabledClip.enabled = false;
			disabledClip.addEventListener(MouseEvent.CLICK, onClick);
			disabledClip.alpha = .5;
			setState(false);
		}
		
		override public function setState(pState:Boolean){
			if(!pState){
				disabledClip.visible = true;
				TweenLite.to(disabledClip, 0.5, {alpha:0.75});
			}else{
				TweenLite.to(disabledClip, 0.5, {alpha:0 , onComplete:disableCompleteHandler});
			}
			$state = pState;
		}
		
		
		
		//Private Methods
		// private methods
		private function onClick(evt:MouseEvent){
			//do nothing
		}
		
		private function disableCompleteHandler(){
			//do nothing
			disabledClip.visible = false;
		}
		
		private function rollOverHandler(evt:Event){
			var btn:As3FButton = evt.target as As3FButton;
			var popup:PopupClip = $popupList[btn.ID];
			trace("$popupList[" + btn.ID +"]="+ popup);
			popup.Show();
		}
		
		private function rollOutHandler(evt:Event){
			var btn:As3FButton = evt.target as As3FButton;
			var popup:PopupClip = $popupList[btn.ID];
			popup.Close();
		}
		
	}
}