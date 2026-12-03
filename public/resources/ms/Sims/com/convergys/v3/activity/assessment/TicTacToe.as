package com.convergys.v3.activity.assessment {
	
	import flash.display.MovieClip;
	import flash.events.Event;
	
	import com.convergys.v3.controls.SelectableButton;
	import com.convergys.v3.events.ButtonEvent;
	import com.convergys.v3.events.As3FActivityEvent;
	import com.convergys.v3.controls.ButtonIcon;
	import com.convergys.v3.controls.MessageBox;
	import com.convergys.v3.activity.GameResult;
	
	import com.greensock.*;
	import com.greensock.easing.*;

	
	public class TicTacToe extends MovieClip
	{
		
		private var $QuestionList:XMLList;
		private var $SelecetedItem:SelectableButton;
		private var $AvatarID:int = 0;
		private var $SelectedArray:Array = new Array();
		///-------------------------
		private var a:int = 0;
		private var b:int = 0;
		private var c:int = 0;
		private var d:int = 0;
		private var e:int = 0;
		private var f:int = 0;
		private var g:int = 0;
		private var h:int = 0;
		private var i:int = 0;
		
		private var xValue:int = 0;
		private var row:int = 0;
		private var strike:int = 0;
		private var turn:int = 0;
		private var square:int = 0;
		private var ok:Boolean = false;
		
		private var displayY:int;
		private var displayRotation:int;
		
		
		public function TicTacToe() {
			createButtons();
			SSBox.QuestionField.reSize(500,21);
			SSBox.addEventListener(ButtonEvent.SELECT, onQizeSlectHandler);
			SSBox.addEventListener(As3FActivityEvent.CLOSE_COMPLETE, onQizeCloseHandler);
			displayY = this.y;
			//displayRotation = this.rotation;
			//this.visible = false;
			this.y = displayY + this.height;
			//this.rotation = -45;
		}
		
		public function initialize(xmlData:XML):void
		{
			$QuestionList = xmlData.Question;
			
			if(this.y != displayY){
				TweenLite.to(this, 0.85, {y:displayY, ease:Back.easeOut});
			}
			
			if(xmlData.AvatarSeletion){
				avatarClip.initialize(new XML(xmlData.AvatarSeletion.toString()));
				avatarClip.addEventListener(ButtonEvent.SELECT, onAvatarSelectHandler);
			}else{
				showButtons();
			}

			var Close:Object = new Object();
			Close.y = 390
			
			var Show:Object = new Object();
			Show.y = 250
			
			msgBox.CloseTransition = Close;
			msgBox.ShowTransition = Show;
			//msgBox.alpha = 0;
			msgBox.addEventListener(As3FActivityEvent.CLOSE_COMPLETE, onMsgCloseHandler);

		}
		
		public function reset():void{
			a = b = c = d = e = f = g = h = i = 0;
			xValue = row = strike = turn = square = 0;
			$SelectedArray = new Array();
			
			for(var j=0; j<9; j++){
				var btn:SelectableButton = getChildByName("btn" +j ) as SelectableButton
				TweenLite.to(btn, 0.5, {alpha:1});
				btn.Icon.showState(ButtonIcon.NORMAL);
				btn.setState(true);
			}
		}
		
		private function createButtons(){
			for(var j=0; j<9; j++){
				var btn:SelectableButton = getChildByName("btn" +j ) as SelectableButton
				btn.ID = j;
				btn.addEventListener(ButtonEvent.SELECT,btnSelecthandler);
				btn.visible = false;
			}
			
		}
		
		private function showButtons(){
			for(var j=0; j<9; j++){
				var btn:SelectableButton = getChildByName("btn" +j ) as SelectableButton
				btn.scaleX = btn.scaleY = 0;
				btn.visible = true;
				TweenLite.to(btn, 0.5, {scaleX:1, scaleY:1, alpha:1, ease:Back.easeOut});
			}
			
		}
		
		private function btnSelecthandler(evt:ButtonEvent):void
		{
			var btn:SelectableButton = evt.target as SelectableButton;
			$SelecetedItem = btn;
			SSBox.initialize($QuestionList[btn.ID]);
			SSBox.Show();
			
		}
		
		private function onQizeSlectHandler(evt:ButtonEvent){
			var s:String ;
			if(SSBox.IsCorrect){
				s =($AvatarID == 1 )?  ButtonIcon.INCORRECT : ButtonIcon.CORRECT
			}else{
				s =($AvatarID == 1 )?  ButtonIcon.CORRECT : ButtonIcon.INCORRECT 
			}
			if($SelecetedItem != null){
				turn = (SSBox.IsCorrect)? 1:0;
				$SelecetedItem.Icon.showState(s);
			}
			//SSBox.Close();
		}
		
		private function onQizeCloseHandler(evt:As3FActivityEvent){
			$SelecetedItem.setState(false);
			square = $SelecetedItem.ID;
			ok = false;
			checkSquare();
			turn = (turn == 0)? 1:0;
			checkGame();
		}
		
		private function onAvatarSelectHandler(evt){
			$AvatarID = avatarClip.SelectedIndex;
			TweenLite.to(avatarClip, 0.5, {alpha:0 , onComplete:onAvatarComplete});
		}
		
		private function onAvatarComplete(){
			avatarClip.visible = false;
			//Show the buttons now...
			showButtons();
		}
		
		private function checkSquare():void
		{
			if (square == 0 && a == 0) { ok = true; a = turn + 1; }
			if (square == 1 && b == 0) { ok = true; b = turn + 1; }
			if (square == 2 && c == 0) { ok = true; c = turn + 1; }
			if (square == 3 && d == 0) { ok = true; d = turn + 1; }
			if (square == 4 && e == 0) { ok = true; e = turn + 1; }
			if (square == 5 && f == 0) { ok = true; f = turn + 1; }
			if (square == 6 && g == 0) { ok = true; g = turn + 1; }
			if (square == 7 && h == 0) { ok = true; h = turn + 1; }
			if (square == 8 && i == 0) { ok = true; i = turn + 1; }
		}
		
		private function findRow(pValue:int){
			if (a == pValue) {
				if (b == pValue && c == pValue) { row = pValue; strike = 1; $SelectedArray = new Array(0,1,2);}
				if (d == pValue && g == pValue) { row = pValue; strike = 4; $SelectedArray = new Array(0,3,6);}
				if (e == pValue && i == pValue) { row = pValue; strike = 7; $SelectedArray = new Array(0,4,8);}
			}
			if (b == pValue && e == pValue && h == pValue) { row = pValue; strike = 5; $SelectedArray = new Array(1,4,7);}
			if (c == pValue) {
				if (f == pValue && i == pValue) { row = pValue; strike = 6; $SelectedArray = new Array(2,5,8);}
				if (e == pValue && g == pValue) { row = pValue; strike = 8; $SelectedArray = new Array(2,4,6);}
			}
			if (d == pValue && e == pValue && f == pValue) { row = pValue; strike = 2; $SelectedArray = new Array(3,4,5); }
			if (g == pValue && h == pValue && i == pValue) { row = pValue; strike = 3; $SelectedArray = new Array(6,7,8);}
		}
		
		
		private function checkGame():void{
			findRow(1);
			findRow(2);
			var gs:String;
			if (row == 0 && a && b && c && d && e && f && g && h && i) {
				row = 3;
				//ties++;
				msgBox.Text = "Good try. Unfortunately, Its a tie.";
				gs = GameResult.DRAW;
			}
			if (row == 1) {
				//if (twoPlayer) losses++;
				//else wins++;
				msgBox.Text = "Good try. Unfortunately, you were not successfull. ";
				gs = GameResult.LOST;
				dimButtons();
			}
			if (row == 2) {
				//if (twoPlayer) wins++;
				//else losses++;
				msgBox.Text = "Congrats, You won the game.";
				gs = GameResult.WON;
				dimButtons();
			}
			if (row){
				trace("Game over..");
				dispatchEvent(new As3FActivityEvent(As3FActivityEvent.COMPLETE,{Status:gs}));
				msgBox.Show();
			}
		}
		
		private function dimButtons(){
			for(var j=0; j<9; j++){
				var btn:SelectableButton = getChildByName("btn" +j ) as SelectableButton
				if($SelectedArray.indexOf(j) < 0){
					
					TweenLite.to(btn, 0.5, {alpha:0.5});
				}
				btn.setState(false);
			}
			
		}
		
		private function onMsgCloseHandler(evt){
			reset();	
		}
	}
}