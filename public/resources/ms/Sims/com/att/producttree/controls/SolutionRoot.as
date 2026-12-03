/**
*  VERSION: 1.0
*  AUTHOR : AJO K JOSE <> ajo.jose@gmail.com
*  DATE: 31-07-2013
* <b>Copyright 2013, Ajo K Jose. All rights reserved.</b> 
**/

package com.att.producttree.controls  {
	import flash.display.MovieClip
	import com.convergys.v3.events.ButtonEvent;
	import com.convergys.v3.controls.SelectableButton;
	import com.convergys.v3.controls.ButtonGroup
	
	import com.greensock.TweenLite;
	import com.greensock.easing.*;
	
	public class SolutionRoot extends MovieClip {
		
		private var $isSlMainOpen:Boolean;
		public function get isOpen():Boolean{return $isSlMainOpen;}
		
		function SolutionRoot(){
			//com.att.producttree.controls.SolutionRoot
			$isSlMainOpen = false;
			$btnSolutionUp.x = $btnSolutionUp.y = 0;
			$btnSolutionDown.x = $btnSolutionDown.y = 0;
			$btnSolutionUp.scaleX = $btnSolutionUp.scaleY = 0.1;
			$btnSolutionDown.scaleX = $btnSolutionDown.scaleY = 0.1
			$btnSolutionMain.addEventListener(ButtonEvent.SELECT , onBtnSelectHandler);
			
			$btnSolutionUp.addEventListener(ButtonEvent.SELECT , onBtnSelectHandler);
			$btnSolutionDown.addEventListener(ButtonEvent.SELECT , onBtnSelectHandler);
			
			var btnGroup:ButtonGroup = new ButtonGroup();
			btnGroup.addButton( $btnSolutionUp );
			btnGroup.addButton( $btnSolutionDown );
		}
		
		public function setState(blnState:Boolean):void
		{
			$btnSolutionMain.setState(blnState);
		}
		
		public function show():void
		{
			$isSlMainOpen = true;
			TweenLite.to($btnSolutionUp, .4, {x:-62,y:4,scaleX:1.1, scaleY:1.1});
			TweenLite.to($btnSolutionDown, .4, {x:56,y:4,scaleX:1.1, scaleY:1.1});
		}
		
		public function close():void
		{

			TweenLite.to($btnSolutionUp, .5, {x:0, y:4, scaleX:.01, scaleY:.01});
			TweenLite.to($btnSolutionDown, .5, {x:0,y:4, scaleX:.01, scaleY:.01});
			$isSlMainOpen = false;
			$btnSolutionMain.Checked = false;
		}
		
		private function onBtnSelectHandler(evt:ButtonEvent){
			//
			var btn:SelectableButton = evt.target as SelectableButton
			var id:Number = 0;
			switch(btn){
				case $btnSolutionMain:
					//if(!$isSlMainOpen){
					//	show();
					//}else{
					//	close();
					//}
					id=0;
					break;
				case $btnSolutionUp:
					id=1;
					break;
				case $btnSolutionDown:
					id=2;
					break;
			}
			dispatchEvent(new ButtonEvent(ButtonEvent.SELECT,{ID:id}));
		}
	}
	
}