/**
*  VERSION: 1.0
*  AUTHOR : AJO K JOSE <> ajo.jose@gmail.com
*  DATE: 28-06-2016
* <b>Copyright 6, Ajo K Jose. All rights reserved.</b> 
**/

package com.convergys.v3.activity{
	
	import flash.display.MovieClip
	import com.convergys.v3.controls.As3FButton;
	import com.convergys.v3.controls.AS3FDragButton;
	import com.convergys.v3.controls.ButtonIcon;
	import com.convergys.v3.events.ButtonEvent;
	import com.convergys.v3.events.As3FActivityEvent;
	
	import flash.events.Event;
	import flash.events.EventDispatcher;
	import flash.geom.Rectangle;
	
	
	import com.greensock.*;
	
	/**
	 * <b>Copyright 2016, Ajo K Jose. All rights reserved.</b> 
	 * 
	 * @author Ajo K Jose, ajo.jose@gmail.com 
	 */
	public class DragNDrop extends EventDispatcher
	{
		
		public static const ONE2ONE:String = "one2one";
		public static const ONE2MANY:String = "one2many";
		public static const MANY2ONE:String = "many2one";
		
		protected var $Shell:MovieClip;
		protected var $DragType:String;
		protected var $DropList:Array = new Array();
		protected var $TargetList:Array = new Array();
		protected var $DragDataProvider:Array = new Array();
		protected var $Selected:AS3FDragButton = null;
		protected var $SelectedIndex:int  = -1;
		
		
		protected var $SubmitBtn:As3FButton = null;
		protected var $ResetBtn:As3FButton = null;
		
		protected var $bounds:Rectangle = null;
		protected var $lockCenter:Boolean = false;
		protected var $autoValidate:Boolean = false;
		
		public function set AutoValidate(value:Boolean):void{ $autoValidate = value; }
		public function set DragArea(value:Rectangle):void{ $bounds = value; }
		public function set LockCenter(value:Boolean):void{ $lockCenter = value; }
		public function set SubmitButton(value:As3FButton){ $SubmitBtn = value; $SubmitBtn.setState(false); $SubmitBtn.addEventListener(ButtonEvent.CLICK , onAs3FClickHandler);}
		public function set ResetButton(value:As3FButton){ $ResetBtn = value; $ResetBtn.setState(false); $ResetBtn.addEventListener(ButtonEvent.CLICK , onAs3FClickHandler);}
		
		
		public function get DragItemData():Array{return $DragDataProvider; }
		
		// com.convergys.v3.activity.DragNDrop;
		function DragNDrop(shell:MovieClip , dragType:String = DragNDrop.ONE2ONE){
			$Shell = shell;
			$DragType = dragType;
		}
		
		// Add Dragable Item with drop traget for one to one drag and drop
		// Don't provide drop traget if need one to many drag and drop with no validation
		public function addDragItem(btn:AS3FDragButton , droptarget:MovieClip = null){

			var obj = new Object();
			obj.x = btn.x;
			obj.y = btn.y;
			obj.dragButton = btn;
			obj.currentTargetID = null;
			obj.target = droptarget;
			obj.isCorrect = false;
			$DragDataProvider.push(obj);
			
			if(droptarget != null && $DragType != DragNDrop.MANY2ONE){
				var tObj = new Object();
				tObj.dropTarget = droptarget;
				tObj.maxDrop = 1;
				tObj.maxRow = 1;
				tObj.maxColumn = 1;
				tObj.space = 1;
				tObj.dropItem = new Array();
				$TargetList.push(tObj);
			}
			
			$DropList.push(false);
			btn.ID = $DragDataProvider.length - 1;
			btn.Bounds = $bounds;
			btn.addEventListener(ButtonEvent.DRAG_STRAT , onStartDrag);
			btn.addEventListener(ButtonEvent.DRAG_STOP , onStopDrag);
		}
		
		public function addDropTraget(droptarget:MovieClip , maxDrop:int = 1, maxRow:int = 1 , maxColumn:int = 1, space:int = 2 ):void{
			var tObj = new Object();
			tObj.dropTarget = droptarget;
			tObj.maxDrop = maxDrop;
			tObj.maxRow = maxRow;
			tObj.maxColumn = maxColumn;
			tObj.space = space;
			tObj.dropItem = new Array();
			$TargetList.push(tObj);
		}
		
		public function setState(state:Boolean):void{
			for(var i=0; i<$DragDataProvider.length; i++){
				var btn:AS3FDragButton = $DragDataProvider[i].dragButton;
				btn.setState(state);
			}
		}
		
		public function submit():void {
			
			$SubmitBtn.setState(false);
			
			if(isAllCorrect()){
				dispatchEvent(new As3FActivityEvent(As3FActivityEvent.COMPLETE));
			}
		}
		
		// Reset all Drag Items
		public function reset():void{
			if($ResetBtn){$ResetBtn.setState(false);}
			if($SubmitBtn){$SubmitBtn.setState(false);}
			
			for(var i=0; i<$DragDataProvider.length; i++){
				$DragDataProvider[i].currentTargetID = null;
				$DragDataProvider[i].isCorrect = false;
				$DropList[i] = false;
				
				var btn:AS3FDragButton = $DragDataProvider[i].dragButton;
				if(btn.Icon != null){ btn.Icon.showState(ButtonIcon.NORMAL); }
				TweenLite.to( btn , .5, {x:$DragDataProvider[i].x, y:$DragDataProvider[i].y});
				btn.setState(true);
			}
			// One to many
			for(i=0; i < $TargetList.length; i++){
				$TargetList[i].dropItem = new Array(); 
			}
			dispatchEvent(new As3FActivityEvent(As3FActivityEvent.RESET));
		}
		
		protected function onStartDrag(evt:ButtonEvent){
			$Selected = evt.target as AS3FDragButton;
			$SelectedIndex = $Selected.ID;
			$Shell.setChildIndex($Selected,$Shell.numChildren-1);
			
			// Reset- If picking the drag from a droped traget
			if($DragDataProvider[$SelectedIndex].currentTargetID != null){
				
				var tgt = $TargetList[$DragDataProvider[$SelectedIndex].currentTargetID].dropTarget;
				var pos = $TargetList[ $DragDataProvider[$SelectedIndex].currentTargetID ].dropItem.indexOf($Selected);
				$TargetList[ $DragDataProvider[$SelectedIndex].currentTargetID ].dropItem.splice(pos,1);
				var tgtObj = $TargetList[ $DragDataProvider[$SelectedIndex].currentTargetID ];
				
				var xpos:Number, ypos:Number;
				
				for(var i=0; i < tgtObj.dropItem.length; i++){
					var btn:AS3FDragButton = tgtObj.dropItem[i];
					ypos = tgt.y + (( i % tgtObj.maxRow)) * (btn.height + tgtObj.space);
					xpos = tgt.x + Math.floor(i / tgtObj.maxRow) * (btn.width + tgtObj.space );
					TweenLite.to( btn , .5, {x:xpos, y:ypos});
				}
				
				$DragDataProvider[$SelectedIndex].currentTargetID = null;
				$DragDataProvider[$SelectedIndex].isCorrect = false;
				$DropList[$SelectedIndex] = false;
				
				if($Selected.Icon != null){ $Selected.Icon.showState(ButtonIcon.NORMAL); }
				
				//Fire event
				dispatchEvent(new As3FActivityEvent(As3FActivityEvent.DRAG_ITEM));
			}
		}
		
		protected function onStopDrag(evt:ButtonEvent){
			$Selected = evt.target as AS3FDragButton;
			$SelectedIndex = $Selected.ID;
			
			var tgt:MovieClip = null;
			var xpos:Number;
			var ypos:Number;
			
			for(var i=0; i<$TargetList.length; i++){
				if($Selected.hitTestObject($TargetList[i].dropTarget) && $TargetList[i].dropItem.length < $TargetList[i].maxDrop )
				{
					tgt = $TargetList[i].dropTarget;

					//positionaing code
					ypos = tgt.y + (( $TargetList[i].dropItem.length % $TargetList[i].maxRow)) * ($Selected.height + $TargetList[i].space);
					xpos = tgt.x + Math.floor($TargetList[i].dropItem.length / $TargetList[i].maxRow) * ($Selected.width + $TargetList[i].space );
					
					$TargetList[i].dropItem.push($Selected);
					$DragDataProvider[$SelectedIndex].currentTargetID = i;
					$DropList[$SelectedIndex] = true;
					$DragDataProvider[$SelectedIndex].isCorrect = ( tgt == $DragDataProvider[$SelectedIndex].target ) ? true : false;
					//Fire Drop Event
					dispatchEvent(new As3FActivityEvent(As3FActivityEvent.DROP_ITEM ,{DragItem:$Selected , DropTraget:tgt, DropTargetID:i , DragItemID:$SelectedIndex }));
						
					// Validate the drop Item if required
					validateDrop();
					break;
				}
			}
			
			dispatchEvent(new As3FActivityEvent(As3FActivityEvent.TRANSITION_START));

			if(tgt != null){
				TweenLite.to( $Selected , .5, {x:xpos, y:ypos , onComplete:tweenCompleteHandler});
			}else{
				TweenLite.to( $Selected , .5, {x:$DragDataProvider[$SelectedIndex].x, y:$DragDataProvider[$SelectedIndex].y , onComplete:tweenCompleteHandler });
			}

		}
		
		// Validate each drop
		protected function validateDrop():void{
			trace("validate..");
			if($autoValidate)
			{
				if( ! $DragDataProvider[$SelectedIndex].isCorrect){
					$DragDataProvider[$SelectedIndex].dragButton.Icon.showState( ButtonIcon.INCORRECT);
				}else{
					$Selected.setState(false);
					$DragDataProvider[$SelectedIndex].dragButton.Icon.showState( ButtonIcon.CORRECT);
				}
						
			}
			//Update if there is a reset button
			if($ResetBtn){ $ResetBtn.setState(true); }
		}
		
		protected function tweenCompleteHandler():void{
			dispatchEvent(new As3FActivityEvent(As3FActivityEvent.TRANSITION_COMPLETE));
			// Check completion
			checkDropCompletion();
		}
		
		protected function checkDropCompletion():void{
			trace("checkDropCompletion" + $DropList);
			if($DropList.indexOf(false) < 0){
				if($autoValidate)
				{
					if(isAllCorrect()){ dispatchEvent(new As3FActivityEvent(As3FActivityEvent.COMPLETE)); }
				}else{
					
					if($SubmitBtn){ 
					 $SubmitBtn.setState(true); 
					}else{
						// If no auto validation and no submit button, activity need to complete
						// when all Items are droped.
						dispatchEvent(new As3FActivityEvent(As3FActivityEvent.COMPLETE));
					}
				}
			}
		}
		
		
		
		protected function isAllCorrect():Boolean{
			var allCorrect:Boolean = true;
			for(var i=0; i<$DragDataProvider.length; i++){
				if( ! $DragDataProvider[i].isCorrect){
					allCorrect = false;
					$DragDataProvider[i].dragButton.Icon.showState( ButtonIcon.INCORRECT);
				}else{
					$DragDataProvider[i].dragButton.Icon.showState( ButtonIcon.CORRECT);
				}
			}
			return allCorrect;
		}
		
		protected function onAs3FClickHandler(evt:ButtonEvent):void{
			var btn:As3FButton = evt.target as As3FButton;
			
			if(btn == $SubmitBtn){
				submit();
			}
			
			if(btn == $ResetBtn){
				reset();
			}
		}
	}
	
}