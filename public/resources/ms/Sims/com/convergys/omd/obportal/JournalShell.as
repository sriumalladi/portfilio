/**
*  VERSION: 1.0
*  AUTHOR : AJO K JOSE <> ajo.jose@gmail.com
*  DATE: 27-02-2014
* <b>Copyright 2014, Ajo K Jose. All rights reserved.</b> 
**/

package com.convergys.omd.obportal {
	//com.convergys.omd.obportal.JournalShell
	import flash.display.MovieClip;
	import UIPreloader;
	import flash.display.Loader;
	import flash.net.URLRequest;
	import flash.events.Event;
	import flash.events.ProgressEvent;
	import flash.media.SoundMixer;
	import com.convergys.v3.events.As3FActivityEvent;
	
	
	
	public class JournalShell extends MovieClip 
	{
		private var uiPreloader:UIPreloader;
		private var loader:Loader;
		private var activity:MovieClip;
		
		protected var $controller:MovieClip = null;
		
		public function set Controller(value:MovieClip){ $controller = value; }
		
		public function JournalShell(){
			
		}
		
		public function close(){
			actCloseHandler(new As3FActivityEvent(As3FActivityEvent.CLOSE));
		}
		
		protected function onAddedToStage(evt:Event):void
		{
			trace("JournalShell Added To Stage");
			removeEventListener( Event.ADDED_TO_STAGE,onAddedToStage );
			
		}
		
		public function initialize(xmlData:XML):void{
			uiPreloader = new UIPreloader();
			uiPreloader.Message = "Loading Journal Page";
			this.addChild(uiPreloader);
			uiPreloader.y = 600 / 2;
			uiPreloader.x = 1030 / 2;
			
			
			loader = new Loader();
			loader.contentLoaderInfo.addEventListener(Event.INIT , initHandler);
			loader.contentLoaderInfo.addEventListener(ProgressEvent.PROGRESS , progresstHandler);
			var urlReg:URLRequest = new URLRequest(xmlData.attribute("path"));
			//trace("urlReg "+ xmlData.attribute("path"));
			loader.load(urlReg);
		}
		
		public function distroy(){
			activity.gotoAndStop(1);
			removeChild(loader);
			SoundMixer.stopAll();
			loader = null;
			
		}
		
		private function initHandler(evt:Event){
			removeChild(uiPreloader);
			uiPreloader = null;
			
			addChild(loader);
			var t:MovieClip = loader.content as MovieClip;
			activity = t.getChildByName("File") as MovieClip;
			activity.addEventListener(As3FActivityEvent.CLOSE,actCloseHandler);
			activity.addEventListener(As3FActivityEvent.PAGE_REQUEST , actPageReqHandler);
			activity.addEventListener(As3FActivityEvent.COMPLETE,actCompleteHandler);
			activity.Show();
			
			
		}
		
		private function progresstHandler(evt:ProgressEvent){
			var p:Number = Math.floor((evt.bytesLoaded / evt.bytesTotal)*100);
			uiPreloader.showProgress( p);
			
		}
		
		private function actCloseHandler(evt:As3FActivityEvent){
			SoundMixer.stopAll();
			dispatchEvent(new As3FActivityEvent(As3FActivityEvent.CLOSE));
		}
		
		private function actCompleteHandler(evt:As3FActivityEvent){
			SoundMixer.stopAll();
			dispatchEvent(new As3FActivityEvent(As3FActivityEvent.COMPLETE));
		}
		
		private function actPageReqHandler(evt:As3FActivityEvent){
			SoundMixer.stopAll();
			//trace( );
			distroy();
			initialize(new XML($controller.getProcess(evt.params.moduleID,evt.params.lessonID,evt.params.pageID).File.toXMLString()));
			//dispatchEvent(new As3FActivityEvent(As3FActivityEvent.PAGE_REQUEST,{action:"ShowHome" , pageID:0 , text:"Home"}));
		}
		
	}
}