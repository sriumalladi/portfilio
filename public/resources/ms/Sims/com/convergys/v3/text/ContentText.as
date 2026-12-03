package com.convergys.v3.text
{
	import flash.display.Sprite
	import flash.text.TextField;
	import flash.text.TextFieldType;
	import flash.text.TextFieldAutoSize;
	
	public class ContentText extends Sprite
	{
		protected var _tf:TextField;
		
		public function set Text(value:String){_tf.htmlText = value ; _tf.wordWrap = true; _tf.autoSize = TextFieldAutoSize.LEFT;}
		
		function ContentText(){
			//
			_tf = createCustomTextField(0,0,100,50);
		}
		
		public function reSize(w:int , h:int ):void
		{
			_tf.width = w;
			_tf.height = h;
		}
		
		protected function createCustomTextField(x:Number, y:Number, width:Number, height:Number):TextField {
            var result:TextField = new TextField();
            result.x = x; result.y = y;
            result.width = width;
			result.height = height;
			 result.type = TextFieldType.DYNAMIC;
            addChild(result);
            return result;
        }
		
	}
}