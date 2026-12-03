/**
*  VERSION: 1.0
*  AUTHOR : AJO K JOSE <> ajo.jose@gmail.com
*  DATE: 31-07-2013
* <b>Copyright 2013, Ajo K Jose. All rights reserved.</b> 
**/

package com.att.producttree.controls  {
	import flash.display.MovieClip
	import com.convergys.v3.events.ButtonEvent;
	import com.convergys.v3.events.As3FActivityEvent;
	import com.convergys.v3.controls.SelectableButton;
	
	import com.att.producttree.controls.SolutionButtonGroup;
	
	import com.greensock.TweenLite;
	import com.greensock.easing.*;
	
	public class SolutionElement extends MovieClip {
		
		private var id:int;
		private var $isSlMainOpen:Boolean;
		private var $isSlUpOpen:Boolean;
		private var $isSlDownOpen:Boolean;
		private var $isForceClose:Boolean;
		private var $isShowAll:Boolean;
		
		private var $totalBtn:Number  = 10;
		private var $midPoint:Number = 5;
		
		private var $SolutionButtonGroup:SolutionButtonGroup;
		
		public function set ID(value:int){id=value;hardCodedFn();}
		public function get ID():int{return id;}
		public function get SelectedIndex():int {return $SolutionButtonGroup.SelectedIndex; }
		
		private function hardCodedFn():void{
			if(id==0){
				$totalBtn = 10;
				$midPoint = 5;
			}
			
			if(id==1){
				$totalBtn = 11;
				$midPoint = 8;
			}
			
			if(id==2){
				$totalBtn = 8;
				$midPoint = 3;
			}
			
			if(id==3){
				$totalBtn = 14;
				$midPoint = 7;
			}
		}
		
		protected function getbtnSolutionUp():MovieClip{
			var mc:MovieClip;
			mc = this.getChildByName("$btnSolutionUp" + id) as MovieClip;
			return mc;
		}
		
		protected function getbtnSolutionDown():MovieClip{
			var mc:MovieClip;
			mc = this.getChildByName("$btnSolutionDown" + id) as MovieClip;
			return mc;
		}
		
		protected function getbtnSolutionMain():MovieClip{
			var mc:MovieClip;
			mc = this.getChildByName("$btnSolutionMain" + id) as MovieClip;
			return mc;
		}
		
		function SolutionElement(){
			//com.att.producttree.controls.SolutionElement
			
			//showAll();
		}
		
		public function initialize():void {
			getbtnSolutionUp().scaleX = getbtnSolutionUp().scaleY = 0.1;
			getbtnSolutionDown().scaleX = getbtnSolutionDown().scaleY = 0.1
			getbtnSolutionMain().addEventListener(ButtonEvent.SELECT , onBtnSelectHandler);
			getbtnSolutionDown().addEventListener(ButtonEvent.SELECT , onBtnSelectHandler);
			getbtnSolutionUp().addEventListener(ButtonEvent.SELECT , onBtnSelectHandler);
			$isSlMainOpen = false;
			$isSlUpOpen = false;
			$isSlDownOpen = false;
			$isForceClose = false;
			$isShowAll = false;
			createSolutions();
		}
		
		public function setActiveButtons(buttonIDList:Array):void
		{
			if(buttonIDList.length <= 0){
				if($isSlMainOpen){
					close();
				}
				return;
			}
			
			$SolutionButtonGroup.setActiveButtons(buttonIDList);
			showAll();
		}
		
		public function setState(blnState:Boolean):void
		{
			getbtnSolutionMain().setState(blnState);
		}
		
		public function showAll():void
		{
			$isShowAll = true;
			show();
		}
		
		public function show():void
		{
			$isSlMainOpen = true;
			getbtnSolutionMain().Checked = true;
			TweenLite.to(getbtnSolutionUp(), .9, {scaleX:1, scaleY:1, ease:Bounce.easeOut,delay:0,overwrite:false,onComplete:animCompleteHandler, onCompleteParams:[1,0]});
			TweenLite.to(getbtnSolutionDown(), .9, {scaleX:1, scaleY:1, ease:Bounce.easeOut,delay:0,overwrite:false,onComplete:animCompleteHandler, onCompleteParams:[0,0]});
		}
		
		public function close():void
		{
			if($isSlUpOpen  ){
				closeSolution(1);
				$isForceClose = true;
				return;
			}
			
			if($isSlDownOpen  ){
				closeSolution(0);
				$isForceClose = true;
				return;
			}

			TweenLite.to(getbtnSolutionUp(), .9, {scaleX:.01, scaleY:.01, ease:Bounce.easeOut,delay:0,overwrite:false,onComplete:animCompleteHandler, onCompleteParams:[0,1]});
			TweenLite.to(getbtnSolutionDown(), .9, {scaleX:.01, scaleY:.01, ease:Bounce.easeOut,delay:0,overwrite:false,onComplete:animCompleteHandler, onCompleteParams:[1,1]});
			$isSlMainOpen = false;
			getbtnSolutionMain().Checked = false;
		}
		
		private function showSolution(solutionID:Number):void
		{
			var s:Number = (solutionID == 1) ? 0:$midPoint ;
			var e:Number = (solutionID == 1) ? $midPoint: $totalBtn ;
			var c = 0;
			var scale:Number = (id == 3) ? 1.3:1;
			
			for (var i=s; i < e; i++)
			{
				var sbtn:MovieClip = this.getChildByName("$btnSln" + id +"_" + i) as MovieClip;
				TweenLite.to(sbtn, .5, {scaleX:scale, scaleY:scale  ,delay:c*.1,overwrite:false,onComplete:animCompleteHandler, onCompleteParams:[i,2] });
				c+=1;
			}
			$isSlUpOpen = (solutionID == 1) ? true:$isSlUpOpen;
			$isSlDownOpen = (solutionID == 0) ? true:$isSlDownOpen;
		}
		
		private function closeSolution(solutionID:Number):void
		{
			var s:Number = (solutionID == 1) ? 0:$midPoint;
			var e:Number = (solutionID == 1) ? $midPoint: $totalBtn ;
			var c = 0;
			for (var i=s; i < e; i++)
			{
				var sbtn:MovieClip = this.getChildByName("$btnSln"+ id +"_"+ i) as MovieClip;
				TweenLite.to(sbtn, .5, {scaleX:0, scaleY:0  ,delay:c*.1,overwrite:false,onComplete:animCompleteHandler, onCompleteParams:[i,3] });
				c+=1;
			}
			
			if(solutionID == 1){
				$isSlUpOpen = false;
				getbtnSolutionUp().Checked = false;
			}else{
				$isSlDownOpen = false;
				getbtnSolutionDown().Checked = false;
			}
		}
		
		private function onBtnSelectHandler(evt:ButtonEvent){
			//
			var btn:SelectableButton = evt.target as SelectableButton
			switch(btn){
				case getbtnSolutionMain():
					if(!$isSlMainOpen){
						show();
					}else{
						close();
					}
					break;
				case getbtnSolutionUp():
					if(!$isSlUpOpen){
						showSolution(1);
					}else{
						closeSolution(1);
					}
					break;
				case getbtnSolutionDown():
					if(!$isSlDownOpen){
						showSolution(0);
					}else{
						closeSolution(0);
					}
					break;
			}
		}
		
		
		private function animCompleteHandler(id:Number , flag:Number = 0){
			
			switch(flag){
				case 0:
					if($isShowAll){
						showSolution(id);
					}
					break;
				case 1:
					//createCRButton(id);
					break;
				case 2:
					$isShowAll = false;
					break;
				case 3:
					if($isForceClose){
						if(id == ($midPoint-1) || id == ($totalBtn-1) ){
							close();
						}
					}
					break;
			}
		}
		
		private function createSolutions():void
		{
			
			$SolutionButtonGroup = new SolutionButtonGroup();
			var actBtnList:Array = new Array();
			for (var i=0; i < $totalBtn; i++)
			{
				var sbtn:SelectableButton = this.getChildByName("$btnSln"+ id +"_"+ i) as SelectableButton;
				sbtn.scaleX = 0; 
				sbtn.scaleY = 0; 
				$SolutionButtonGroup.addButton(sbtn);
				actBtnList.push(i);
				
			}
			$SolutionButtonGroup.setActiveButtons(actBtnList);
			$SolutionButtonGroup.addEventListener(ButtonEvent.SELECT , btnSolSelectHandler);
		}
		
		private function btnSolSelectHandler(evt:ButtonEvent){
			//trace("Solution:"+ $SolutionButtonGroup.SelectedIndex);
			dispatchEvent(new ButtonEvent(ButtonEvent.SELECT,{Type:"SolItem" ,ID:id , SelectedIndex:$SolutionButtonGroup.SelectedIndex}));
		}

	}
}