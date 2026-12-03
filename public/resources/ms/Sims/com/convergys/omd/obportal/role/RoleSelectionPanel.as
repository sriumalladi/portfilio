/**
*  VERSION: 1.0
*  AUTHOR : AJO K JOSE <> ajo.jose@gmail.com
*  DATE: 25-01-2014
* <b>Copyright 2014, Ajo K Jose. All rights reserved.</b> 
**/
package com.convergys.omd.obportal.role{
	
	import flash.display.MovieClip
	import flash.events.Event;
	import com.convergys.omd.obportal.role.RoleElement;
	import com.convergys.v3.events.ButtonEvent;
	import com.convergys.v3.events.As3FActivityEvent;
	import flash.filters.BlurFilter;
	
	import com.greensock.*;
	import flash.geom.Point;
	import flash.utils.getDefinitionByName;

	
	public class RoleSelectionPanel extends MovieClip
	{
		protected var $ItemElementName:String = "Role";
		protected var $ItemList:Array = new Array();
		protected var $SelectedIndex:int  = -1;
		protected var $Selected:RoleElement = null;
		public function get SelectedItem():RoleElement {return $Selected; }
		public function get SelectedIndex():int {return $SelectedIndex; }
		private var isReady:Boolean = false;
		
		private var $introClip:MovieClip = null;
		
		public function RoleSelectionPanel(){
			trace("RoleSelectionPanel Created");
			addEventListener(Event.ADDED_TO_STAGE,onAddedToStage);
			//com.convergys.omd.obportal.role.RoleSelectionPanel
		}
		
		protected function onAddedToStage(evt:Event):void
		{
			trace("RoleSelectionPanel Added To Stage");
			//$shouldRotate = true;
			stage.addEventListener(Event.RESIZE ,onStageResize);
			removeEventListener( Event.ADDED_TO_STAGE,onAddedToStage );
		}
		
		protected function onStageResize(evt:Event):void
		{
			if($Selected != null && isReady ){
				$Selected.x = (stage.stageWidth / 2 ) ;
			}
		}
		
		public function initialize(xmlData:XML):void{
			var xmlRoleList:XMLList = xmlData[$ItemElementName];
			for (var i=0; i< xmlRoleList.length(); i++)
			{
				var r:RoleElement = new RoleSymbol();
				r.Id = i;
				r.initialize(new XML(xmlRoleList[i].toXMLString()));
				this.addChild(r);
				$ItemList.push(r);
				r.addEventListener(ButtonEvent.ROLLOVER, onOverHandler);
				r.addEventListener(ButtonEvent.ROLLOUT, onOutHandler);
				r.addEventListener(ButtonEvent.CLICK, onClickHandler);
				TweenLite.to(r,.5,{x:r.Location.x - 30, y:r.Location.y + 30 , scaleX:r.Scale.x/2, scaleY:r.Scale.y/2 ,delay:i*.5,overwrite:false});
				TweenLite.to(r,.5,{x:r.Location.x, y:r.Location.y  , scaleX:r.Scale.x, scaleY:r.Scale.y ,delay:(i+1)*.5,overwrite:false, onComplete:animCompleteHandler, onCompleteParams:[i,1]});
			}
		}
		
		public function close():void{
			for(var i=0; i < $ItemList.length ; i++){
				var r:RoleElement = $ItemList[i];
				if( r != $Selected){
					r.visible = true;
					TweenLite.to(r,.5,{x:r.Location.x - 30, y:r.Location.y + 30 , scaleX:r.Scale.x/2, scaleY:r.Scale.y/2 ,delay:i*.5,overwrite:false});
					TweenLite.to(r,.5,{x:r.Location.x, y:r.Location.y  , scaleX:r.Scale.x, scaleY:r.Scale.y ,delay:(i+1)*.5,overwrite:false, onComplete:animCompleteHandler, onCompleteParams:[i,1]});
				}else{
					TweenLite.to(r,.5,{x:r.Location.x, y:r.Location.y  , scaleX:r.Scale.x, scaleY:r.Scale.y ,delay:0,overwrite:false, onComplete:animCompleteHandler, onCompleteParams:[i,1]});
				}
			}
		}
		
		private function onClickHandler(evt:ButtonEvent):void{
			var xpos = stage.stageWidth / 2;
			var ypos = stage.stageHeight / 2;
			var id = 1;
			$Selected = evt.target as RoleElement;
			$SelectedIndex = $Selected.Id;
			for(var i=0; i < $ItemList.length ; i++){
				if( $ItemList[i] != evt.target){
					var r:RoleElement = $ItemList[i];
					r.setState(false);
					TweenLite.to(r,1,{x:xpos, y:ypos , scaleX:0.01, scaleY:0.01 , onComplete:animCompleteHandler, onCompleteParams:[id,2] });
					id +=1;
				}
			}
			dispatchEvent(new ButtonEvent(ButtonEvent.SELECT));
		}
		
		// Mouse over effect Roll button
		private function onOverHandler(evt:ButtonEvent):void{
			/*var blrFilter:BlurFilter = new BlurFilter(5,5,3);
			for(var i=0; i < $ItemList.length ; i++){
				if( $ItemList[i] != evt.target){
					var r:RoleElement = $ItemList[i];
					r.filters = [blrFilter];
				}
			}*/
		}
		// Mouse leave effect Roll button
		private function onOutHandler(evt:ButtonEvent):void{
			/*for(var i=0; i < $ItemList.length ; i++){
				if( $ItemList[i] != evt.target){
					var r:RoleElement = $ItemList[i];
					//r.filters = new Array();
				}
			}*/
		}
		
		private function showRoleIntro():void{
			trace("showRoleIntro"); 
			for(var i=0; i < $ItemList.length ; i++){
				var r:RoleElement = $ItemList[i];
				if( r != $Selected){
					r.visible = false;
				}
			}
			var xPos:Number = stage.stageWidth -  160 ;
			TweenLite.to( $Selected ,.5,{x:xPos, onComplete:animCompleteHandler, onCompleteParams:[$SelectedIndex,3] });
			var introClass:Class = getDefinitionByName("RoleIntro" + $SelectedIndex +"Symbol") as Class;
			$introClip = new introClass();
			addChild($introClip);
			
			$introClip.y = $Selected.y;
			$introClip.x = xPos - 720; //stage.stageWidth - 980;
			$introClip.addEventListener(As3FActivityEvent.PAGE_COMPLETE,introCompleteHandler);
			
			setChildIndex($Selected,this.numChildren-1);
		}
		
		private function introCompleteHandler(evt:As3FActivityEvent){
			trace("introCompleteHandler"); 
			removeChild( $introClip );
			$introClip = null;
			var xPos:Number = (stage.stageWidth / 2 ) ;
			//trace(stage.width +"--"+ stage.stageWidth);
			
			TweenLite.to( $Selected ,.5,{x:xPos, onComplete:animCompleteHandler, onCompleteParams:[$SelectedIndex,4] });
		}
		
		protected function animCompleteHandler(id:Number , flag:Number = 0){
			switch(flag){
				case 0:
					break;
				case 1:
					$SelectedIndex = -1;
					$Selected = null;
					// Completion of First Animation
					var r:RoleElement = $ItemList[id];
					//if(id==1 || id==0){
					r.setState(true);
					//}
					break;
				case 2:
					// Completion of role Selection .. need to show role intro
					if(id == ($ItemList.length -1)){
						
						showRoleIntro();
					}
					break;
				case 3:
					// Ready for Intro Animation
					$introClip.gotoAndPlay(2);
					break;
				case 4:
					// Ready for menu
					isReady = true;
					dispatchEvent(new As3FActivityEvent(As3FActivityEvent.COMPLETE));
					break;
			}
		
		}
	}
}