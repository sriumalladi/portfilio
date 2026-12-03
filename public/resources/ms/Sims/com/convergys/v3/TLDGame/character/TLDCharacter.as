package com.convergys.v3.TLDGame.character
{
	import flash.display.MovieClip;
	import flash.utils.getDefinitionByName;
	import com.convergys.v3.TLDGame.character.Emotion;
	
	public class TLDCharacter extends MovieClip
	{
		
		protected var $currentEmotion:Number = Emotion.NULL;
		protected var $emotionClip:MovieClip;
		protected var $charClip:MovieClip;
		
		
		public function get CurrentEmotion():Number{return $currentEmotion};
		
		public function setEmotion(ExpID:Number):void
		{
			$currentEmotion = ExpID;
			$emotionClip.setEmotion(ExpID);
		}
		
		public function createCharacter(characterName:String):void
		{
			var ClassReference:Class = getDefinitionByName(characterName) as Class;
			$charClip = new ClassReference();
			$charClip.x = $charClip.y = 0;
			this.addChild($charClip);
		}
	}
}