package com.convergys.v3.games.rivercrossing
{
	import com.convergys.v3.events.ButtonEvent;
	import com.convergys.v3.events.As3FGameEvent;
	import flash.external.ExternalInterface;
	//import com.convergys.v3.games.ChatBot;
	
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
	
	import flash.net.URLRequest;
	import flash.net.URLRequestMethod
	import flash.net.URLVariables;
	import flash.net.URLLoader;
	import flash.net.URLLoaderDataFormat;
	import flash.events.Event;

	
	public class RiverCrossingMain extends MovieClip {
		// com.convergys.v3.games.rivercrossing.RiverCrossingMain
		
		private var clip:MovieClip;
		//private var $chatRoomList:Array;
		//private var $gameTimer:Timer;
		//private var $chatDataList:Array;
		//private var $completedChatLogs:Array;
		//private var $hitCount:Number = 0;
		//private var isAudioOn = true;
		private var $selection:String = "Currency"; 
		private var $label:String = "Currency";
		private var $assessmentData:XMLList;
		private var $assessmentArray:Array = new Array();
		private var $currentQuestionID:Number = 0;
		
		private var $employeeId:String = "10000000000";
		
		

		public function RiverCrossingMain() {
			// constructor code
			addEventListener(Event.ADDED_TO_STAGE, onAddedToStage);
		}
		
		protected function onAddedToStage(evt:Event):void
		{
			removeEventListener(Event.ADDED_TO_STAGE, onAddedToStage);
			this.stop();
			clip = this.parent as MovieClip;
			clip.CurrentPageClip = this;
			stage.addEventListener(Event.RESIZE,onStageResize);
			
			$gameView.mask = $maskClip;
			
			updateUI();
			Homebtn.addEventListener(ButtonEvent.CLICK,onBtnHandler);
			Homebtn.tabEnabled= false;
			auIntroBgMusic.gotoAndPlay("ON");
			$gameIntro.addEventListener(ButtonEvent.SELECT,onBtnHandler);
			$gameSummary.addEventListener(ButtonEvent.SELECT,onBtnHandler);
			$gameQuestionClip.alpha = 0;
			$gameSummary.alpha = 0;
			$scoreBoard.alpha = 0;
			
			$gameView.addEventListener(As3FGameEvent.SUCCESS,onGameViewEvtHandler);
			$gameView.addEventListener(As3FGameEvent.COMPLETE,onGameViewEvtHandler);
		}
		
		
		protected function onStageResize(evt:Event):void{
			updateUI();
		}
		
		protected function updateUI(){
			Homebtn.x = stage.stageWidth - (Homebtn.width + 8);
			Homebtn.y = 115;
			
			$maskClip.x = 0;
			$maskClip.y = 0;
			$maskClip.width = stage.stageWidth;
			$maskClip.height = 720;
			$gameBg.width = stage.stageWidth;
			$gameBg.height = stage.stageHeight + 10;
			
			$gameQuestionClip.x = (stage.stageWidth/2) - ($gameQuestionClip.width/2);
			$gameIntro.x = (stage.stageWidth/2) - 469;
			$gameSummary.x = (stage.stageWidth/2) - 469;
		}
		
		

		private function onBtnHandler(evt:ButtonEvent):void
		{

			switch (evt.target){
				case Homebtn:
					auGameBgMusic.gotoAndPlay("OFF");
					this.soundTransform = new SoundTransform(0.0,0);
					clip.closePage();
					break;
				case $gameIntro:
					if(evt.params != null ){
						if(evt.params.Difficulty){ 
							$selection = evt.params.Difficulty; 
							$label = evt.params.Label;
							//trace($label);
						}
					}
					var xData:XML = new XML(LoaderMax.getContent( "usculture" ));
					
					if($selection == "General"){
						var xDataSring = "<General>"
						for(var i=0; i < xData.elements("*").length() ; i++){
							var nXML = new XML( xData.elements("*")[i].toXMLString());
							var t:Number = nXML.elements("*").length();
							var n1:Number = Math.floor(Math.random() * t);
							var n2:Number = getRandomNumber(n1,t );
							xDataSring += nXML.elements("*")[n1].toString();
							xDataSring += nXML.elements("*")[n2].toString();
						}
						xDataSring += "</General>"
						var tmp:XML = new XML(xDataSring);
						$assessmentData = tmp.Question
						$assessmentArray = new Array(0,1,2,3,4,5,6,7,8,9);
						trace("amst - " + $assessmentData.length());
					}else{
						$assessmentData = xData[$selection].Question;
						$assessmentArray = new Array();
						getRandomArray();
					}
					$currentQuestionID = 0;
					auIntroBgMusic.gotoAndPlay("OFF");
					auGameBgMusic.gotoAndPlay("ON");
					TweenLite.to($gameIntro,1,{ alpha:0 , onComplete:tweenCompleteHandler});
					break;
				case $gameSummary:
					$gameSummary.y = 0 - ($gameSummary.height + 100);
					$gameIntro.y = 0;
					TweenLite.to($gameIntro,1,{ alpha:1});
					$gameIntro.gotoAndPlay(5);
					break;
			}
		}
		

		private function initialize(){
			
			$gameView.initialize();
			$gameQuestionClip.setText("");
			TweenLite.to($gameQuestionClip,.5,{ alpha:1 });
			TweenLite.to($scoreBoard,.5,{ alpha:1 });
			$gameSummary.y = 0 - ($gameSummary.height + 100);
			$scoreBoard.setText("");
			displayQuestion();
		}
		
		private function displayQuestion(){
			if( $currentQuestionID >= 10 ){
				auDogBark.gotoAndPlay("ON");
				$gameQuestionClip.setText("<b>Click Hicks to jump on to the rock to save Hicks!</b>");
				$gameQuestionClip.setInstruction(" ");
				return;
			}
			$scoreBoard.setText("Q: "+ ($currentQuestionID+1) +" / 10 | Score "+ $gameView.getScore() );
			var r = $assessmentArray[$currentQuestionID];
			var q = $assessmentData[r].Text;
			$gameQuestionClip.setText(q);
			$gameQuestionClip.setInstruction("Mouse over the stones to reveal options. Click the correct stone to jump.");
			$gameView.setOptions($assessmentData[r]);
		}
		
		private function onGameViewEvtHandler(evt:As3FGameEvent){

			switch(evt.type){
				case As3FGameEvent.SUCCESS:
					//trace("Score: "+ $gameView.getScore() +"/"+ ($currentQuestionID+1)* 2 );
					$currentQuestionID += 1;
					displayQuestion();
					break;
				case As3FGameEvent.RESPOND:
					
					break;
				case As3FGameEvent.COMPLETE:
					$scoreBoard.setText("");
					$gameQuestionClip.setText("");
					$screenDisplay.y = 0;
					auGameBgMusic.gotoAndStop("OFF");
					auDogBark.gotoAndStop("OFF");
					auIntroBgMusic.gotoAndPlay("ON");
					TweenLite.to($gameQuestionClip,.3,{ alpha:0 });
					TweenLite.to($scoreBoard,.3,{ alpha:0 });
					$gameSummary.y = 0
					TweenLite.to($gameSummary,.5,{ alpha:1 });
					var msg = "" + $gameView.getScore() +" Points";
					$gameSummary.displayScore(msg);
					$gameSummary.gotoAndPlay("ON");
					var p = ($gameView.getScore() / 20)* 100;
					//---------------------------
					/* Reporting....*/
					//---------------------------
					
					ExternalInterface.call("submitRiverCrossingData", $selection, $label ,p );

					/*var urlReq1:URLRequest = new URLRequest("https://learningcloud.convergys.com/sandbox/recordCCScore.php");
					urlReq1.method = URLRequestMethod.POST;

					var urlvars1:URLVariables = new URLVariables();
					urlvars1.empID = $employeeId;
					urlvars1.sectionID = $selection;
					urlvars1.sectionText = $label;
					urlvars1.score =  p;
					urlReq1.data = urlvars1; 
						
					var urlLdr1:URLLoader = new URLLoader(urlReq1);
					urlLdr1.addEventListener(Event.COMPLETE, reportingCompleteHandler); 
					urlLdr1.dataFormat = URLLoaderDataFormat.VARIABLES; 
					urlLdr1.load(urlReq1);*/

					/* end of reporting..*/
					
					
					ExternalInterface.call("setScore", p );
					break;
					
			}
		}
		
		function reportingCompleteHandler(evt:Event){
			trace("done.." );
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
			//$ShipUI.shoot();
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
				//auHit.gotoAndPlay("ON");
				//$hitCount += 1;
				//shakeTween($ShipUI, 20);
				TweenLite.to(mc,.3,{y:800,ease:Bounce.easeIn, onComplete:AsteroidCompleteHandler ,onCompleteParams:[mc,true]});
			}else{
				mc.scaleX = .1;
				mc.scaleY = .1;
				mc.y = 10;
				mc.hide();
				
				//if($gameTimer.running){
					//var chatrroom:ChatBot = $chatRoomList[mc.ID - 1] as ChatBot;
					//chatrroom.addToLog('<TEXTFORMAT LEADING="2"><P ALIGN="LEFT"><FONT COLOR="#FF6600" LETTERSPACING="0" KERNING="0"> > Customer is wating for your response</FONT></P></TEXTFORMAT><br/>');
					//fireAsteroid(mc.ID);
				//}
			}
		}


		private function onPlayHandler(evt:ButtonEvent){
			if(evt.params != null ){
				if(evt.params.Difficulty){
					$selection = evt.params.Difficulty;
					$label = evt.params.Label;
					trace($label);
				}
			}
			
			var xData:XML = new XML(LoaderMax.getContent( "usculture" ));
			$assessmentData = xData[$selection].Question;
			$assessmentArray = new Array();
			getRandomArray();
			
			auIntroBgMusic.gotoAndPlay("OFF");
			auGameBgMusic.gotoAndPlay("ON");
			
			TweenLite.to($gameIntro,1,{ alpha:0 , onComplete:tweenCompleteHandler});
			
			//$PlanetUI.startGame();
			//$ShipUI.displayTime("10 Min" );
			//$hitCount = 0;
			//$gameTimer = new Timer(1000,(60*10));
			//$gameTimer.addEventListener(TimerEvent.TIMER_COMPLETE,$gameTimerHandler);
			//$gameTimer.addEventListener(TimerEvent.TIMER,function(evt:TimerEvent){$ShipUI.displayTime($gameTimer.repeatCount - $gameTimer.currentCount);});
			//$gameTimer.start();
			//initializeChatRoom();
		}
		
		private function getRandomArray(){
			var r:Number = Math.floor(Math.random() * $assessmentData.length());
			if($assessmentArray.length <= 10){
				if($assessmentArray.indexOf(r) == -1){
					$assessmentArray.push(r);
				}
				getRandomArray();
			}else{
				trace("done " + $assessmentArray);
			}
		}
		
		private function getRandomNumber(notNumber, topLimit):Number{
			var r:Number = Math.floor(Math.random() * topLimit );
			if(r == notNumber ){
				return getRandomNumber(notNumber,topLimit);
			}else{
				return r;
			}
		}
		
		private function $gameTimerHandler(evt:TimerEvent){
			//$PlanetUI.pauseGame();
			//$ShipUI.pauseGame();
			//$ShipUI.displayScore($completedChatLogs.length , $hitCount , $gameTimer.repeatCount );
			//shootAsteroid(1);
			//shootAsteroid(2);
			//for(var i=0; i<$chatRoomList.length; i++){
			//	var chatrroom:ChatBot = $chatRoomList[i] as ChatBot;
			//	chatrroom.close();
			//}
		}



		function shakeTween(item:MovieClip, repeatCount:int):void
		{
		   TweenMax.to(item,0.1,{repeat:repeatCount-1, y:item.y+(1+Math.random()*5), x:item.x+(1+Math.random()*5), delay:0.1, ease:Expo.easeInOut});
		   TweenMax.to(item,0.1,{y:item.y, x:item.x, delay:(repeatCount+1) * .1, ease:Expo.easeInOut});
		}
		
		function tweenCompleteHandler(){
			$gameIntro.y = 0 - ($gameIntro.height + 100);
			$screenDisplay.y = 0 - ($screenDisplay.height + 100);
			initialize();
		}


	}
	
}
