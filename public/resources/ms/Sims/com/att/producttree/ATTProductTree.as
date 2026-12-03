/**
*  VERSION: 1.0
*  AUTHOR : AJO K JOSE <> ajo.jose@gmail.com
*  DATE: 31-07-2013
* <b>Copyright 2013, Ajo K Jose. All rights reserved.</b> 
**/

package com.att.producttree{
	
	import flash.display.MovieClip
	import flash.utils.getDefinitionByName;
	import flash.display.Shape;
	import flash.geom.Point;

	import com.convergys.v3.controls.As3FButton;
	import com.convergys.v3.controls.SelectableButton;
	import com.convergys.v3.events.ButtonEvent;

	import com.att.producttree.controls.SolutionRoot;
	import com.att.producttree.controls.SolutionElement;
	
	import com.greensock.TweenLite;
	import com.greensock.easing.*;
	
	public class ATTProductTree extends MovieClip
	{
		//com.att.producttree.ATTProductTree
		private var $currentRecSolData:Array;
		private var $selectedRoleID:Number = -1;
		private var $isCROpened:Boolean = false;
		private var $isSolutionOpen:Boolean = false;
		private var	$solutionItemArray:Array = new Array(new Point(250,290),new Point(360,100),new Point(590,100),new Point(795,290));
		private var ItemArray:Array = new Array(new Point(530,390),new Point(303,639),new Point(460,639),new Point(613,639),new Point(769,639));
		private var rootClass:Class = getDefinitionByName("McRoot") as Class;
		private var crRootClass:Class = getDefinitionByName("BtnCRRoot") as Class;
		private var crSolutionClass:Class = getDefinitionByName("SolutionRoot01") as Class;
		//private var 
		private var centerRoot:Point = new Point(275,200);
		
		
		private var $solutionRoot:SolutionRoot = null;
		
		public function get solutionRoot():SolutionRoot{ return $solutionRoot;}

		/**
		 * <b>Copyright 2013, Ajo K Jose. All rights reserved.</b> 
		 * 
		 * @author Ajo K Jose, ajo.jose@gmail.com 
		 */
		public function ATTProductTree() {
			// constructor code
		}
		
		public function initialize():void {
			trace("initialize ATT Product Tree UI..");
			//trace(stage.stageHeight);
			if (stage.stageHeight >= 800){
				$tree.y = 98;
			}else{
				//formula to align center Y
				$tree.y =60
			}
		
			if (stage.stageWidth < 1300)
			{
				$tree.x = 0;
			}
			else
			{
		
			}
			$grass.x = 0;
			$grass.y = $tree.y + 411;
			$grass.width = stage.stageWidth;
			
			$sky.x = $sky.y = 0;
			$sky.height = $grass.y + 30;
			$sky.width = stage.stageWidth;
			
			$soil.x = stage.stageWidth - $soil.width;//$tree.x+ $tree.width;
			$soil.y = $tree.y + 450;
			//$soil.width = stage.stageWidth;
			
			
			
			centerRoot = new Point($tree.x + 530,$tree.y + 531);
		
			
		}
		
		public function dispose():void{
			trace("disposing..");
			disposeSolutionButtons();
			disposeSolutionRoots();
			disposeCRButton();
			disposeCRRoot();
		}
		
		public function setRole(roleID:Number):void{
			$selectedRoleID = roleID;
			createCRRoot();
		}
		
		
		
		public function recomentSolution(xmlData:XML):void{
			
			var recS:XMLList = xmlData.RecSolutions.Solution;
			//Reset Data...
			$currentRecSolData = new Array();
			$currentRecSolData[0] = new Array();
			$currentRecSolData[1] = new Array();
			$currentRecSolData[2] = new Array();
			$currentRecSolData[3] = new Array();
			
			var tmp = new Array();
			tmp[0] = new Array();
			tmp[1] = new Array();
			tmp[2] = new Array();
			tmp[3] = new Array();
			for(var i=0; i < recS.length();i++){
				var tmpStep:XML = recS[i];
				var categoryID:Number = Number(tmpStep.attribute("categoryID"));
				var packageID:Number = Number(tmpStep.attribute("packageID"));
				var dataID:Number = Number(tmpStep.attribute("dataID"));
				tmp[categoryID].push(packageID);
				$currentRecSolData[categoryID][packageID] = dataID;
			}
			
			for(var j=0;j<4;j++){
				var solutionClip:SolutionElement = this.getChildByName("$btnSolutionElement" + j) as SolutionElement;
				solutionClip.setActiveButtons(tmp[j]);
			}
			
		}
		
		//----------------------------------------------------------------------------------------------------------------
		private function createCRRoot():void{
			for (var i=0; i < ItemArray.length; i++)
			{
		
				var lineHead:MovieClip = new McLineHead();
				lineHead.name = "$lineHead" + i;
				lineHead.x = centerRoot.x;
				lineHead.y = centerRoot.y;
		
				var lineAnim:Shape = new Shape();
				lineAnim.name = "$lineShape" + i;
				lineAnim.graphics.lineStyle(1.5,0xFFFFFF);
				lineAnim.graphics.moveTo(lineHead.x, lineHead.y);
				this.addChild(lineAnim);
				this.addChild(lineHead);
			}
		
			var btnCRRoot:SelectableButton = new crRootClass();
			btnCRRoot.x = centerRoot.x;
			btnCRRoot.y = centerRoot.y;
			btnCRRoot.scaleX = btnCRRoot.scaleY = 0.9;
			btnCRRoot.name = "$btnCRRoot";
			btnCRRoot.addEventListener(ButtonEvent.SELECT,btnSelectHandler);
			this.addChild(btnCRRoot);
			
			if( $selectedRoleID == 2){
				btnCRRoot.select();
			}
			
			
		}
		
		private function openCRRoot()
		{
			$isCROpened = true;
			for (var i=0; i < ItemArray.length; i++)
			{
				var lineHead:MovieClip = this.getChildByName("$lineHead" + i) as MovieClip;
				var lineAnim:Shape = this.getChildByName("$lineShape" + i) as Shape;
		
				TweenLite.to(lineHead, 1, {x:$tree.x + ItemArray[i].x, y: $tree.y +ItemArray[i].y ,delay:i*.5,overwrite:false,onUpdate:animUpdateHandler, onUpdateParams:[i,lineHead,lineAnim],onComplete:animCompleteHandler, onCompleteParams:[i,1] });
			}
		}
		
		private function disposeCRRoot():void
		{
			for (var i=0; i < ItemArray.length; i++)
			{
				var lineHead:MovieClip = this.getChildByName("$lineHead" + i) as MovieClip;
				var lineAnim:Shape = this.getChildByName("$lineShape" + i) as Shape;
		
				if(lineHead != null){
					this.removeChild(lineHead);
				}
				
				if(lineAnim != null){
					this.removeChild(lineAnim);
				}
			}
			$isCROpened = false;
			
			var btnCRRoot:MovieClip = this.getChildByName("$btnCRRoot") as MovieClip;
			
			if(btnCRRoot != null){
				this.removeChild(btnCRRoot);
			}
		}
		
		//----------------------------------------------------------------------------------------------------------------
		
		private function createCRButton(btnID:Number):void
		{
			var rtClip:MovieClip;
			var scale:Number;
			var flag:Number;
			
			if(btnID == 0){
				rtClip = new crSolutionClass();
				rtClip.name = "$btnSolutionRoot";
				rtClip.addEventListener(ButtonEvent.SELECT, btnSelectHandler);
				scale = 0.9;
				flag = 2;
				$solutionRoot = rtClip as SolutionRoot;
			}else{
				rtClip = new rootClass();
				rtClip.name = "$crRoot"+btnID;
				rtClip.gotoAndStop("s"+btnID);
				scale = 0.8;
				flag = 0;
			}
		
			rtClip.scaleX = 0.1;
			rtClip.scaleY = 0.1;
			rtClip.x = $tree.x + ItemArray[btnID].x;
			rtClip.y = $tree.y + ItemArray[btnID].y;
			this.addChild(rtClip);
			TweenLite.to(rtClip, .9, {scaleX:scale, scaleY:scale, ease:Bounce.easeOut,onComplete:animCompleteHandler, onCompleteParams:[btnID,flag]});
		}
		
		private function disposeCRButton():void
		{
			for (var i=0; i < 4; i++)
			{
				var btnSol:MovieClip = this.getChildByName("$crRoot"+ (i+1)) as MovieClip;
				if(btnSol != null){
					this.removeChild(btnSol);
				}
			}
		}

		
		//----------------------------------------------------------------------------------------------------------------
		private function createSolutionRoots():void
		{
			var btnSol:MovieClip = this.getChildByName("$btnSolutionRoot") as MovieClip;
			//if( $selectedRoleID == 2 ){
				//btnSol.setState(false);
			//}
			
			for (var i=0; i < $solutionItemArray.length; i++)
			{
				var lineHead:MovieClip = new McLineHead();
				lineHead.name = "$solutionlineHead" + i;
				lineHead.x = btnSol.x;
				lineHead.y = btnSol.y;
				
				var lineAnim:Shape = new Shape();
				lineAnim.name = "$solutionlineShape" + i;
				lineAnim.graphics.lineStyle(1.5,0xFFFFFF);
				lineAnim.graphics.moveTo(lineHead.x, lineHead.y);
				this.addChild(lineAnim);
				this.addChild(lineHead);
			}
			this.setChildIndex(btnSol,this.numChildren-1);
		}
		
		private function openSolutionRoots():void
		{
			$isSolutionOpen = true;
			for (var i=0; i < $solutionItemArray.length; i++)
			{
				var lineHead:MovieClip = this.getChildByName("$solutionlineHead" + i) as MovieClip;
				var lineAnim:Shape = this.getChildByName("$solutionlineShape" + i) as Shape;
				TweenLite.to(lineHead, 1, {x:$tree.x + $solutionItemArray[i].x, y: $tree.y +$solutionItemArray[i].y ,delay:i*.5,overwrite:false,onUpdate:animUpdateHandler, onUpdateParams:[i,lineHead,lineAnim],onComplete:animCompleteHandler, onCompleteParams:[i,3] });
			}
			
			//var btnSol:MovieClip = this.getChildByName("$btnSolutionRoot") as MovieClip;
			
			//if( $selectedRoleID == 2 ){
				//btnSol.show();
			//}
			//this.setChildIndex(btnSol,this.numChildren-1);
		}
		
		private function disposeSolutionRoots():void
		{
			var btnSol:MovieClip = this.getChildByName("$btnSolutionRoot") as MovieClip;
			
			if(btnSol != null){
				this.removeChild(btnSol);
			}
			
			for (var i=0; i < $solutionItemArray.length; i++)
			{
				var lineHead:MovieClip = this.getChildByName("$solutionlineHead" + i) as MovieClip;
				var lineAnim:Shape = this.getChildByName("$solutionlineShape" + i) as Shape;
				if(lineHead != null){
					this.removeChild(lineHead);
				}
				
				if(lineAnim != null){
					this.removeChild(lineAnim);
				}
			}
			$isSolutionOpen = false;
		}
		
		
		private function createSolutionButton(solutionID:Number):void
		{
			var solutionBtnClass:Class = getDefinitionByName("SolutionElement0" + (solutionID+1) ) as Class;
			var solutionClip:MovieClip = new solutionBtnClass();
			solutionClip.ID = solutionID;
			solutionClip.initialize();
			solutionClip.name = "$btnSolutionElement" + solutionID;
			solutionClip.addEventListener(ButtonEvent.SELECT, btnSelectHandler);
			solutionClip.scaleX = 0.1;
			solutionClip.scaleY = 0.1;
			solutionClip.x = $tree.x + $solutionItemArray[solutionID].x;
			solutionClip.y = $tree.y + $solutionItemArray[solutionID].y;
			this.addChild(solutionClip);
			TweenLite.to(solutionClip, .9, {scaleX:1, scaleY:1, ease:Bounce.easeOut,onComplete:animCompleteHandler, onCompleteParams:[solutionID,4]});
			
			if($selectedRoleID == 1 || $selectedRoleID == 2 ){
				solutionClip.setState(false)
			}
		}
		
		private function disposeSolutionButtons():void
		{
			for(var i=0; i<4;i++){
				var solutionClip:MovieClip = this.getChildByName("$btnSolutionElement" + i) as MovieClip;
				if(solutionClip != null){
					this.removeChild(solutionClip);
				}
			}
		}
		
		
		function animUpdateHandler(id:Number , lineHead:MovieClip , line:Shape)
		{
			line.graphics.lineTo(lineHead.x, lineHead.y);
			line.graphics.moveTo(lineHead.x, lineHead.y);
		}
		
		private function animCompleteHandler(id:Number , flag:Number = 0){
			
			switch(flag){
				case 0:
					break;
				case 1:
					createCRButton(id);
					break;
				case 2:
					createSolutionRoots();
					break;
				case 3:
					createSolutionButton(id);
					break;
				case 4:
					if($selectedRoleID == 0){
						var solutionClip:MovieClip = this.getChildByName("$btnSolutionElement" + id) as MovieClip;
						solutionClip.show();
					}
					break;
					
			}
		}
		//----------------------------------------------
		// Customet Root
		//-----------------------------------------------

		private function btnSelectHandler(evt:ButtonEvent):void{
			var tName:String = evt.target.name;
			var p:Object = new Object();;
			
			switch(tName){
				case "$btnCRRoot":
					if (! $isCROpened){
						openCRRoot();
					}
					p.Type = "CRRoot";
					break;
				case "$btnSolutionRoot":
					if (! $isSolutionOpen){
						openSolutionRoots();
						
					}
					p.Type = "Solution";
					p.ID = evt.params.ID;
					break;
				default:
					p.Type = "Element";
					p.ID = evt.params.ID;
					p.SelectedIndex = evt.params.SelectedIndex;
					p.DataID = ($selectedRoleID == 0) ? 0 :$currentRecSolData[evt.params.ID][evt.params.SelectedIndex];
					break;
			}
			
			dispatchEvent(new ButtonEvent(ButtonEvent.SELECT,p));
		}
		
	}
	
}
