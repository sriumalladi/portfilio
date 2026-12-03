/**
*  VERSION: 1.0
*  AUTHOR : AJO K JOSE <> ajo.jose@gmail.com
*  DATE: 25-01-2014
* <b>Copyright 2014, Ajo K Jose. All rights reserved.</b> 
**/
package com.convergys.cct.lcoe.menu
{
	import flash.display.MovieClip
	import flash.geom.Point;
	import flash.events.MouseEvent;
	import com.convergys.v3.events.ButtonEvent;
	import com.convergys.v3.events.As3FActivityEvent
	import com.convergys.omd.obportal.AbsOBIntItem;
	import com.convergys.omd.obportal.menu.MenuItem;
	
	import com.greensock.TweenLite;
	
	public class MenuContainer extends AbsOBIntItem
	{
				
		/**
		 * <b>Copyright 2014, Ajo K Jose. All rights reserved.</b> 
		 * 
		 * @author Ajo K Jose, ajo.jose@gmail.com / ajo.jose@convergys.com
		 */
		public function MenuContainer() {
			// constructor code
			// com.convergys.cct.lcoe.menu.MenuContainer
			$toolTip.alpha = 0;
			$RollOverClip.alpha = 0;
			$dummyItem.visible = false;
		}
		
		private var $hasSubMenu:Boolean = false;
		private var $isOpen:Boolean = false;
		
		protected var $ItemElementName:String = "Menu";
		protected var $ItemList:Array = new Array();
		protected var $SelectedIndex:int  = -1;
		protected var $Selected:MenuItem = null;
		public function get IsOpen():Boolean {return $isOpen; }
		public function get HasSubMenu():Boolean {return $hasSubMenu; }
		public function get SelectedItem() {return $Selected; }
		public function get SelectedIndex():int {return $SelectedIndex; }
		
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
			
			if(xmlData.MenuItem){
				$hasSubMenu = true;
				initializeSubMenu(new XML(xmlData.MenuItem.toXMLString()));
				
			}
		}
		
		private function initializeSubMenu(xmlData:XML):void{
			var xmlMenuList:XMLList = xmlData[$ItemElementName];
			$ItemList = new Array();
			
			for (var i=0; i< xmlMenuList.length(); i++)
			{
				var m:MenuItem = new SubMenuItemSymbol();
				m.initialize(new XML(xmlMenuList[i].toXMLString()));
				m.Id = i;
				m.x = m.y = 0;
				m.scaleX = m.scaleY = 0.01;
				this.addChild(m);
				$ItemList.push(m);
				m.addEventListener( ButtonEvent.CLICK , menuClikHandler);
			}
			//$menuBase.hide();
			this.setChildIndex( $menuItemSymbol ,this.numChildren-1);
			this.setChildIndex( $RollOverClip ,this.numChildren-1);
			this.setChildIndex(tf ,this.numChildren-1);
			this.setChildIndex( $roleButton ,this.numChildren-1);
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
			//TweenLite.to($toolTip,.5,{alpha:1});
			$RollOverClip.gotoAndPlay("on");
			dispatchEvent(new ButtonEvent(ButtonEvent.ROLLOVER));
		}
		
		public function show():void{
			$isOpen = true;
			$menuBase.show();
			for (var i=0; i< $ItemList.length; i++)
			{
				var m:MenuItem = $ItemList[i];
				TweenLite.to(m,.5,{x:m.Location.x, y:m.Location.y , scaleX:m.Scale.x, scaleY:m.Scale.y ,delay:.5,overwrite:false, onComplete:animCompleteHandler, onCompleteParams:[i,1]});
			}
		}
		
		public function close():void{
			$isOpen = false;
			
			//setState(false);
			for (var i=0; i< $ItemList.length; i++)
			{
				var m:MenuItem = $ItemList[i];
				TweenLite.to(m,.5,{x:0, y:0 , scaleX:0.01, scaleY:0.01} );
			}
			$menuBase.hide();
			//TweenLite.to($glowClip,.5, {scaleX:0.01, scaleY:0.01 , delay:.5,overwrite:false, onComplete:animCompleteHandler, onCompleteParams:[1,2]});
		}
		
		private function onOutHandler(evt:MouseEvent):void{
			
			if(! $roleButton.enabled){
				return;
			}
			//var overClip:MovieClip = this[$roleSphere.name +"_over"];
			//TweenLite.to(this,.5,{scaleX:$disScaleX, scaleY:$disScaleY});
			//TweenLite.to(overClip,.5,{alpha:0});
			TweenLite.to($RollOverClip,.5,{alpha:0});
			//TweenLite.to($toolTip,.5,{alpha:0});
			dispatchEvent(new ButtonEvent(ButtonEvent.ROLLOUT));
		}
		
		private function onClickHandler(evt:MouseEvent):void{
			if(! $roleButton.enabled){
				return;
			}
			
			if(! $hasSubMenu){
				//setState(false);
				TweenLite.to($RollOverClip,.5,{alpha:0});
				TweenLite.to($toolTip,.5,{alpha:0});
				
			}else{
				if(! $isOpen){
					show();
				}else{
					close();
				}
			}
			
			dispatchEvent(new ButtonEvent(ButtonEvent.CLICK));
		}
		
		private function menuClikHandler(evt:ButtonEvent){
			$Selected = evt.target as MenuItem;
			$SelectedIndex = $Selected.Id;
			//setState(false);
			dispatchEvent(new ButtonEvent(ButtonEvent.SELECT));
		}
		
		private function animCompleteHandler(id:Number , flag:Number = 0){
			switch(flag){
				case 0:
					break;
				case 1:
					// Completion of First Animation
					var m:MenuItem = $ItemList[id];
					m.setState(true);
					if(id == ( $ItemList.length -1)){
						dispatchEvent(new As3FActivityEvent(As3FActivityEvent.TRANSITION_COMPLETE));
					}
					break;
				case 2:
					for (var i=0; i< $ItemList.length; i++)
					{
						var mi:MenuItem = $ItemList[i];
						this.removeChild(mi);
					}
					dispatchEvent(new As3FActivityEvent(As3FActivityEvent.CLOSE_COMPLETE));
					break;
					
			}
		}

	}
	
}
