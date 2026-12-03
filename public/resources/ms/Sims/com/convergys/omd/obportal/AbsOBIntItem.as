/**
*  VERSION: 1.0
*  AUTHOR : AJO K JOSE <> ajo.jose@gmail.com
*  DATE: 25-01-2014
* <b>Copyright 2014, Ajo K Jose. All rights reserved.</b> 
**/

package com.convergys.omd.obportal{
	
	import flash.display.MovieClip
	import flash.geom.Point;
	
	public class AbsOBIntItem extends MovieClip
	{
		/**
		 * <b>Copyright 2014, Ajo K Jose. All rights reserved.</b> 
		 * 
		 * @author Ajo K Jose, ajo.jose@gmail.com / ajo.jose@convergys.com
		 */
		 
		protected var $disLocX:Number = 0 ;
		protected var $disLocY:Number = 0 ;
		protected var $disScaleX:Number = 1;
		protected var $disScaleY:Number = 1;
		protected var $id:Number;
		
		public function set Id(value:Number):void{ $id = value;}
		public function get Id():Number{ return $id;}
		public function get Location():Point{return new Point($disLocX,$disLocY);}
		public function get Scale():Point{return new Point($disScaleX,$disScaleY);}
		
		public function setDisplayLoc(posX:Number ,PosY:Number ):void{
			$disLocX = posX ;
			$disLocY = PosY ;
		}
		
		public function setDisplayScale(sclX:Number ,sclY:Number ):void{
			$disScaleX = sclX ;
			$disScaleY = sclY ;
		}
		
		public function initialize(xmlData:XML):void
		{
			// 
		}
		
		public function setState(pState:Boolean):void
		{
			
		}
		 
	}
}