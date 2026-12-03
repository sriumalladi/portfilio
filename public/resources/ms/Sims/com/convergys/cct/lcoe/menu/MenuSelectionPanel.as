/**
*  VERSION: 1.0
*  AUTHOR : AJO K JOSE <> ajo.jose@gmail.com
*  DATE: 25-01-2014
* <b>Copyright 2014, Ajo K Jose. All rights reserved.</b> 
**/
package com.convergys.cct.lcoe.menu
{
	
	import flash.display.MovieClip
	import flash.events.Event;
	//import com.convergys.omd.obportal.menu.MenuItem;
	import com.convergys.cct.lcoe.menu.MenuContainer;
	import com.convergys.v3.events.ButtonEvent;
	import com.convergys.v3.events.As3FActivityEvent
	
	
	import com.greensock.*;
	
	/**
	 * <b>Copyright 2014, Ajo K Jose. All rights reserved.</b> 
	 * 
	 * @author Ajo K Jose, ajo.jose@gmail.com / ajo.jose@convergys.com
	 */
	public class MenuSelectionPanel extends MovieClip
	{
		protected var $ItemElementName:String = "Menu";
		protected var $ItemList:Array = new Array();
		protected var $SelectedIndex:int  = -1;
		protected var $Selected:MenuContainer = null;
		public function get SelectedItem() {return $Selected; }
		public function get SelectedIndex():int {return $SelectedIndex; }
		
		public function MenuSelectionPanel(){
			trace("MenuSelectionPanel Created");
			addEventListener(Event.ADDED_TO_STAGE,onAddedToStage);
			//com.convergys.cct.lcoe.menu.MenuSelectionPanel
		}
		
		protected function onAddedToStage(evt:Event):void
		{
			//trace("RoleSelectionPanel Added To Stage");
			//$shouldRotate = true;
			
			$dummyItem.visible = false;
			//$glowClip.mask = $maskClip;
			$glowClip.scaleX = 0.01 ;
			$glowClip.scaleY = 0.01 ;
			
			removeEventListener( Event.ADDED_TO_STAGE,onAddedToStage );
		}
		
		public function initialize(xmlData:XML):void{
			var xmlMenuList:XMLList = xmlData[$ItemElementName];
			$ItemList = new Array();
			
			for (var i=0; i< xmlMenuList.length(); i++)
			{
				var m:MenuContainer = new MenuItemSymbol();
				m.initialize(new XML(xmlMenuList[i].toXMLString()));
				m.Id = i;
				m.x = m.y = 0;
				m.scaleX = m.scaleY = 0.01;
				this.addChild(m);
				$ItemList.push(m);
				m.addEventListener( ButtonEvent.CLICK , menuClikHandler);
				m.addEventListener( ButtonEvent.SELECT , menuSelectHandler);
			}
			//$glowClip.mask = $maskClip;
			
		}
		
		public function show():void{
			TweenLite.to($glowClip,.5, {scaleX:1, scaleY:1});
			for (var i=0; i< $ItemList.length; i++)
			{
				var m:MenuContainer = $ItemList[i];
				TweenLite.to(m,.5,{x:m.Location.x, y:m.Location.y , scaleX:m.Scale.x, scaleY:m.Scale.y ,delay:.5,overwrite:false, onComplete:animCompleteHandler, onCompleteParams:[i,1]});
			}
		}
		
		public function close():void{
			setState(false);
			
			for (var i=0; i< $ItemList.length; i++)
			{
				var m:MenuContainer = $ItemList[i];
				TweenLite.to(m,.5,{x:0, y:0 , scaleX:0.01, scaleY:0.01} );
			}
			TweenLite.to($glowClip,.5, {scaleX:0.01, scaleY:0.01 , delay:.5,overwrite:false, onComplete:animCompleteHandler, onCompleteParams:[1,2]});
		}
		
		public function setState(pState:Boolean):void
		{
			for (var i=0; i< $ItemList.length; i++)
			{
				var m:MenuContainer = $ItemList[i];
				m.setState(pState);
			}
		}
		
		private function menuClikHandler(evt:ButtonEvent){
			$Selected = evt.target as MenuContainer;

			var al:Number = ($Selected.IsOpen) ? 0.5:1;
			
			for (var i=0; i< $ItemList.length; i++)
			{
				var m:MenuContainer = $ItemList[i];
				if(m != $Selected){
					TweenLite.to(m,.5,{alpha:al} );
					m.close();
				}else{
					TweenLite.to(m,.5,{alpha:1} );
				}
			}
			this.setChildIndex($Selected,this.numChildren-1);
		}
		
		private function menuSelectHandler(evt:ButtonEvent){
			$Selected = evt.target as MenuContainer;
			//trace("selected" + $Selected.Id +"--"+ $Selected.SelectedIndex);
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
					var m:MenuContainer = $ItemList[id];
					m.setState(true);
					if(id == ( $ItemList.length -1)){
						dispatchEvent(new As3FActivityEvent(As3FActivityEvent.TRANSITION_COMPLETE));
					}
					break;
				case 2:
					for (var i=0; i< $ItemList.length; i++)
					{
						var mi:MenuContainer = $ItemList[i];
						this.removeChild(mi);
					}
					dispatchEvent(new As3FActivityEvent(As3FActivityEvent.CLOSE_COMPLETE));
					break;
					
			}
		}
		
		
	}
	
}