
/**
*  VERSION: 1.0
*  AUTHOR : AJO K JOSE <> ajo.jose@gmail.com
*  DATE: 31-07-2013
* <b>Copyright 2013, Ajo K Jose. All rights reserved.</b> 
**/
package com.convergys.v3.controls {
	
	import flash.events.Event;
	import flash.events.MouseEvent;
	import flash.display.MovieClip;

	import com.greensock.*;
	
	import com.convergys.v3.controls.SelectableButton;
	import com.convergys.v3.controls.ButtonGroup;
	import com.convergys.v3.events.ButtonEvent;
	
	public class MacDockButtonControl extends MovieClip {
		
		private var totalButton:Number = 10;
		private var maxYDistance = 40;
		private var maxXDistance = 75;
		private var maxScale = 1.5;
		private var initPosX:Array;
		
		private var $buttonGroup:com.convergys.v3.controls.ButtonGroup;
		
		public function get SelectedIndex():int {return $buttonGroup.SelectedIndex; }
		public function set TotalNavCtrl(value:Number):void{totalButton = value; trace("total btn" + value); }

		function MacDockButtonControl(){
			//com.convergys.v3.controls.MacDockButtonControl
			addEventListener(Event.ADDED_TO_STAGE,onAddedToStage);
			this.stop();
		}
		
		public function select(buttonID:Number):void
		{
			if(buttonID >= totalButton ){
				trace("MacDockButtonControl - Out of range");
				return;
			}
			
			var btn:SelectableButton = $buttonGroup.ButtonList[buttonID];
			if(! btn.Checked ){
				btn.select();
			}
		}
		
		private function onAddedToStage(evt:Event):void{
			initPosX = new Array();
			$buttonGroup = new ButtonGroup();
			
			for (var i=1; i<= totalButton; i++)
			{
				var btn:SelectableButton = this["btn" + i];
				$buttonGroup.addButton(btn);
				initPosX.push(btn.x);
			}
			
			stage.addEventListener(MouseEvent.MOUSE_MOVE,mouseMove);
			stage.addEventListener(Event.MOUSE_LEAVE,mouseLeave);
			
			this.x = (stage.stageWidth/2)-(this.width/2);
			$buttonGroup.addEventListener(ButtonEvent.SELECT , onSelecthandler);
		}
		
		private function onSelecthandler(evt:ButtonEvent):void{
			dispatchEvent(new ButtonEvent(ButtonEvent.SELECT));
		}
		
		private function mouseLeave(e:Event):void {
			for (var i=1; i<= totalButton; i++)
			{
				var btn:SelectableButton = this["btn" + i];
				TweenLite.to(btn,.3,{x:initPosX[i-1],scaleX:1,scaleY:1});
			}
		}
		
		private function mouseMove(e:MouseEvent):void
		{
			for (var i=1; i<= totalButton; i++)
			{
				moveButtons(i);
			}
		}
		
		private function moveButtons(id:Number)
		{
			var btn:SelectableButton = this["btn" + id];
			var yDistance:Number = Math.abs(this.mouseY - btn.y);
			if (yDistance > maxYDistance)
			{
				if (initPosX[id - 1] == btn.x)
				{
					return;
				}
				else
				{
					TweenLite.to(btn,.3,{x:initPosX[id-1],scaleX:1,scaleY:1});
					return;
				}
			}
			var xDistance:Number = this.mouseX - initPosX[id - 1];
			xDistance = xDistance > maxXDistance ? maxXDistance:xDistance;
			xDistance = xDistance <  -  maxXDistance ?  -  maxXDistance:xDistance;
			var posX = initPosX[id - 1] - xDistance;
			var scale:Number = (maxXDistance - Math.abs(xDistance)) / maxXDistance;
			scale = 1 + (maxScale * scale);
			TweenLite.to(btn,.3,{x:posX,scaleX:scale,scaleY:scale});
		}
		
	}
	
}



/*
var sbg:ButtonGroup = new ButtonGroup();
sbg.addButton(btn1);
//trace("btn1" + btn1.type());
//sbg.addButton(btn1);
//sbg.addButton(btn2);
//sbg.addButton(btn3);
//sbg.addButton(btn4);
//sbg.addButton(btn5);
//sbg.addButton(btn6);
//sbg.addButton(btn7);
//sbg.addButton(btn8);
//sbg.addButton(btn9);
var navPos:Array = new Array(1,2,3,4,6,17,18,23)
var clip:MovieClip = this.parent as MovieClip;

var navFlag:Boolean = false;


//sbg.ButtonList[0].setState(false);


function onSelectHandler(evt:Event):void
{
var tbg:ButtonGroup = evt.target as ButtonGroup;

if(! navFlag){
clip.changePage(navPos[tbg.SelectedIndex]);
}

sbg.ButtonList[tbg.SelectedIndex].setState(false);
for(var i=0; i<=7; i++){
if(i != tbg.SelectedIndex){
sbg.ButtonList[i].setState(true);
}
}


//if(tbg.SelectedIndex == 7){
//sbg.setState(false);
//}
navFlag = false;
}

function select(btnID:int):void
{
navFlag = true;

var sb:SelectableButton = sbg.ButtonList[btnID] as SelectableButton;
trace("SelectableButton - "+ btnID +"- "+ sb);
sb.select();
}

sbg.addEventListener(ButtonGroup.SELECT,onSelectHandler);
*/