/**
*  VERSION: 1.0
*  AUTHOR : AJO K JOSE <> ajo.jose@gmail.com
*  DATE: 31-07-2013
* <b>Copyright 2013, Ajo K Jose. All rights reserved.</b> 
**/
package com.convergys.v3.controls.navigation
{
	import flash.utils.getDefinitionByName;
	import flash.display.MovieClip;
	import flash.events.Event;
	import flash.events.MouseEvent;
		
	/**
	 * <b>Copyright 2011, Ajo K Jose. All rights reserved.</b> 
	 * 
	 * @author Ajo K Jose, ajo.jose@gmail.com / ajo.jose@convergys.com
	 */
	public class CarouselMenu extends MovieClip
	{
		protected var $itemList:Array; // i need this
		protected var $selectedItem:MovieClip = null;
		
		private var $radiusX:Number = 250;
		private var $radiusY:Number = 60;
		private var $ratio:Number = 0;
		private var $dynamicSpeed:Number = 0;
		
		public function CarouselMenu(){
			//com.convergys.v3.controls.navigation.CarouselMenu
		}
		
		public function createMenu(pItem:Number):void
		{
			$itemList = new Array();
			var menuItemClass:Class = getDefinitionByName("MenuItemSymbol") as Class;
			for(var i=0;i<pItem;i++){
				var c:MovieClip = new menuItemClass();
				c.name = "$menuItem" + i;
				c.Id = i;
				c.buttonMode = true;
				this.addChild(c);
				$itemList.push(c);
			}
			activateMenu();
		}
		
		public function select(buttonID:Number):void
		{
			if(buttonID >=  $itemList.length){
				return;
			}
			
			$selectedItem = $itemList[buttonID];
			
			if(!isMenuItemActive()){
				activateMenuItem();
				
			};
			
		}
		
		private function activateMenu():void
		{
			for(var i = 0; i < $itemList.length; i++){
				var mItem:MovieClip = $itemList[i];
				mItem.angle = i * ( Math.PI * 2 / $itemList.length );
				mItem.addEventListener(Event.ENTER_FRAME,menuItemEnterFrmHandler);
				mItem.addEventListener(MouseEvent.CLICK,menuItemClickHandler);
			}
			
			this.addEventListener(Event.ENTER_FRAME,menuEnterFrmHandler);
		}
		
		private function menuItemClickHandler(evt:MouseEvent):void
		{
			var mItem:MovieClip = evt.target as MovieClip;
			$selectedItem = mItem;
			
			if(!isMenuItemActive()){
				activateMenuItem();
			};
		}
		
		private function isMenuItemActive():Boolean{
			var flag:Boolean = false;
			if($selectedItem == null){
				return flag;
			}
			
			if($selectedItem.scaleX > .98 && $selectedItem.scaleY >.98 ){
				flag = true;
			}
			
			return flag;
		}
		
		private function activateMenuItem():void
		{
			if($selectedItem.x > 0){
				$dynamicSpeed = 0.035;
			}else{
				$dynamicSpeed = -0.035;
			}
		}
		
		private function menuItemEnterFrmHandler(evt:Event):void
		{
			var mItem:MovieClip = evt.target as MovieClip;
			
			mItem.x = Math.cos(mItem.angle) * $radiusX;
			mItem.y = Math.sin(mItem.angle) * $radiusY;
			
			$ratio = ( mItem.y + $radiusY ) / ( $radiusY * 2 );
			if( $ratio < 0.3 ) $ratio = 0.3;
			
			mItem.scaleX = mItem.scaleY = $ratio;
			mItem.angle += $dynamicSpeed;
			
			
			if(isMenuItemActive()){
				$dynamicSpeed = 0;
			}
			
		}
		
		private function menuEnterFrmHandler(evt:Event):void
		{
			sortMenuItems();
		}
		
		private function sortMenuItems():void
		{
			var i:int;
			var child_list:Array = new Array();
			
			i = this.numChildren;
			
			while(i--)
			{
				child_list[i] = this.getChildAt(i);
				
			}

			
			child_list.sortOn("y", Array.NUMERIC);
			i = this.numChildren;
			
			while(i--)
			{
				if( child_list[i] != this.getChildAt(i) )
				{
					this.setChildIndex(child_list[i], i);
					
				}
					//trace(child_list[i].name +" - "  + i);
				
			}
		}
		
	}
}