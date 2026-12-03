package com.convergys.v3.games{
	import flash.display.MovieClip;
	import com.convergys.v3.events.ButtonEvent;
	import com.convergys.v3.events.As3FActivityEvent;
	
	// com.convergys.v3.games.BrainWave
	public class BrainWave extends MovieClip
	{
		
		protected var $InteractionList:XMLList;
		
		protected function get View():MovieClip{ return $GameBoardClip;}
		protected function get SelectionBox():MovieClip{ return $selectBox;}
		
		public function initialize(xmlData:XML):void
		{
			//View = $GameBoardClip;
			
			$InteractionList = xmlData.Interaction.Category;
			//trace("$InteractionList" + $InteractionList);
			initComponents(xmlData);
		}
		
		protected function initComponents(xmlData:XML):void
		{
			View.initialize(new XML(xmlData.Interaction.toXMLString()));
			View.addEventListener(ButtonEvent.SELECT , boardSelectHandler);
			// Quize Selection Box
			SelectionBox.addEventListener(ButtonEvent.SELECT, onQizeSelect);
			SelectionBox.addEventListener(As3FActivityEvent.CLOSE_COMPLETE, onQizeClosed);
			SelectionBox.addEventListener(As3FActivityEvent.SUBMIT, onQizeSubmit);
			View.startGame();
		}
		
		protected function boardSelectHandler(evt:ButtonEvent)
		{
			//trace("evt.params.Category" + evt.params.Category + " | evt.params.ID"+ evt.params.ID);
			//trace($InteractionList[evt.params.Category].Question[evt.params.ID]);
			SelectionBox.initialize($InteractionList[evt.params.Category].Question[evt.params.ID]);
			SelectionBox.CloseDelay = 1500;
			SelectionBox.Show();
		}
		
		protected function onQizeSelect(evt:ButtonEvent):void
		{
			//if(SelectionBox.IsCorrect){
				//View.
			//}else{
				//
			//}
		}
		
		protected function onQizeSubmit(evt:As3FActivityEvent)
		{
			View.setFeedback(SelectionBox.IsCorrect);
			//if(SelectionBox.IsCorrect){
				//$correctAnswerCount += 1;
				//View.setFeedback(true);
				//View.showResult(true);
			//}else{
				//View.setFeedback(false);
				//View.showResult(false);
			//}
		}
		
		protected function onQizeClosed(evt:As3FActivityEvent)
		{
			// over ride as required...
			trace("Closed..");
		}
	}
	
}