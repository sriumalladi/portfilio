/**
*  VERSION: 1.0
*  AUTHOR : AJO K JOSE <> ajo.jose@gmail.com
*  DATE: 25-01-2014
* <b>Copyright 2014, Ajo K Jose. All rights reserved.</b> 
**/

package com.convergys.omd.obportal.role{
	
	import flash.display.MovieClip
	import flash.display.Sprite;
	import com.greensock.loading.LoaderMax;
	import com.flashandmath.bitmaps.BitmapSphereBasic;
	import flash.display.Bitmap;
	import flash.display.BitmapData;
	import flash.events.Event;
	
	import com.greensock.*;
	
	
	public class RoleElement extends MovieClip
	{
		private var $roleSphere:BitmapSphereBasic;
		private var $shouldRotate:Boolean = false;
		
		private var $disLocX:Number = 0 ;
		private var $disLocY:Number = 0 ;
		/**
		 * <b>Copyright 2014, Ajo K Jose. All rights reserved.</b> 
		 * 
		 * @author Ajo K Jose, ajo.jose@gmail.com / ajo.jose@convergys.com
		 */
		function RoleElement(){
			//cofigComponents();
			//com.convergys.omd.obportal.role.RoleElement
			addEventListener(Event.ADDED_TO_STAGE,onAddedToStage);
		}
		
		public function initialize(xmlData:XML):void{
			
			var tmpSprite:Sprite = LoaderMax.getContent( xmlData.attribute("imgID") );
			var image:Bitmap = tmpSprite.getChildAt(0) as Bitmap;
			var imageData:BitmapData = image.bitmapData;
			
			$roleSphere = new BitmapSphereBasic(imageData);
			this.addChild( $roleSphere );
			$roleSphere.scaleX = .1;
			$roleSphere.scaleY = .1;
			
			this.addEventListener(Event.ENTER_FRAME,onEnterFrameHandler);
		}
		
		public function setDisplayLoc(posX:Number ,PosY:Number ):void{
			 $disLocX = posX ;
			 $disLocY = PosY ;
		}
		
		public function show():void{
			$shouldRotate = true;
			TweenLite.to(this,5,{x:$disLocX, y:$disLocY});
			TweenLite.to($roleSphere, 5, { scaleX:1, scaleY:1});
			//,
		}
		
		protected function onAddedToStage(evt:Event):void
		{
			trace("Role Added To Stage");
			$shouldRotate = false;
			this.x = (stage.width / 2) - (this.width/2);
			this.y = (stage.height / 2) - (this.height/2);
			trace(this.x +"--"+ $roleSphere.x )
			removeEventListener( Event.ADDED_TO_STAGE,onAddedToStage );
		}
		
		
		private function onEnterFrameHandler(evt:Event):void
		{
			if($shouldRotate){
				$roleSphere.goRotate(0,-5);
			}
		}
		
		
	}
}
