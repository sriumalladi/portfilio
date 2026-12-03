
package com.convergys.v3.core
{
	import flash.display.MovieClip;

	public interface IPage
	{
		function set PageData(pageData:Array);
		function set ConfigData(xmlList:XMLList):void;
		
		function getContentHolder():MovieClip;
		function goTo(pID:Number):void;
		function goToNextPage():void;
		function goToPreviousPage():void;
		function initialize():void;
		
	}
}