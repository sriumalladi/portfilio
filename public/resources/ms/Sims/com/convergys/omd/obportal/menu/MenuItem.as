/**
*  VERSION: 1.0
*  AUTHOR : AJO K JOSE <> ajo.jose@gmail.com
*  DATE: 25-01-2014
* <b>Copyright 2014, Ajo K Jose. All rights reserved.</b> 
**/
package com.convergys.omd.obportal.menu
{
	import flash.display.MovieClip
	import flash.geom.Point;
	import flash.events.MouseEvent;
	import com.convergys.v3.events.ButtonEvent;
	
	import com.convergys.omd.obportal.AbsOBIntItem;
	import com.greensock.TweenLite;
	
	public class MenuItem extends AbsOBIntItem
	{
				
		/**
		 * <b>Copyright 2014, Ajo K Jose. All rights reserved.</b> 
		 * 
		 * @author Ajo K Jose, ajo.jose@gmail.com / ajo.jose@convergys.com
		 */
		public function MenuItem() {
			// constructor code
			// com.convergys.omd.obportal.menu.MenuItem
			$toolTip.alpha = 0;
			$RollOverClip.alpha = 0;
		}
		
		
		override public function initialize(xmlData:XML):void{
			if( xmlData.attribute("x") &&  xmlData.attribute("y")){
				setDisplayLoc(Number(xmlData.attribute("x")) , Number(xmlData.attribute("y")));
			}
			
			if( xmlData.attribute("scaleX") &&  xmlData.attribute("scaleY")){
				setDisplayScale( Number(xmlData.attribute("scaleX")) ,  Number(xmlData.attribute("scaleY")));
			}
			
			if( xmlData.attribute("tooltipAlign") ){
				 if(xmlData.attribute("tooltipAlign") == "left"){
					 $toolTip.x = (-48 - $toolTip.width);
				 }
			}

			tf.htmlText = xmlData.Text;
			$toolTip.setText( xmlData.ToolTip);
			
			$roleButton.addEventListener(MouseEvent.MOUSE_OVER, onOverHandler);
			$roleButton.addEventListener(MouseEvent.MOUSE_OUT,onOutHandler);
			$roleButton.addEventListener(MouseEvent.CLICK,onClickHandler);
			setState(false);
			
		}
		
		
		override public function setState(pState:Boolean):void
		{
			$roleButton.buttonMode = pState;
			$roleButton.enabled = pState;
		}
		
		private function onOverHandler(evt:MouseEvent):void{
			if(! $roleButton.enabled){
				return;
			}
			//var overClip:MovieClip = this[$roleSphere.name +"_over"];
			//TweenLite.to(this,.5,{scaleX:1, scaleY:1});
			//TweenLite.to(overClip,.5,{alpha:1});
			TweenLite.to($RollOverClip,.5,{alpha:1});
			TweenLite.to($toolTip,.5,{alpha:1});
			$RollOverClip.gotoAndPlay("on");
			dispatchEvent(new ButtonEvent(ButtonEvent.ROLLOVER));
		}
		
		private function onOutHandler(evt:MouseEvent):void{
			
			if(! $roleButton.enabled){
				return;
			}
			//var overClip:MovieClip = this[$roleSphere.name +"_over"];
			//TweenLite.to(this,.5,{scaleX:$disScaleX, scaleY:$disScaleY});
			//TweenLite.to(overClip,.5,{alpha:0});
			TweenLite.to($RollOverClip,.5,{alpha:0});
			TweenLite.to($toolTip,.5,{alpha:0});
			dispatchEvent(new ButtonEvent(ButtonEvent.ROLLOUT));
		}
		
		private function onClickHandler(evt:MouseEvent):void{
			if(! $roleButton.enabled){
				return;
			}
			setState(false);
			//var overClip:MovieClip = this[$roleSphere.name +"_over"];
			//$roleButton.enabled = false;
			//TweenLite.to(overClip,.5,{alpha:0});
			TweenLite.to($RollOverClip,.5,{alpha:0});
			TweenLite.to($toolTip,.5,{alpha:0});
			dispatchEvent(new ButtonEvent(ButtonEvent.CLICK));
		}

	}
	
}
