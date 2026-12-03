package com.convergys.v3.games.webchat  {
	
	import flash.display.MovieClip;
	import flash.events.Event;
	import com.convergys.v3.events.ButtonEvent;
	import com.greensock.*;
	import com.convergys.v3.games.ChatBot;
	
	public class SpaceShipUI extends MovieClip 
	{
		//com.convergys.v3.games.webchat.SpaceShipUI
		
		//private var $chatRoomList:Array;
		public function get ChatRoomList(){return $shipChatpanel.getChatRoomList();}
		
		public function SpaceShipUI() {
			// constructor code
			addEventListener(Event.ADDED_TO_STAGE, onAddedToStage);
		}
		
		public function displayTime(seconds:int):void{
			
			var minutes:int = Math.floor(seconds / 60);
			var hour:int = Math.floor(seconds / 3600);
			
			var sHour:String = (hour > 23)? String(hour % 24): String(hour);
			sHour  = (sHour.length == 1) ? "0" + sHour : sHour
			//Min
			var sMinutes:String = (minutes > 59) ? String(minutes % 60): String(minutes);
			sMinutes = (sMinutes.length == 1) ? "0"+ sMinutes : sMinutes;
			//Sec
			var sSeconds:String = (seconds > 59) ? String(seconds % 60) : String(seconds);
			sSeconds = (sSeconds.length == 1) ? "0" + sSeconds : sSeconds

			var rv:String = "";
			//if($Hours){
			//	rv += sHour+ ":";
			//}
			
			rv += sMinutes + ":" + sSeconds;
			$shipBg.displayTime(rv);
		}
		
		public function displayScore(chatCount:Number,hit:Number , time:Number){
			$SummaryText.displayScore("" + chatCount + " chat in "+ (time/60) +" minutes" ,"And your spaceship was hit by " + hit + " rocks!")
		}
		
		public function shoot(){
			$gunRight.gotoAndPlay("ON");
			$gunLeft.gotoAndPlay("ON");
		}
		
		public function pauseGame():void
		{
			TweenLite.to($windScreenDisplay,.5,{alpha:1});
			$shipChatpanel.hide();
			$SummaryText.gotoAndPlay("ON");
		}
		
		protected function onAddedToStage(evt:Event):void
		{
			removeEventListener(Event.ADDED_TO_STAGE, onAddedToStage);
			stage.addEventListener(Event.RESIZE,onStageResize);
			$introText.addEventListener(ButtonEvent.SELECT,onPlayHandler);
			$SummaryText.addEventListener(ButtonEvent.SELECT,onPlayHandler);
			updateUI();
		}
			
		
		
		protected function updateUI(){
			$shipChatpanel.x = (stage.stageWidth/2) - ($shipChatpanel.width / 2) ;
			//$shipBottom.width = stage.stageWidth;
			$shipChatpanel.y = stage.stageHeight - 330;
			$topPanelBg.width = stage.stageWidth;
			$topPanelBg.x = 0;
			$topPanelBg.y = 0;
			
			$bottomPanelBg.x = 0;
			$bottomPanelBg.width = stage.stageWidth;
			
			$panelBg.width = stage.stageWidth;
			$panelBg.x = 0;
			$panelBg.y = stage.stageHeight - 170;
			$gunRight.x = stage.stageWidth - 250;
			
			$glass.height = stage.stageHeight;
			$glass.width = stage.stageWidth;
				
			$shipBg.x = (stage.stageWidth/2) - 630;
			$shipBg.y = 0;
			$windScreenDisplay.x = $shipBg.x + 181;
			$introText.x = $windScreenDisplay.x;
			$introText.y = $windScreenDisplay.y;
			//$shipBg.y = (stage.stageHeight/2) - 360;

		}

		protected function onStageResize(evt:Event):void{
			updateUI();
		}
		
		private function onPlayHandler(evt:ButtonEvent){
			//TweenLite.to($introText,2,{y:0,alpha:1 , delay:.5 , onComplete:tweenCompleteHandler})
			//initializeChatRoom();
			//
			var clip:MovieClip = evt.target as MovieClip;
			TweenLite.to(clip,1,{alpha:0});
			TweenLite.to($windScreenDisplay,1,{alpha:0});
			$shipChatpanel.show();
			dispatchEvent(new ButtonEvent(ButtonEvent.SELECT,evt.params));
			
		}
		
		private function initializeChatRoom(){
			//$chatRoomList = $shipChatpanel.getChatRoomList();
			/*for(var i=0; i<$chatRoomList.length; i++){
				
			}*/
		}

	}
	
}
