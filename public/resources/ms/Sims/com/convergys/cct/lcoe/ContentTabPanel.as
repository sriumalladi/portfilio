/**
*  VERSION: 1.0
*  AUTHOR : AJO K JOSE <> ajo.jose@gmail.com
*  DATE: 31-07-2013
* <b>Copyright 2013, Ajo K Jose. All rights reserved.</b> 
**/

package com.convergys.cct.lcoe{
	
	import flash.display.MovieClip
	import com.convergys.v3.events.ButtonEvent;
	import com.convergys.v3.controls.As3FButton;
	import com.convergys.v3.controls.ButtonGroup;
	
	import com.convergys.v3.events.As3FActivityEvent
	import com.greensock.TweenLite;
	import com.greensock.easing.*;
	
	
	
	public class ContentTabPanel extends MovieClip
	{
		private var isOpened:Boolean = false;
		private var xposClose:Number;
		
		protected var btnClose:As3FButton;
		protected var btnGroup:ButtonGroup;
		
		
		public function ContentTabPanel() {
			//com.convergys.cct.lcoe.ContentTabPanel
			// constructor code
			initComponents();
		}
		
		public function initialize():void {
			
			this.visible = true;
			var w = stage.stageWidth;
			var h = stage.stageHeight/2
			
			this.y = h - (this.height/2)
			xposClose = w + 100;
			this.x = xposClose;
			btnClose.addEventListener(ButtonEvent.CLICK, btnClickHandler);
			
			btnGroup.addButton(this.btnTab0);
			btnGroup.addButton(this.btnTab1);
			btnGroup.addButton(this.btnTab2);
			btnGroup.addButton(this.btnTab3);
			btnGroup.addEventListener(ButtonEvent.SELECT,tabSelectHandler);
			
			//this.btnTab0.select();
		}
		
		public function setData(xData:XML):void{
			$content.setData(xData);
			this.btnTab0.select();
		}
		
		public function open():void{
			
			if(isOpened ){
				return;
			}
			
			trace("open..");
			isOpened = true;
			btnClose.setState(true);
			TweenLite.to(this, .5, {x:xposClose - this.width });
			dispatchEvent(new ButtonEvent(ButtonEvent.CLICK ,{Type:"Help" ,Status:true}));
		}
		
		public function close():void{
			if(! isOpened ){
				return;
			}
			
			btnClose.setState(false);
			TweenLite.to(this, 0.5, {x: xposClose});
			isOpened = false;
			//msgPanel.close();
		}
		

		protected function initComponents():void
		{
			this.visible = false;
			btnClose = this.$btnClose;
			btnGroup = new ButtonGroup();
		}
		
		private function btnClickHandler(evt:ButtonEvent):void{
			dispatchEvent(new ButtonEvent(ButtonEvent.CLICK ,{Type:"Help" ,Status:false}));
			close();
		}
		
		private function tabSelectHandler(evt:ButtonEvent):void{
			$content.gotoAndStop("p"+ btnGroup.SelectedIndex);
		}
		
	}
	
}