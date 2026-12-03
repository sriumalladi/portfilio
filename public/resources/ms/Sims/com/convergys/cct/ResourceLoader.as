/**
*  VERSION: 1.0
*  AUTHOR : AJO K JOSE <> ajo.jose@gmail.com
*  DATE: 31-07-2013
* <b>Copyright 2013, Ajo K Jose. All rights reserved.</b> 
**/

package com.convergys.cct
{
	import flash.events.EventDispatcher;
	import com.greensock.loading.*;
	import com.greensock.events.LoaderEvent;
	
	
	import com.convergys.v3.events.As3FActivityEvent;
	import flash.utils.getQualifiedClassName;
	
	/**
	 * <b>Copyright 2011, Ajo K Jose. All rights reserved.</b> 
	 * 
	 * @author Ajo K Jose, ajo.jose@gmail.com / ajo.jose@convergys.com
	 */
	public class ResourceLoader extends EventDispatcher
	{
		protected var $XmlItemList:XMLList;
		protected var $ItemElementName:String = "Step";
		protected var $progress:Number = 0;// return the loading progress
		protected var $loadQueue:LoaderMax;
		
		public function get Progress():Number { return $progress; }
		public function set ItemElementName(value:String){ $ItemElementName = value; }
		
	
		public function load(xmlData:XML):void
		{
			$loadQueue = new LoaderMax({name:"ResourceQueue",onProgress:loadProgressHandler,onComplete:loadCompleteHandler,onError:loadErrorHandler});
			$XmlItemList = xmlData[$ItemElementName];
			//$InteractivityData = new Array();
		
			for (var i=0; i< $XmlItemList.length(); i++)
			{
				var tmpStep:XML = $XmlItemList[i];
				var path:String = tmpStep.attribute("path");
				var id:String = tmpStep.attribute("id");
				var type:String = tmpStep.attribute("type");
				var ldr;
				if(type == "MP3"){
					ldr = new MP3Loader(path, {name:id, autoPlay:false, estimatedBytes:245760});
				}
				
				if(type == "XML"){
					ldr = new XMLLoader(path, {name:id, estimatedBytes:245760});
				}
				
				if(type == "IMAGE"){
					ldr =  new ImageLoader(path, {name:id, estimatedBytes:245760});
				}
				//var clip:MovieClip = getContentHolder()
				//var loader:SWFLoader = new SWFLoader(path,{name:id,container:clip,x:0,y:0,estimatedBytes:245760});
				$loadQueue.append( ldr );
			}
			$loadQueue.load();
		}
		
		public function getResourceById(id:String):*
		{
			return $loadQueue.getContent(id);
		}
		
		protected function initializeComponents():void
		{
			dispatchEvent(new As3FActivityEvent(As3FActivityEvent.INIT_COMPLETE));
		}
		
		protected function loadProgressHandler(event:LoaderEvent):void
		{
			$progress = event.target.progress;
			dispatchEvent(new As3FActivityEvent(As3FActivityEvent.LOAD_PROGRESS));
		}
		
		protected function loadCompleteHandler(evt:LoaderEvent):void
		{
			var t:LoaderMax = evt.target as LoaderMax;
			dispatchEvent(new As3FActivityEvent(As3FActivityEvent.LOAD_COMPLETE));
			initializeComponents();
		}
		
		protected function loadErrorHandler(event:LoaderEvent):void
		{
			trace("error occured with " + event.target + ": " + event.text);
		}
	}

}