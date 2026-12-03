/**
*  VERSION: 1.0
*  AUTHOR : AJO K JOSE <> ajo.jose@gmail.com
*  DATE: 25-01-2014
* <b>Copyright 2014, Ajo K Jose. All rights reserved.</b> 
**/

package com.convergys.omd.obportal.role{
	
	import flash.display.MovieClip
	import flash.display.Sprite;
	import flash.events.Event;
	import flash.events.MouseEvent;
	import com.convergys.v3.events.ButtonEvent;
	
	import com.greensock.TweenLite;
	import flash.geom.Point;
	import com.convergys.omd.obportal.AbsOBIntItem;
	// For 3D
	import com.greensock.loading.LoaderMax;
	import com.flashandmath.bitmaps.BitmapSphereBasic;
	import flash.display.Bitmap;
	import flash.display.BitmapData;
	
	
	public class RoleElement extends AbsOBIntItem
	{
		private var $roleSphere:MovieClip;
		private var $label:MovieClip;
		private var $shouldRotate:Boolean = false;
		private var $3dRoleSphere:BitmapSphereBasic;
		private var $is3d:Boolean;
		
				
		/**
		 * <b>Copyright 2014, Ajo K Jose. All rights reserved.</b> 
		 * 
		 * @author Ajo K Jose, ajo.jose@gmail.com / ajo.jose@convergys.com
		 */
		function RoleElement(){
			$opRoleSymbol.visible = false;
			$tlRoleSymbol.visible = false;
			$slRoleSymbol.visible = false;
			$somRoleSymbol.visible = false;
			
			lbl0.visible = false;
			lbl1.visible = false;
			lbl2.visible = false;
			lbl3.visible = false;
			
			$tlRoleSymbol_over.alpha = 0;
			$opRoleSymbol_over.alpha = 0;
			$slRoleSymbol_over.alpha = 0;
			$somRoleSymbol_over.alpha = 0;
			
			moclip.alpha = 0;
			
			addEventListener(Event.ADDED_TO_STAGE,onAddedToStage);
		}
		
		override public function initialize(xmlData:XML):void{
			
			var tmpSprite:Sprite = LoaderMax.getContent( xmlData.attribute("imgID") );
			var image:Bitmap = tmpSprite.getChildAt(0) as Bitmap;
			var imageData:BitmapData = image.bitmapData;
			
			

			if( xmlData.attribute("x") &&  xmlData.attribute("y")){
				setDisplayLoc(Number(xmlData.attribute("x")) , Number(xmlData.attribute("y")));
			}
			
			if( xmlData.attribute("scaleX") &&  xmlData.attribute("scaleY")){
				setDisplayScale( Number(xmlData.attribute("scaleX")) ,  Number(xmlData.attribute("scaleY")));
			}
			
			$is3d = Boolean(Number(xmlData.attribute("is3D")));
			
			$label = this["lbl"+ $id ];
			$roleSphere = this[xmlData.attribute("symbolID")];
		
			this.scaleX = .01;
			this.scaleY = .01;
			this.x = Location.x - 150;
			this.y = Location.y + 50;
			$roleButton.addEventListener(MouseEvent.MOUSE_OVER, onOverHandler);
			$roleButton.addEventListener(MouseEvent.MOUSE_OUT,onOutHandler);
			$roleButton.addEventListener(MouseEvent.CLICK,onClickHandler);
			
			setState(false);
			$label.visible = true;
			if($is3d){
				$3dRoleSphere = new BitmapSphereBasic(imageData);
				this.addChild( $3dRoleSphere );
				setChildIndex($glClip,this.numChildren-1);
				setChildIndex(moclip,this.numChildren-1);
				//setChildIndex(tf,this.numChildren-1);
				setChildIndex($label,this.numChildren-1);
				setChildIndex($roleButton,this.numChildren-1);
				this.addEventListener(Event.ENTER_FRAME,onEnterFrameHandler);
			}else{
				$roleSphere.visible = true;
				//tf.htmlText = xmlData.Text;
			}
			
		}

		override public function setState(pState:Boolean):void
		{
			$roleButton.buttonMode = pState;
			$roleButton.enabled = pState;
		}
		

		public function show():void{}
		
		public function hide():void{}
		
		protected function onAddedToStage(evt:Event):void
		{
			$shouldRotate = false;
			//this.x = (stage.width / 2) - (this.width/2);
			//this.y = (stage.height / 2) - (this.height/2);
			$glowClip.scaleX = 0.01 ;
			$glowClip.scaleY = 0.01 ;
			removeEventListener( Event.ADDED_TO_STAGE,onAddedToStage );
		}
		
		private function onEnterFrameHandler(evt:Event):void
		{
			if($shouldRotate){
				$3dRoleSphere.goRotate(5,0);
			}
		}

		private function onOverHandler(evt:MouseEvent):void{
			if(! $roleButton.enabled){
				return;
			}
			$shouldRotate = true;
			var overClip:MovieClip = this[$roleSphere.name +"_over"];
			TweenLite.to(this,.5,{scaleX:1, scaleY:1});
			TweenLite.to(overClip,.5,{alpha:1});
			TweenLite.to(moclip,.5,{alpha:1});
			TweenLite.to($glowClip,.5, {scaleX:1, scaleY:1});
			dispatchEvent(new ButtonEvent(ButtonEvent.ROLLOVER));
		}
		
		private function onOutHandler(evt:MouseEvent):void{
			
			if(! $roleButton.enabled){
				return;
			}
			$shouldRotate = false;
			var overClip:MovieClip = this[$roleSphere.name +"_over"];
			TweenLite.to(this,.5,{scaleX:$disScaleX, scaleY:$disScaleY});
			TweenLite.to(overClip,.5,{alpha:0});
			TweenLite.to(moclip,.5,{alpha:0});
			TweenLite.to($glowClip,.5, {scaleX:0.01, scaleY:0.01});
			dispatchEvent(new ButtonEvent(ButtonEvent.ROLLOUT));
		}
		
		private function onClickHandler(evt:MouseEvent):void{
			if(! $roleButton.enabled){
				
			}
			this.scaleX = this.scaleY = 1;
			$shouldRotate = false;
			var overClip:MovieClip = this[$roleSphere.name +"_over"];
			$roleButton.enabled = false;
			TweenLite.to(overClip,.5,{alpha:0});
			TweenLite.to(moclip,.5,{alpha:0});
			TweenLite.to($glowClip,.5, {scaleX:0.01, scaleY:0.01});
			dispatchEvent(new ButtonEvent(ButtonEvent.CLICK));
		}
		
		
		private function animShowComplete():void{
			$roleButton.buttonMode = true;
			$roleButton.enabled = true;
		}
		
	}
}
