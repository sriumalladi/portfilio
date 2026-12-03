package com.convergys.v3.games{
	import flash.display.MovieClip;
	import flash.utils.getDefinitionByName;
	import com.convergys.v3.events.ButtonEvent;
	import com.convergys.v3.controls.Label;
	import com.convergys.v3.controls.SelectableButton;
	
	import com.greensock.*;
	import com.greensock.easing.*;
	
	// com.convergys.v3.games.JeopardyBoard
	public class JeopardyBoard extends MovieClip
	{
		
		private var $butttonList:Array;
		private var $categoryList:Array;
		private var $scoreList:Array;
		protected var $currentInteraction:Number = -1;
		private var count:Number = -1;
		
		
		public function initialize(xmlData:XML):void
		{
			var categorylist:XMLList = xmlData.Category;
			var $DollarBtnClass:Class = getDefinitionByName("DollarBtn01") as Class;
			var $DollarLblClass:Class = getDefinitionByName("DollarLabel01") as Class;
			
			$butttonList = new Array();
			$categoryList = new Array();
			var count=0;
			var xpos = 37.5;
			for(var j=0; j < categorylist.length(); j++){
				var ypos = 70;
				var buttonList:XMLList = xmlData.Category[j].Button;
				var lbl:Label = new $DollarLblClass();
				lbl.Text = categorylist[j].Text;
				lbl.x = xpos;
				lbl.y = 0;
				this.addChild(lbl);
				// Creating the buttons..
				for(var i=0;i < buttonList.length();i++){
					var obj:Object = new Object();
					var btn:SelectableButton = new $DollarBtnClass();
					btn.name = "btn_" + count;
					btn.Text = buttonList[i].Text;
					btn.y = ypos;
					btn.x = xpos;
					btn.ID = count;
					btn.scaleX = 0;
					btn.scaleY =0;
					
					
					ypos = ypos + 75 + 10; 
					$butttonList.push(btn);
					obj.btnID = i;
					obj.categoryId = j;
					obj.value = Number(buttonList[i].attribute("value"));
					obj.score = 0;
					$categoryList.push(obj);
					this.addChild(btn);
					// Events
					btn.addEventListener(ButtonEvent.ROLLOVER,onButtonRollOver);
					btn.addEventListener(ButtonEvent.ROLLOUT,onButtonRollOut);
					btn.addEventListener(ButtonEvent.SELECT,onButtonClick);
					count +=1;
				}
				xpos = xpos + 85;
			}
		}
		
		public function startGame(){
			count += 1;
			if(count >=  $butttonList.length){
				return;
			}
			var tbtn:MovieClip = $butttonList[count];
			TweenLite.to(tbtn, .1, {scaleX:1, scaleY:1 ,ease:Bounce.easeIn,onComplete:startGame});
			
		}
		
		public function setFeedback(isCorrect:Boolean){
			var tmpState:String = (isCorrect) ? "correct" : "incorrect";
			var btn:SelectableButton = $butttonList[$currentInteraction];
			btn.Icon.showState(tmpState);
			$categoryList[$currentInteraction].score = $categoryList[$currentInteraction].value;
		}
		
		//-----------------------------------------------
		// Event handlers
		//-----------------------------------------------
		private function onButtonRollOver(evt:ButtonEvent){
			TweenLite.to(evt.target, 0.2, {scaleX:1.2, scaleY:1.2});
		}
		
		private function onButtonRollOut(evt:ButtonEvent){
			TweenLite.to(evt.target, 0.2, {scaleX:1, scaleY:1});
		}
		
		private function onButtonClick(evt:ButtonEvent){
			$currentInteraction = evt.target.ID;
			evt.target.setState(false);
			TweenLite.to(evt.target, 0.2, {scaleX:1, scaleY:1});
			dispatchEvent(new ButtonEvent(ButtonEvent.SELECT,{Category:$categoryList[evt.target.ID].categoryId ,ID:$categoryList[evt.target.ID].btnID}))
		}
	}
}