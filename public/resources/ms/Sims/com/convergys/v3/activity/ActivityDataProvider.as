package com.convergys.v3.activity
{
	import flash.display.MovieClip;
	import com.greensock.loading.SWFLoader;
	import com.convergys.v3.activity.assessment.Interaction;
	
	public class ActivityDataProvider
	{
		private var id:String;
		private var score:Number;
		private var clip:MovieClip;
		private var loader:SWFLoader;
		private var isScorable:Boolean;
		private var isCompleted:Boolean;
		private var interaction:Interaction;
		private var xmlData:XML;
		
		// Getter
		public function get ID():String{ return id ; }
		public function get Score():Number{ return score ; }
		public function get Loader():SWFLoader{ return loader ; }
		public function get IsScorable():Boolean{ return isScorable ; }
		public function get IsCompleted():Boolean{ return isCompleted ; }
		public function get InteractionData():Interaction{ return interaction ; }
		public function get XMLData():XML{ return xmlData;}
		
		// Setters
		public function set ID(value:String){ id = value ; }
		public function set Score(value:Number){ score = value; }
		public function set Loader(value:SWFLoader){ loader = value; }
		public function set IsScorable(value:Boolean){ isScorable = value ; }
		public function set IsCompleted(value:Boolean){ isCompleted = value; }
		public function set InteractionData(value:Interaction){ interaction = value ; }
		public function set XMLData(value:XML){ xmlData = value;}
	
		public function getClip(clipName:String):MovieClip{ return loader.getSWFChild(clipName) as MovieClip; }
	}
}