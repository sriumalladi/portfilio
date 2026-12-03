package com.convergys.v3.activity.sim{
	
	import flash.display.MovieClip
	import flash.events.Event;
	import flash.events.MouseEvent;
	import com.convergys.v3.events.SimEvent;
	
	import com.greensock.*;
	import com.greensock.loading.*;
	import com.greensock.events.LoaderEvent;
	
	import com.convergys.v3.activity.sim.SimStep;
	
	public class AgentPane extends MovieClip
	{
		private var $currentStep:int = 1;
		private var $state:Boolean;
		private var $stepInfo:XMLList;
		private var $stepClips:Array; // hold the instance of loaded simSteps
		
		private var $progress:Number = 0;
		
		//Events
		public static var STEP_COMPLETE:String = "onStepComplete";
		public static var INIT_COMPLETE:String = "onInitComplete";
		public static var LOAD_COMPLETE:String = "onLoadComplete";
		public static var LOAD_PROGRESS:String = "onLoadProgress";
		
		public function get Progress():Number { return $progress; }
				
		function AgentPane(){
			this.stop();
			disabledClip.buttonMode = false;
			disabledClip.enabled = false;
			disabledClip.addEventListener(MouseEvent.CLICK, onClick);
			disabledClip.alpha = .5;
			setState(false);
			$stepClips = new Array();
		}
		
		/**
		Load all the sim step swf files provided in xmlData, using greenshock LoaderMax and SWFLoader classes
		It dispath onInitComplete event when all loading is complete.
		
		<simStep>
			<Step id="step01" path="path.swf" />
		</simStep>
		
		*/
		public function loadComponents(xmlData:XML):void
		{
			var queue:LoaderMax = new LoaderMax({name:"mainQueue", onProgress:loadProgressHandler, onComplete:loadCompleteHandler, onError:loadErrorHandler});
			$stepInfo = xmlData.Step;
			
			for(var i=0; i< $stepInfo.length(); i++){
				var tmpStep:XML = $stepInfo[i];
				var path:String = tmpStep.attribute("path");
				var id:String = tmpStep.attribute("id");
				var loader:SWFLoader = new SWFLoader(path, {name:id, container:this.stepHolder, x:0, y:0, estimatedBytes:9500});
				queue.append( loader );
			}
			queue.load();
		}
		
		public function setState(pState:Boolean){
			if(!pState){
				disabledClip.visible = true;
				TweenLite.to(disabledClip, 0.5, {alpha:0.75});
				//this.gotoAndStop(1);
			}else{
				TweenLite.to(disabledClip, 0.5, {alpha:0 , onComplete:completeHandler});
			}
			$state = pState;
			//disabledClip.visible = !pState;
		}
		
		public function setComplete(evt:Event = null):void{
			trace("Called ..setting current step as completed");
			dispatchEvent(new Event("onStepComplete"));
		}
		
		public function goto(pStep:int){
			if(! $state){
				setState(true);
			}
			var lastStep:int = $currentStep;
			$currentStep = pStep;
			var st:MovieClip = $stepClips[ $currentStep -1];
			
			if(lastStep != $currentStep ){
				$stepClips[ lastStep -1].alpha = 0;
				$stepClips[ lastStep -1].y = 473
			}
			st.y = 0;
			st.alpha = 1;
			st.Show();
		}
		
		
		private function onClick(evt:MouseEvent){
			//do nothing
		}
		
		private function completeHandler(){
			//do nothing
			disabledClip.visible = false;
		}
		
		 function loadProgressHandler(event:LoaderEvent):void {
		 	$progress = event.target.progress;
			dispatchEvent(new Event("onLoadProgress"));
	 	}
	 
		private function loadCompleteHandler(evt:LoaderEvent):void {
			 stepHolder.mask = MaskClip;
			 var t:LoaderMax = evt.target as LoaderMax;
			 for(var i=0; i< $stepInfo.length(); i++){
				var tmpStep:XML = $stepInfo[i];
				var id:String = tmpStep.attribute("id");
			 	var ld:SWFLoader =   t.getLoader(id) as SWFLoader;
				var st:MovieClip = ld.getSWFChild("Step") as MovieClip;
				st.addEventListener(AgentPane.STEP_COMPLETE,setComplete);
				$stepClips.push(st);
				if(i>0){
					st.alpha = 0;
					st.y = 473;
				}
			 }
			 
			 dispatchEvent(new Event("onLoadComplete"));
		 }
		 
		 function loadErrorHandler(event:LoaderEvent):void {
			 trace("error occured with " + event.target + ": " + event.text);
		 }
		
	}
}