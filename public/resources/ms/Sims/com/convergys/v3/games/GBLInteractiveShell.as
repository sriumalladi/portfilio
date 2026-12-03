package com.convergys.v3.games {
	
	import flash.display.MovieClip;
	import flash.display.Stage;
	import flash.display.StageAlign;
	import flash.display.StageDisplayState;
	import flash.display.StageScaleMode;
	import flash.net.URLLoader;
	import flash.net.URLRequest;
	import flash.events.Event;
	import com.convergys.v3.events.As3FActivityEvent;
	import com.convergys.v3.events.ButtonEvent;
	import com.convergys.v3.activity.MultiPagePane;
	import com.convergys.v3.games.GBLNavPanel;
	
	import com.convergys.cct.ResourceLoader;
	import com.greensock.TweenLite;
	
	
	public class GBLInteractiveShell extends MovieClip {
		
		public function get ProfileControl():MovieClip{ return $ddMenu;}
		public function get Preloader():UIPreloader{ return $uiPreloader; }
		public function get ContentPage():MultiPagePane {return $contentPageSymbol;}
		public function get NavControl():GBLNavPanel{ return $navPanel};
		
		private var $uiPreloader:UIPreloader;
		private var $resourceLoader:ResourceLoader;
		private var XMLData:XML = null;
		
		
		public function GBLInteractiveShell() {
			// com.convergys.v3.games.GBLInteractiveShell
			stage.align = StageAlign.TOP_LEFT;
			stage.scaleMode = StageScaleMode.NO_SCALE;
			stage.addEventListener(Event.RESIZE ,onStageResize);
			
			$uiPreloader = new UIPreloader();
			$uiPreloader.addEventListener(Event.COMPLETE, onLoadCompleteHandler);
			addChild($uiPreloader);
			setPreLoader(true, "Loading Shell..")
			
			$resourceLoader = new ResourceLoader();
			$resourceLoader.ItemElementName = "Resource";
			var xmlLoader:URLLoader = new URLLoader();
			xmlLoader.addEventListener(Event.COMPLETE, onLoadCompleteHandler);
			xmlLoader.load(new URLRequest("GBLResourcesList.xml"));
			
			
			ProfileControl.setState(false);
			ProfileControl.y = 0;
			ProfileControl.x = stage.stageWidth ;
		}
		
		
		public function updateUI():void
		{
			ProfileControl.x = stage.stageWidth ;
			$mask4ContentPage.width = stage.stageWidth;
			$mask4ContentPage.height = stage.stageHeight
		}
		
		
		protected function createUI():void
		{
			var xData:XML = $resourceLoader.getResourceById("GBLActivityList");
			if(xData == null){
				setPreLoader(false);
			}else{
				setPreLoader(true, "Loading Components");
				ContentPage.PaneInterface = MultiPagePane.SDI;
				ContentPage.Controller = this as MovieClip;
				ContentPage.ItemElementName = "File";
				ContentPage.x = 0;
				ContentPage.y = stage.stageHeight + 10;
				// Mask content
				$mask4ContentPage.x = 0;
				$mask4ContentPage.y = 0;
				$mask4ContentPage.width = stage.stageWidth;
				$mask4ContentPage.height = stage.stageHeight
				ContentPage.mask = $mask4ContentPage;
				//Event 
				ContentPage.addEventListener(As3FActivityEvent.LOAD_PROGRESS, contentPageEvtHandler);
				ContentPage.addEventListener(As3FActivityEvent.INIT_COMPLETE, contentPageEvtHandler);
				ContentPage.addEventListener(As3FActivityEvent.CLOSE_START, contentPageEvtHandler);
				ContentPage.addEventListener(As3FActivityEvent.PAGE_REQUEST, contentPageEvtHandler);
				ContentPage.addEventListener(As3FActivityEvent.PAGE_COMPLETE, contentPageEvtHandler);
				ContentPage.loadComponents(new XML(xData.Components.Component[0].toXMLString()));
				setChildIndex(ContentPage, this.numChildren-1);
				
				NavControl.initialize( new XML(xData.Components.Component[0].toXMLString()) );
				NavControl.addEventListener(ButtonEvent.SELECT,navCtrlEvtHandler);
			}
		}
		
		protected function resourceLoaderEvtHandler( evt:As3FActivityEvent ):void{
			switch(evt.type){
				case As3FActivityEvent.LOAD_PROGRESS :
					$uiPreloader.showProgress( Math.floor(evt.target.Progress * 100) );
					break;
				
				case As3FActivityEvent.LOAD_COMPLETE :
					dispatchEvent(new As3FActivityEvent(As3FActivityEvent.LOAD_COMPLETE));
					break;
				
				case As3FActivityEvent.INIT_COMPLETE :
					dispatchEvent(new As3FActivityEvent(As3FActivityEvent.INIT_COMPLETE));
					createUI();
					break;
			}
		}
		
		protected function contentPageEvtHandler(evt:As3FActivityEvent):void{
			var ypos:Number;
			switch(evt.type){
				case As3FActivityEvent.LOAD_PROGRESS:
					$uiPreloader.showProgress( Math.floor(evt.target.Progress * 100) );
					break;
				case As3FActivityEvent.INIT_COMPLETE:
					trace("all files loaded..");
					setPreLoader(false);
					ypos = 0;
					TweenLite.to(ContentPage,.5,{y:ypos})
					ContentPage.goto(1);
					setChildIndex(ProfileControl, this.numChildren-1);
					setChildIndex(NavControl, this.numChildren-1);
					break;
				case As3FActivityEvent.CLOSE_START:
					//TODO
					break;
				case As3FActivityEvent.PAGE_REQUEST:
					// TODO - 
					trace("Shell R : "+ evt.params.RequestType +" CP"+ ContentPage.CurrentPageID +" Total" + ContentPage.InteractivityCount );
					
					if(evt.params.RequestType == "SKIP" || evt.params.RequestType == "NEXT"){
						ContentPage.goto(ContentPage.CurrentPageID + 1);
					}
					break;
				
				case As3FActivityEvent.PAGE_COMPLETE:
					ContentPage.goto(ContentPage.CurrentPageID + 1);
					break;
				
			}
		}
		
		protected function navCtrlEvtHandler(evt:ButtonEvent){
			ContentPage.goto(evt.target.SelectedIndex + 1);
		}
		
		protected function setPreLoader(isActive:Boolean , text:String = ""){
			if(isActive){
				
				$uiPreloader.y = stage.stageHeight / 2;
				$uiPreloader.x = stage.stageWidth / 2;
			}else{
				$uiPreloader.y = -200;
			}
			
			if(text != ""){
				$uiPreloader.Message = text;
			}
		}		
		
		private function onStageResize(evt:Event):void
		{
			updateUI();
		}
		
		private function onLoadCompleteHandler(evt:Event):void
		{
			if (evt.target.data && XMLData == null)
			{
				XMLData = new XML(evt.target.data);
			}

			if (XMLData != null && $uiPreloader.isLoaded)
			{
				$uiPreloader.Message = "Loading Resources..";
				$resourceLoader.addEventListener(As3FActivityEvent.LOAD_PROGRESS, resourceLoaderEvtHandler);
				$resourceLoader.addEventListener(As3FActivityEvent.LOAD_COMPLETE, resourceLoaderEvtHandler);
				$resourceLoader.addEventListener(As3FActivityEvent.INIT_COMPLETE, resourceLoaderEvtHandler);
				$resourceLoader.load(new XML(XMLData.Resources.toXMLString()));
			}
		}
	}
	
}
