package com.convergys.v3.games.webchat
{
	import com.convergys.v3.events.ButtonEvent;
	import com.convergys.v3.events.As3FGameEvent;
	import com.convergys.v3.games.ChatBot;
	
	import flash.display.Stage;
	import flash.events.Event;
	import flash.utils.Timer;
	import flash.events.TimerEvent;
	import flash.display.MovieClip;

	import com.greensock.*;
	import com.greensock.easing.*;	
	import com.greensock.loading.LoaderMax;
	import flash.media.Sound;
	import flash.media.SoundTransform;
	
	
	
	public class WebChatMain extends MovieClip {
		// com.convergys.v3.games.webchat.WebChatMain
		
		private var clip:MovieClip;
		private var $chatRoomList:Array;
		private var $gameTimer:Timer;
		private var $chatDataList:Array;
		private var $completedChatLogs:Array;
		private var $hitCount:Number = 0;
		private var isAudioOn = true;
		private var $difficulty:Number = 1; 
		

		public function WebChatMain() {
			// constructor code
			addEventListener(Event.ADDED_TO_STAGE, onAddedToStage);
		}
		
		protected function onAddedToStage(evt:Event):void
		{
			removeEventListener(Event.ADDED_TO_STAGE, onAddedToStage);
			clip = this.parent as MovieClip;
			clip.CurrentPageClip = this;
			stage.addEventListener(Event.RESIZE,onStageResize);
			
			updateUI();
			Homebtn.addEventListener(ButtonEvent.CLICK,onBtnHandler);
			Homebtn.tabEnabled= false;
			$ShipUI.addEventListener(ButtonEvent.SELECT,onPlayHandler);
			TweenLite.to($PlanetUI,2,{y:0,alpha:1 , delay:.5 , onComplete:tweenCompleteHandler});
			auIntroBgMusic.gotoAndPlay("ON");
		}
		
		protected function onStageResize(evt:Event):void{
			updateUI();
		}
		
		protected function updateUI(){
			Homebtn.x = stage.stageWidth - (Homebtn.width + 8);
			Homebtn.y = 115;
			
			
			/*btnAudioOn.y = 110;
			btnAudioOff.x = 110;
			
			if(isAudioOn){
				btnAudioOn.x = Homebtn.x;
				btnAudioOff.x = Homebtn.x + 200;
			}else{
				btnAudioOff.x = Homebtn.x;
				btnAudioOn.x = Homebtn.x + 200;
			}*/
			
			asteroid1.x = (stage.stageWidth/2);
			asteroid2.x = asteroid1.x - 460;
			asteroid3.x = asteroid1.x + 460;
		}
		
		

		private function onBtnHandler(evt:ButtonEvent):void
		{

			switch (evt.target){
				case Homebtn:
					auGameBgMusic.gotoAndPlay("OFF");
					this.soundTransform = new SoundTransform(0.0,0);
					clip.closePage();
					break;
				/*case btnAudioOn:
					this.soundTransform = new SoundTransform(0.0,0);
					isAudioOn = false;
					btnAudioOff.x = Homebtn.x;
					btnAudioOn.x = Homebtn.x + 200;
					break;
				case btnAudioOff:
					this.soundTransform = new SoundTransform(1,0);
					isAudioOn = false;
					btnAudioOn.x = Homebtn.x;
					btnAudioOff.x = Homebtn.x + 200;
					break;*/
				
			}
			
			
		}
		

		private function initializeChatRoom(){
			//$chatDataList = new Array("gameChatData1","gameChatData2","gameChatData3","gameChatData4","gameChatData5","gameChatData6","gameChatData7");
			$chatDataList = new Array("gameChatData1","gameChatData2","gameChatData3","gameChatData4","gameChatData5","gameChatData6","gameChatData7","gameChatData8","gameChatData9","gameChatData10");
			$completedChatLogs = new Array();
			
			$chatRoomList = $ShipUI.ChatRoomList;
			
			for(var i=0; i<$chatRoomList.length; i++){
				var chatrroom:ChatBot = $chatRoomList[i] as ChatBot;
				chatrroom.ID = i+1;
				chatrroom.addEventListener(As3FGameEvent.REQUEST,onChatRoomEvtHandler);
				chatrroom.addEventListener(As3FGameEvent.RESPOND,onChatRoomEvtHandler);
				chatrroom.addEventListener(As3FGameEvent.COMPLETE,onChatRoomEvtHandler);
				var asteroid:MovieClip = this["asteroid" + (i+1) ];
				asteroid.ID = i+1;
			}
			startChat(0);
			
			if($difficulty == 2 || $difficulty == 3 ){
				var secondChat:Timer = new Timer(120000,1);
				secondChat.addEventListener(TimerEvent.TIMER_COMPLETE,function(evt){startChat(1);}); 
				secondChat.start();
			}
			
			if($difficulty == 3 ){
				var ThirdChat:Timer = new Timer(240000,1);
				ThirdChat.addEventListener(TimerEvent.TIMER_COMPLETE,function(evt){startChat(2);}); 
				ThirdChat.start();
			}
		}
		
		private function startChat(roomID:Number){
			
			if($chatDataList.length <= 0 || ! $gameTimer.running){
				return;
			}
			var random = Math.floor( Math.random() * $chatDataList.length -1 );
			//trace(random +" || "+ $chatDataList.length +"--"+ $chatDataList[random]);
			var xData:XML = new XML(LoaderMax.getContent( $chatDataList[random] ));
			var chatrroom:ChatBot = $chatRoomList[roomID] as ChatBot;
			chatrroom.GenericXML = new XML(LoaderMax.getContent( "genericChat" ));
			chatrroom.initialize(xData);
			$chatDataList.splice(random,1);
		}
		
		private function onChatRoomEvtHandler(evt:As3FGameEvent){
			var chatrroom:ChatBot = evt.target as ChatBot;
			switch(evt.type){
				case As3FGameEvent.REQUEST:
					fireAsteroid(chatrroom.ID);
					auBeep.gotoAndPlay("ON");
					break;
				case As3FGameEvent.RESPOND:
					shootAsteroid(chatrroom.ID);
					break;
				case As3FGameEvent.COMPLETE:
					auComplete.gotoAndPlay("ON");
					$completedChatLogs.push(chatrroom.ChatLog);
					var nextChat:Timer = new Timer(60000,1);
					nextChat.addEventListener(TimerEvent.TIMER_COMPLETE,function(evt){startChat(chatrroom.ID - 1 );}); 
					nextChat.start();	
					break;
					
			}
		}
		
		private function fireAsteroid(id:Number):void{
			var asteroid:MovieClip = this["asteroid" + id ];
			if(asteroid.isOnTranstion){
				return;
			}
			asteroid.show();
			//asteroid.isOnTranstion = true;
			asteroid.y = 200;
			TweenLite.to(asteroid,28,{scaleX:1,scaleY:1,ease:Expo.easeOut, overwrite:false , onComplete:AsteroidCompleteHandler ,onCompleteParams:[asteroid,false,true]})
			//TweenLite.to(asteroid,12,{scaleX:1,scaleY:1,y:200,ease:Expo.easeOut ,overwrite:false})
			//TweenLite.to(asteroid,8,{y:100,ease:Expo.easeOut, overwrite:false , onComplete:AsteroidCompleteHandler ,onCompleteParams:[asteroid,false,true]})
		}
		
		private function shootAsteroid(id:Number):void{
			$ShipUI.shoot();
			var asteroid:MovieClip = this["asteroid" + id ];
			TweenLite.killTweensOf(asteroid);
			asteroid.gotoAndPlay("OFF");
		}
		
		private function AsteroidCompleteHandler(mc:MovieClip,shouldReset:Boolean ,shouldRepeat:Boolean = false):void
		{
			//trace("Anim complted" + mc.isOnTranstion);
			if(shouldRepeat){
				//trace("Stro SpeedUp" + mc.isOnTranstion);
				TweenLite.to(mc,3,{scaleX:3,scaleY:3,y:270,ease:Expo.easeOut, onComplete:AsteroidCompleteHandler ,onCompleteParams:[mc,false,false]});
				return;
			}
			
			if(!shouldReset){
				auHit.gotoAndPlay("ON");
				$hitCount += 1;
				shakeTween($ShipUI, 20);
				TweenLite.to(mc,.3,{y:800,ease:Bounce.easeIn, onComplete:AsteroidCompleteHandler ,onCompleteParams:[mc,true]});
			}else{
				mc.scaleX = .1;
				mc.scaleY = .1;
				mc.y = 10;
				mc.hide();
				
				if($gameTimer.running){
					var chatrroom:ChatBot = $chatRoomList[mc.ID - 1] as ChatBot;
					chatrroom.addToLog('<TEXTFORMAT LEADING="2"><P ALIGN="LEFT"><FONT COLOR="#FF6600" LETTERSPACING="0" KERNING="0"> > Customer is wating for your response</FONT></P></TEXTFORMAT><br/>');
					fireAsteroid(mc.ID);
				}
			}
		}


		private function onPlayHandler(evt:ButtonEvent){
			if(evt.params != null ){
				if(evt.params.Difficulty){
					$difficulty = evt.params.Difficulty;
				}
			}
			//trace("$difficulty" + $difficulty);
			auIntroBgMusic.gotoAndPlay("OFF");
			auGameBgMusic.gotoAndPlay("ON");
			$PlanetUI.startGame();
			//$ShipUI.displayTime("10 Min" );
			$hitCount = 0;
			$gameTimer = new Timer(1000,(60*10));
			$gameTimer.addEventListener(TimerEvent.TIMER_COMPLETE,$gameTimerHandler);
			$gameTimer.addEventListener(TimerEvent.TIMER,function(evt:TimerEvent){$ShipUI.displayTime($gameTimer.repeatCount - $gameTimer.currentCount);});
			$gameTimer.start();
			initializeChatRoom();
		}
		
		private function $gameTimerHandler(evt:TimerEvent){
			$PlanetUI.pauseGame();
			$ShipUI.pauseGame();
			$ShipUI.displayScore($completedChatLogs.length , $hitCount , $gameTimer.repeatCount );
			shootAsteroid(1);
			shootAsteroid(2);
			for(var i=0; i<$chatRoomList.length; i++){
				var chatrroom:ChatBot = $chatRoomList[i] as ChatBot;
				chatrroom.close();
			}
		}



		function shakeTween(item:MovieClip, repeatCount:int):void
		{
		   TweenMax.to(item,0.1,{repeat:repeatCount-1, y:item.y+(1+Math.random()*5), x:item.x+(1+Math.random()*5), delay:0.1, ease:Expo.easeInOut});
		   TweenMax.to(item,0.1,{y:item.y, x:item.x, delay:(repeatCount+1) * .1, ease:Expo.easeInOut});
		}

		function tweenCompleteHandler(){
			shakeTween($ShipUI, 5);
		}

	}
	
}
