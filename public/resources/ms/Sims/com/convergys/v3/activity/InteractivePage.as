package com.convergys.v3.activity
{

	import flash.display.MovieClip;
	import flash.media.SoundTransform;
	import flash.media.SoundMixer;
	
	import com.convergys.v3.events.As3FActivityEvent;
	import com.convergys.v3.controls.As3FButton;
	import com.convergys.v3.events.ButtonEvent;
	

	public class InteractivePage extends MovieClip
	{

		protected var $previousButton:As3FButton = null;
		protected var $nextButton:As3FButton = null;
		//protected var $backButton:As3FButton = null;
		
		protected var $totalPages:Number = 1;
		
		protected var $state:Boolean;
		private var $currentStep:Number = 0;
		
		protected var $XMLData:XML;
		private var $currentPageClip:MovieClip;
		
		
		
		public function set CurrentPageClip(value:MovieClip){$currentPageClip = value;};
		public function get CurrentPageClip():MovieClip{return $currentPageClip;}
		
		public function get CurrentPageID():Number{ return $currentStep; }
		public function set TotalPages(value:Number){ $totalPages = value;}
		public function get TotalPages():Number{ return $totalPages; }
		public function set NextButton(value:As3FButton){ $nextButton = value; addAS3FButton(value); }
		public function set PreviousButton(value:As3FButton){ $previousButton = value; addAS3FButton(value); }
		
		//com.convergys.v3.activity.InteractivePage
		function InteractivePage()
		{
			this.stop();
			//this.Show();
			
		}

		public function setState(pState:Boolean)
		{
			$state = pState;
			//$nextButton.alpha = 0;
			$nextButton.setState(false);
		}
		
		public function initialize(xmlData:XML){
			//trace("initialize executed with -"+ xmlData);
			$XMLData = xmlData
			//trace("sub"+ xmlData["SubStep"][0]);
		}

		public function Show():void
		{
			$currentStep = 0;
			goToNext();
			
		}
		
		public function Hide():void
		{
			var muteTrans:SoundTransform = new SoundTransform(0.0,0);
			CurrentPageClip.soundTransform = muteTrans;
			$currentStep = 0;
			gotoAndStop(1);
		}

		public function goToNext():void
		{
			SoundMixer.stopAll();
			$currentStep +=  1;
			gotoAndStop("S" + $currentStep);
			updateNav();
		}
		
		public function goToPrevious(){
			SoundMixer.stopAll();
			$currentStep -=  1;
			gotoAndStop("S" + $currentStep);
			updateNav();
		}
		
		public function getCurrentPageData():XML
		{
			return $XMLData["SubStep"][$currentStep-1];
		}

		public function setComplete()
		{
			dispatchEvent(new As3FActivityEvent(As3FActivityEvent.COMPLETE));
		}

		public function onStartDrag():void
		{
			dispatchEvent(new As3FActivityEvent(As3FActivityEvent.DRAG_ITEM));
		}

		public function closePage()
		{
			trace("Close Page -" + this);
			dispatchEvent(new As3FActivityEvent(As3FActivityEvent.CLOSE));
		}
		
		public function minimizePage(){
			dispatchEvent(new As3FActivityEvent(As3FActivityEvent.MINIMIZE));
		}
		
		public function maximizePage(){
			dispatchEvent(new As3FActivityEvent(As3FActivityEvent.MAXMIZE));
		}


		public function setInstruction(txt:String)
		{
			dispatchEvent(new As3FActivityEvent(As3FActivityEvent.INSTRUCTION_SHOW,{Text:txt}));
		}
		
		public function requestPage(objReq:Object):void{
			dispatchEvent(new As3FActivityEvent(As3FActivityEvent.PAGE_REQUEST,objReq));
		}

		//internal function initializeState():void {}
		
		protected function onBtnHandler(evt:ButtonEvent):void
		{
			
			if(evt.target == $nextButton){
				goToNext()
			}
			
			if(evt.target == $previousButton){
				goToPrevious();
			}
			
			if(evt.target.name == "Homebtn"){
				//SoundMixer.stopAll();
				//goToHome();
			}
	
		}
		
		protected function addAS3FButton( pBtn:As3FButton ):void{
			pBtn.addEventListener(ButtonEvent.CLICK,onBtnHandler);
		}
		
		protected function updateNav(){
			if($previousButton == null || $nextButton == null){
				return;
			}
			
			if( CurrentPageID  >= TotalPages){
				$nextButton.setState(false);
				//TweenLite.to(btnNext, 0.5, {alpha:0});
			}else{
				$nextButton.setState(true);
				//TweenLite.to(btnNext, 0.5, {alpha:1});
			}
			
			if(CurrentPageID <= 1){
				$previousButton.setState(false);
				//TweenLite.to(btnBack, 0.5, {alpha:0});
			}else{
				$previousButton.setState(true);
				//TweenLite.to(btnBack, 0.5, {alpha:1});
			}
		}

	}

}