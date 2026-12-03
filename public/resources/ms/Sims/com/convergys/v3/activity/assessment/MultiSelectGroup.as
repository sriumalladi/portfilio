
package com.convergys.v3.activity.assessment {
	
	import flash.display.MovieClip;
	import flash.events.Event;
	import com.convergys.v3.controls.CheckBox;
	import com.convergys.v3.controls.CheckBoxGroup;
	import com.convergys.v3.controls.Question;
	import com.convergys.v3.controls.ButtonIcon;
	import com.convergys.v3.events.ButtonEvent;
	import com.convergys.v3.activity.assessment.Interaction;


	
	public class MultiSelectGroup extends MovieClip
	{

		//private var qst:Question;
		private var cbg:CheckBoxGroup; 
		private var qID:Number;
		private var optionGap:int = 10;
		private var correctAnswerIndex:Array;
		private var autoAlign:Boolean = true;
		private var intration:Interaction;
		
		public function set AutoAlign(value:Boolean){autoAlign = value ;}
		public function set Text(value:String){qst.Text = value ; adjustCtrls();}
		public function get Text():String {return qst.Text;}
		public function get SelectedItem():Array {return cbg.SelectedItem }
		public function get SelectedIndex():Array {return cbg.SelectedIndex }
		public function set QuestionID(value:Number){qID = value;}
		public function get QuestionID():Number{return qID;}
		public function get OptionGap():int {return optionGap;};
		public function set OptionGap(value:int){optionGap = value;};
		public function get IsCorrect():Boolean{return isCorrect();}
		public function get AnswerKey():Array{return correctAnswerIndex;}
		public function get QuestionField():Question{ return this.qst;}
		public function get InteractionData():Interaction{ return this.intration;}
		
		//Events
		public static var SELECT:String = "onSelect";
		
		public function MultiSelectGroup() {
			// constructor code
			//qst = new Question();
			//qst.reSize(550,21);
			cbg = new CheckBoxGroup();
			this.addEventListener(Event.ADDED_TO_STAGE,onAddToStage);
			cbDummy.visible = false;
			Text = "Please provide the question";
			correctAnswerIndex = new Array();
			intration = new Interaction();
			intration.Type = "MULTIPLE";
		}
		
		public function validateSelection():void
		{
			if(SelectedItem.length <= 0){
				return;
			}
			
			
			var tmp="";
			for(var i=0; i< cbg.ButtonList.length;i++){
				if(cbg.ButtonList[i].Checked){
					if(correctAnswerIndex.indexOf(i)>=0){
						if(cbg.ButtonList[i].Icon){
							cbg.ButtonList[i].Icon.showState(ButtonIcon.CORRECT);
						}
					}else{
						if(cbg.ButtonList[i].Icon){
							cbg.ButtonList[i].Icon.showState(ButtonIcon.INCORRECT);
						}
					}
					
					tmp += cbg.ButtonList[i].Text +"[,]_";
				}else{
					if(correctAnswerIndex.indexOf(i)>=0){
						if(cbg.ButtonList[i].Icon){
							cbg.ButtonList[i].Icon.showState(ButtonIcon.CORRECT);
						}
					}
				}
			}
			intration.LearnerResponse = tmp.slice(0,-4);
			intration.Result = isCorrect();
			intration.Score = (isCorrect()) ? 1: 0 ;
		}
		
		public function setState(blnState:Boolean):void
		{
			cbg.setState(blnState);
		}
		
		public function clean():void
		{
			//cbg.setState(blnState);
			Text = "Clearing..";
			qst.reSize(550,21);
			for(var i=0; i < cbg.ButtonList.length ;i++){
				this.removeChild( cbg.ButtonList[i]);
			}
			correctAnswerIndex = new Array();		
			cbg.removeEventListener(CheckBoxGroup.SELECT,onSelectOption);
			cbg.clean();
		}
		
		public function reset():void
		{
			cbg.reset();
		}
		
		public function initialize(xmlData:XML):void
		{
			//this.addChild(qst);
			qst.x = 10;
			Text = xmlData.Text;
			intration.Description = Text;

			var hightOffSet = qst.y + qst.height + 20;
			var options:XMLList = xmlData.Option;
			
			for(var i=0; i < options.length() ;i++){
				
				var id:String = options[i].attribute("id");
				var cb:CheckBox;
				
				if(id != null && id !=""){
					cb = this[id] as CheckBox;
				}else{
					cb = new CheckBox();
					this.addChild(cb);
				}

				cb.Text = options[i].Text;
				
				if(autoAlign){
					cb.x = 20;
					cb.y = hightOffSet;
					var h:int = (cb.height > 20)? cb.height : 20;
					hightOffSet = hightOffSet + h + OptionGap;
				}
				
				cbg.addButton(cb);

				if(Number(options[i].attribute("isCorrect")) == 1){
					correctAnswerIndex.push(i);
				}
			}
			
			var tmp:String = "";
			for(var j=0; j<correctAnswerIndex.length; j++){
				tmp += cbg.ButtonList[correctAnswerIndex[j]].Text + "[,]_"
			}
			intration.CorrectResponses = tmp.slice(0,-4);
			cbg.addEventListener(CheckBox.SELECT,onSelectOption);
		}
		
		
		private function onAddToStage(evt:Event){
			
		}
		
		private function onSelectOption(evt:Event){
			//dispatchEvent(new Event("onSelect"));
			dispatchEvent(new ButtonEvent(ButtonEvent.SELECT));
		}
		
		private function adjustCtrls():void
		{
			qst.x = 10;
			var hightOffSet = qst.y + qst.height + 20;
		}
		
		private function isCorrect():Boolean
		{
			return cbg.SelectedIndex.toString() == correctAnswerIndex.toString();
		}
	}
	
}
