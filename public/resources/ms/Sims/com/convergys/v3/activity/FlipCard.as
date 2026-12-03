


package com.convergys.v3.activity
{
	
	import flash.display.MovieClip;
	import flash.display.Sprite;
	import flash.events.Event;
	import flash.events.MouseEvent;
	import flash.geom.Matrix;
	import flash.geom.Point;
	import flash.geom.Rectangle;
	import flash.display.Bitmap;
	import flash.display.BitmapData;
	import flash.utils.getDefinitionByName;
	
	import com.convergys.v3.controls.SelectableButton;
	import com.convergys.v3.events.ButtonEvent;
	import com.convergys.v3.events.As3FActivityEvent;
	import flash.display.MovieClip;
	
	public class FlipCard extends Sprite{
		//com.convergys.v3.activity.FlipBrowser
		private var fLen:Number=800;//CHANGE the focal length to tweak the amount of distortion
									//larger number == less distortion, smaller number == more distortion
		
		private var onTop = 1;
		
		private var picWidth:Number = 504; //CHANGE the width to the desired width of the object
		private var picHeight:Number = 446; //CHANGE the height likewise
		private var positionX:int = 18; //CHANGE the X position to create the desired padding
		private var positionY:int = 85; //CHANGE the Y position likewise
		
		private var isMoving:Boolean=false;
		
		private var spCard:Sprite=new Sprite();
		private var frontSide:Sprite=new Sprite();
		private var backSide:Sprite=new Sprite();
		
		private var firstSlices:Array=[]; 
		private var secondSlices:Array=[];
		
		private var sliceWidth:Number=1;
		private var numSlices:Number;
		
		private var bdFirst:BitmapData;
		private var bdSecond:BitmapData;
		
		private var curTheta:Number=0;
		private var dir:Number = 1;
		
		private var childContentFront:Sprite = new Sprite();
		private var childContentBack:Sprite = new Sprite();
		private var $View:MovieClip;
		private var $IsComplete:Boolean = false;
		
		private var $frontPage:String = "";
		private var $backPage:String = "";
		
		public function set FrontPage(pageName:String):void{ $frontPage = pageName; }
		public function get FrontPage():String{ return $frontPage; }
		public function set BackPage(pageName:String):void{ $backPage = pageName; }
		public function get BackPage():String{ return $backPage; }
		public function set CardWidth(aNum:Number){ picWidth = aNum;}
		public function set CardHeight(aNum:Number){ picHeight = aNum;}
		
		public function FlipCard(){

			//spCard.x=positionX;
			//spCard.y=positionY;
		}
		
		public function initialize(xmlData:XML){
			
			FrontPage = xmlData.attribute("frontPage");
			BackPage = xmlData.attribute("backPage");
			CardWidth = Number(xmlData.attribute("width"));
			CardHeight = Number(xmlData.attribute("height"));
			
			bdFirst = new BitmapData(picWidth,picHeight);
			bdSecond = new BitmapData(picWidth,picHeight);
			
			numSlices = picWidth/sliceWidth;
			
			childContentFront = getFront();
			childContentBack = getBack();
			
			addChild(spCard);
			spCard.addChild(backSide);
			spCard.addChild(frontSide);
			frontSide.addChild(childContentFront);
			backSide.addChild(childContentBack);
			this.addEventListener(Event.ENTER_FRAME,onEnter);
		}
		
		
		function cutSlices():void {
			var i:int;
			
			for(i=0;i<numSlices-1;i++){
				
				firstSlices[i]=new Bitmap(new BitmapData(sliceWidth+1,picHeight));
				firstSlices[i].bitmapData.copyPixels(bdFirst,new Rectangle(i*sliceWidth,0,sliceWidth+1,picHeight),new Point(0,0));
				
				secondSlices[i]=new Bitmap(new BitmapData(sliceWidth+1,picHeight));
				secondSlices[i].bitmapData.copyPixels(bdSecond,new Rectangle(i*sliceWidth,0,sliceWidth+1,picHeight),new Point(0,0));
				
				backSide.addChild(firstSlices[i]);				
				frontSide.addChild(secondSlices[i]);

			}
			
			firstSlices[numSlices-1]=new Bitmap(new BitmapData(sliceWidth,picHeight));
			firstSlices[numSlices-1].bitmapData.copyPixels(bdFirst,new Rectangle((numSlices-1)*sliceWidth,0,sliceWidth,picHeight),new Point(0,0));
				
			secondSlices[numSlices-1]=new Bitmap(new BitmapData(sliceWidth,picHeight));
			secondSlices[numSlices-1].bitmapData.copyPixels(bdSecond,new Rectangle((numSlices-1)*sliceWidth,0,sliceWidth,picHeight),new Point(0,0));
				
			backSide.addChild(firstSlices[numSlices-1]);
			frontSide.addChild(secondSlices[numSlices-1]);
		}
		
		function renderView(t:Number):void {
			var j:int;
		
			var curv0:Array=[];
			var curv1:Array=[];
			var curv2:Array=[];
			var curv3:Array=[];
			
			var curNormal:Number;
			
			var factor1:Number;
			var factor2:Number;
			
			var curTransMatrix:Matrix;
			
			t=t*Math.PI/180;
			
			curNormal=Math.cos(t);
			
			if(curNormal>=0){
				for(j=0;j<numSlices;j++){
					firstSlices[j].visible=true;
					secondSlices[j].visible=false;
				}
			} else {
				for(j=0;j<numSlices;j++){
					firstSlices[j].visible=false;
					secondSlices[j].visible=true;
				}
			}
			
			for(j=0;j<numSlices;j++){
				factor1=fLen/(fLen-Math.sin(t)*(-picWidth/2+j*sliceWidth));
				factor2=fLen/(fLen-Math.sin(t)*(-picWidth/2+(j+1)*sliceWidth));
					
				curv0=[factor1*(-picWidth/2+j*sliceWidth)*Math.cos(t)+picWidth/2,-factor1*picHeight/2+picHeight/2];
				curv1=[factor2*(-picWidth/2+(j+1)*sliceWidth)*Math.cos(t)+picWidth/2,-factor2*picHeight/2+picHeight/2];
				curv2=[factor2*(-picWidth/2+(j+1)*sliceWidth)*Math.cos(t)+picWidth/2,factor2*picHeight/2+picHeight/2];
				curv3=[factor1*(-picWidth/2+j*sliceWidth)*Math.cos(t)+picWidth/2,factor1*picHeight/2+picHeight/2];
				
				curTransMatrix=calcMatrixForSides(curv0,curv1,curv2,curv3);
				
				firstSlices[j].transform.matrix=curTransMatrix;
			}
			
			for(j=0;j<numSlices;j++){
				factor1=fLen/(fLen-Math.sin(t)*(picWidth/2-j*sliceWidth));
				factor2=fLen/(fLen-Math.sin(t)*(picWidth/2-(j+1)*sliceWidth));
				
				curv0=[factor1*(picWidth/2-j*sliceWidth)*Math.cos(t)+picWidth/2,-factor1*picHeight/2+picHeight/2];
				curv1=[factor2*(picWidth/2-(j+1)*sliceWidth)*Math.cos(t)+picWidth/2,-factor2*picHeight/2+picHeight/2];
				curv2=[factor2*(picWidth/2-(j+1)*sliceWidth)*Math.cos(t)+picWidth/2,factor2*picHeight/2+picHeight/2];
				curv3=[factor1*(picWidth/2-j*sliceWidth)*Math.cos(t)+picWidth/2,factor1*picHeight/2+picHeight/2];
				
				curTransMatrix=calcMatrixForSides(curv0,curv1,curv2,curv3);
				
				secondSlices[j].transform.matrix=curTransMatrix;
			}
		}
		
		function calcMatrixForSides(v0:Array,v1:Array,v2:Array,v3:Array):Matrix {
			var curMatrix:Matrix;
			var transMatrix:Matrix;
			
			var v:Array=findVecMinusVec(v1,v0);
			var w:Array=findVecMinusVec(v3,v0);
			
			curMatrix=new Matrix(v[0]/sliceWidth,v[1]/sliceWidth,w[0]/picHeight,w[1]/picHeight);
			transMatrix=new Matrix(1,0,0,1,v0[0],v0[1]);
			curMatrix.concat(transMatrix);
			
			return curMatrix;
		}
		
		function findVecMinusVec(v:Array,w:Array):Array {
			return [v[0]-w[0],v[1]-w[1],v[2]-w[2]];
		}
		
				
		function FlipPage(){
			bdFirst.draw(childContentFront);
			bdSecond.draw(childContentBack);
			
			backSide.removeChild(childContentBack);
			frontSide.removeChild(childContentFront);
			
			frontSide.visible = true;
			backSide.visible = true;
			
			cutSlices();
			
			if(isMoving==false){
				isMoving=true;
			}
		}
		
		function onEnter(e:Event): void {
			if(isMoving){
				if (dir == 1){
					curTheta+=18;
					curTheta=curTheta%360;
				}
				else if (dir == -1){
					curTheta-=18;
					curTheta=curTheta%360;
					
				}
						
				renderView(curTheta);
				
				if((curTheta%180)==0){
					isMoving=false;
					if (onTop == 0) onTop = 1;
					else onTop = 0;
					replaceBitmaps();//kill the bitmap, put the objects back
				}
			}
		}
		
		function replaceBitmaps():void{
			var i:int;
			
			for(i=0;i<numSlices;i++){
				backSide.removeChild(firstSlices[i]);
				frontSide.removeChild(secondSlices[i]);
			}
			
			frontSide.addChild(childContentFront);
			backSide.addChild(childContentBack);
			
			if (onTop == 0) {
				frontSide.visible = false;
				backSide.visible = true;
				dir = -1;
				}else {
					backSide.visible = false;
				frontSide.visible = true;
				dir = 1;
				$View.reset();
				if($IsComplete){
					dispatchEvent(new As3FActivityEvent(As3FActivityEvent.COMPLETE));
				}
			}
		}
		
		//this method creates the front of the object
		private function getFront():Sprite{
			childContentFront = new Sprite();

			var ClassReference:Class = getDefinitionByName(FrontPage) as Class;
			var bb = new ClassReference();
			bb.addEventListener(ButtonEvent.SELECT,frontPageSelecthandler);
			childContentFront.addChild(bb);
			return childContentFront;
		}
		
		//this method creates the back of the object
		private function getBack():Sprite{
			childContentBack = new Sprite();
			var ClassReference:Class = getDefinitionByName(BackPage) as Class;
			$View = new ClassReference();
			$View.addEventListener(ButtonEvent.SELECT,backPageSelecthandler);
			childContentBack.addChild($View);
			return childContentBack;
		}
		
		private function frontPageSelecthandler(evt:ButtonEvent):void
		{
			var id:Number = evt.params.ID;
			$IsComplete = evt.params.IsComplete;
			$View.goTo(id);
			FlipPage();
		}
		
		function backPageSelecthandler(evt:ButtonEvent):void {		
			FlipPage();
		}
	}
}