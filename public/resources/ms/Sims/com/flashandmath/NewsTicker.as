
/*
Flash CS4 ActionScript 3 Effects by Barbara Kaskosz.

www.flashandmath.com

Last modified: April 19, 2009. 
*/

package com.flashandmath {
	
	 import flash.display.*;
  
     import flash.events.*;
	 
	 import flash.geom.*;
    
	 import flash.filters.DropShadowFilter;

	 import flash.text.*;
	 
	 public class NewsTicker extends Sprite {
		 
		private var ticker:Sprite;
		
		private var side0:Sprite;
		
		private var side1:Sprite;
		
		private var side2:Sprite;
		
		private var side3:Sprite;
		
		private var field0:TextField;
		
		private var field1:TextField;
		
		private var field2:TextField;
		
		private var field3:TextField;
		
		private var tickerWidth:Number;
		
		private var tickerHeight:Number;
		
		private var msgVec:Vector.<String>;
		
		private var colorBack:Number;
		
		private var colorText:Number;
		
		private var scaleFactor:Number;
		
		private var stopTime:int;
		
		private var pp:PerspectiveProjection;
		
		private var midsVec:Vector.<Vector3D>;

        private var maxMsg:int;

        private var count:int;

        private var numTurns:int;

        private var curFace:int;

        private var nextFace:int;

        private var horOffset:int;

        private var vertOffset:int;
		
	   /*
	   The only public method of the class is its constructor.
	   The contructor requires one parameter, 'msgs' - a Vector
	   of Strings contaning messages to be displayed. The remaining
	   five parameters are optional.
	   
	   'st' is the number of frames that each message will be displayed
	   before rotation (default: 130). 'bc' is the color of the
	   background (default: red 0xCC0000). 'tc' is the color
	   of the text (default: white 0xFFFFFF). sf is the scale factor.
	   To minimize the blurring effect, we scale our ticker by moving it
	   along the z-axis rather than by changing its dimensions. 
	   The higher scaling factor passed to the constructor,
	   the smaller the ticker will be. Recommended values: 1-8.
	   */
		
		public function NewsTicker(msgs:Vector.<String>,st:int=130,bc:Number=0x990000,tc:Number=0xFFFFFF,sf:Number=4) {
		
          ticker=new Sprite();
		  
		  this.addChild(ticker);
		  
		  ticker.z=0;
		  
		  side0=new Sprite();

          ticker.addChild(side0);
		  
		  side1=new Sprite();

          ticker.addChild(side1);
		  
		  side2=new Sprite();

          ticker.addChild(side2);
		  
		  side3=new Sprite();

          ticker.addChild(side3);

		  tickerWidth=480;

          tickerHeight=40;

		  msgVec=copyMsgVec(msgs);
		  
		  midsVec=new Vector.<Vector3D>();
		  
		  stopTime=Math.max(st,50);
		   
		  colorText=tc;
		  
		  colorBack=bc;
		  
		  scaleFactor=sf;
		  
		  count=-stopTime;
		  
          numTurns=1;

          curFace=0;

          nextFace=0;
		  
		  maxMsg=msgVec.length;
		  
		  setUpText();
		  
		  buildTicker();
		  
		  this.addEventListener(Event.ENTER_FRAME,onEnter);
		 
		}
		
		
		
		private function buildTicker():void {
			
			var i:int;
			
			pp=new PerspectiveProjection();

            pp.fieldOfView=80;

            pp.projectionCenter=new Point(0,0);
			
			this.transform.perspectiveProjection=pp;
	
	        for(i=0;i<4;i++){
			
		        drawSide(this["side"+String(i)]);
		
		      }
	
	       side1.rotationX=-90;
	
	       side2.rotationX=180;
	
	       side3.rotationX=90;
	
	       side0.z=-tickerHeight/2;
	
	       side1.y=-tickerHeight/2;
	
	       side2.z=tickerHeight/2;
	
	       side3.y=tickerHeight/2;
	
	       midsVec[0]=new Vector3D(0,0,-tickerHeight/2);
	
	       midsVec[1]=new Vector3D(0,-tickerHeight/2,0);
		
           midsVec[2]=new Vector3D(0,0,tickerHeight/2);
		
           midsVec[3]=new Vector3D(0,tickerHeight/2,0);
	
	       ticker.filters=[new DropShadowFilter() ];
	
	       sortFaces();
			
			
		}
		
	private	function sortFaces():void {
		
		var distArray:Array=[];
		
		var dist:Number;
		
		var i:int;
		
		var curMatrix:Matrix3D;
		
		var curMid:Vector3D;
		
		ticker.z=0;
		
		curMatrix=ticker.transform.matrix3D.clone();
		
		while(ticker.numChildren>0){
	
		ticker.removeChildAt(0);
		
		}
		
		for(i=0;i<4;i++){
			
		curMid=curMatrix.deltaTransformVector(midsVec[i]);
		
		dist=curMid.z;
		
		distArray[i]=[dist,i];
		
		}
		
		distArray.sort(byDist);
	
		for(i=0;i<4;i++){
			
		  ticker.addChild(this["side"+String(distArray[i][1])]);
		
		}
		 
		 ticker.z=(tickerHeight/2)*scaleFactor;
		
	 }
	
	
   private function byDist(v:Array,w:Array):Number {
	
	    if (v[0]>w[0]){
		
		  return -1;
		
	    } else if (v[0]<w[0]){
		
		  return 1;
	
	     } else {
		
		   return 0;
	    }
	  
     }
	 
	private function rotateTicker(ang:Number):void {
	
	   ticker.rotationX+=ang;
	
	   ticker.rotationX=ticker.rotationX%360;
	
	   sortFaces();
    }

   
	private function onEnter(e:Event):void {
	
	     if((count%stopTime)<30 && count>=0){
	
	        rotateTicker(3);
	
	       }
	
	       if((count%stopTime)==30){
	
	        numTurns+=1;
			
			numTurns=(numTurns)%(maxMsg);
	 
	        curFace+=1;
	 
	        curFace=curFace%4;
	 
	        nextFace=(curFace+1)%4;
	 
	        this["field"+String(nextFace)].text=msgVec[numTurns];
	 
	     }
	
	    count+=1;
		
		if(count%(stopTime*maxMsg)==0){
		
		    count=0;
			
	      }
	
      }

		
		
		private function copyMsgVec(v:Vector.<String>):Vector.<String> {
			
			var i:int;
			
			var vect:Vector.<String>=new Vector.<String>();
			
			for(i=0;i<4;i++){
				
				vect[i]="";
				
			}
			
			for(i=0;i<v.length;i++){
				
				
				vect[i]=v[i];
			}
			
			return vect;
			
		}
		
		
    private function drawSide(sp:Sprite):void {
	
	    sp.graphics.clear();
	
	    sp.graphics.lineStyle(1,colorBack);
	
	    sp.graphics.beginFill(colorBack);
	
	    sp.graphics.drawRect(-tickerWidth/2,-tickerHeight/2,tickerWidth,tickerHeight);
	
	    sp.graphics.endFill();
	
      }
		
		
		
     private function setUpText():void {
	
        var i:int;
	
        var format:TextFormat=new TextFormat();
		
		field0=new TextField();

        side0.addChild(field0);

        field1=new TextField();

        side1.addChild(field1);

        field2=new TextField();

        side2.addChild(field2);

        field3=new TextField();

        side3.addChild(field3);
	  
	    horOffset=10;
   
        format.color=colorText;
   
        format.size=18;
	
	    format.align=TextFormatAlign.CENTER;
	
        format.font="Arial";
	
	    format.letterSpacing=1;
	
	   for(i=0;i<4;i++){
		
		 this["field"+String(i)].width=tickerWidth-2*horOffset;
		
		 this["field"+String(i)].defaultTextFormat=format;
		
		 this["field"+String(i)].text=msgVec[i];
		
	   }
	
	  vertOffset=field0.textHeight/2+4;
	
	  for(i=0;i<4;i++){
		
		this["field"+String(i)].x=-tickerWidth/2+horOffset;
		
		this["field"+String(i)].y=-vertOffset;
		
	 }
	
	
		  
     }
			 
			
			
		
	}
	
	
}

