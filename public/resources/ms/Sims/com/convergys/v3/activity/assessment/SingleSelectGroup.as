
package com.convergys.v3.activity.assessment {
	
	import flash.display.MovieClip;
	import flash.events.Event;
	import com.convergys.v3.controls.RadioButton;
	import com.convergys.v3.controls.RadioButtonGroup;
	import com.convergys.v3.controls.Question;
	import com.convergys.v3.controls.ButtonIcon;
	import com.convergys.v3.events.ButtonEvent;
	import com.convergys.v3.activity.assessment.Interaction;


	
	public class SingleSelectGroup extends MovieClip
	{

		//private var qst:Question;
		private var rbg:RadioButtonGroup; 
		private var qID:Number;
		private var optionGap:int = 10;
		private var correctAnswerIndex:int;
		private var autoAlign:Boolean = true;
		private var intration:Interaction;
		
		public function set Text(value:String){qst.Text = value ; adjustCtrls();}
		public function get Text():String{return qst.Text};
		public function set AutoAlign(value:Boolean){autoAlign = value ;}
		public function get SelectedItem():RadioButton {return rbg.SelectedItem }
		public function get SelectedIndex():Number {return rbg.SelectedIndex }
		public function set QuestionID(value:Number){qID = value;}
		public function get QuestionID():Number{return qID;}
		public function get OptionGap():int {return optionGap;};
		public function set OptionGap(value:int){optionGap = value;};
		public function get IsCorrect():Boolean{return SelectedIndex == correctAnswerIndex;}
		public function get QuestionField():Question{ return this.qst;}
		public function get InteractionData():Interaction{ return this.intration;}
		
		//Events
		public static var SELECT:String = "onSelect";
		
		public function SingleSelectGroup() {
			//qst.reSize(550,21);
			rbg = new RadioButtonGroup();
			this.addEventListener(Event.ADDED_TO_STAGE,onAddToStage);
			rbDummy.visible = false;
			Text = "Please provide the question";
			intration = new Interaction();
			intration.Type = "SINGLE";
		}
		
		public function validateSelection():void
		{
			var s:String = (IsCorrect) ? ButtonIcon.CORRECT : ButtonIcon.INCORRECT;
			if(SelectedItem == null){
				return;
			}
			
			if(SelectedItem.Icon != null){
				SelectedItem.Icon.showState(s);
			}
			
			if(! IsCorrect){
				var rb:RadioButton = rbg.ButtonList[correctAnswerIndex] as RadioButton;
				rb.Icon.showState(ButtonIcon.CORRECT);
			}
		}
		
		public function setState(blnState:Boolean):void
		{
			rbg.setState(blnState);
		}
		
		public function clean():void
		{
			//rbg.setState(blnState);
			for(var i=0; i < rbg.ButtonList.length ;i++){
				this.removeChild( rbg.ButtonList[i]);
			}
			correctAnswerIndex = 0;			
			rbg.removeEventListener(RadioButtonGroup.SELECT,onSelectOption);
			rbg.clean();
		}
		
		public function initialize(xmlData:XML):void
		{

			qst.x = 10;
			Text = xmlData.Text;

			intration.Description = Text;

			var hightOffSet = qst.y + qst.height + 20;
			var options:XMLList = xmlData.Option;
			
			for(var i=0; i < options.length() ;i++){
				
				var id:String = options[i].attribute("id");
				var w:String = options[i].attribute("weightage");
				var icon:String = options[i].attribute("icon");

				var rb:RadioButton;
				if(id != null && id !=""){
					rb = this[id] as RadioButton;
				}else{
					rb = new RadioButton();
					this.addChild(rb);
				}
				
				if(w != null && w !=""){
					rb.Weightage = Number(w);
				}
				
				if(icon != null && icon !=""){
					rb.Icon.showState(icon);
				}

				rb.Text = options[i].Text;
				
				if(autoAlign){
					rb.x = 20;
					rb.y = hightOffSet;
					var h:int = (rb.height > 20)? rb.height : 20;
					hightOffSet = hightOffSet + h + OptionGap;
				}
				
				rbg.addButton(rb);

				if(Number(options[i].attribute("isCorrect")) == 1){
					correctAnswerIndex = i;
				}
			}
			
			intration.CorrectResponses = rbg.ButtonList[correctAnswerIndex].Text;
			rbg.addEventListener(RadioButtonGroup.SELECT,onSelectOption);
			//adjustCtrls();
		}
		
		
		private function onAddToStage(evt:Event){
			
		}
		
		private function onSelectOption(evt:Event){
			var group:RadioButtonGroup = evt.target as RadioButtonGroup;
			intration.LearnerResponse = group.SelectedItem.Text;
			intration.Result = IsCorrect;
			intration.Score = (IsCorrect) ? 1: 0 ;
			dispatchEvent(new ButtonEvent(ButtonEvent.SELECT));
		}
		
		private function adjustCtrls():void
		{
			qst.x = 10;
			var hightOffSet = qst.y + qst.height + 20;
			
			for(var i=0; i < rbg.ButtonList.length ;i++){
				var rb:RadioButton = rbg.ButtonList[i];
				rb.x = 20;
				rb.y = hightOffSet;
				hightOffSet = hightOffSet + rb.height + OptionGap;
			}
		}
	}
	
}
