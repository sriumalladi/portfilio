/**
*  VERSION: 1.0
*  AUTHOR : AJO K JOSE <> ajo.jose@gmail.com
*  DATE: 23-11-2011
* <b>Copyright 2011, Ajo K Jose. All rights reserved.</b> 
**/

package com.convergys.v3.activity.sim
{
	import flash.display.MovieClip;
	import com.greensock.loading.SWFLoader;
	
	public class SimStepDataProvider
	{
		private var id:String;
		private var score:Number;
		private var clip:MovieClip;
		private var loader:SWFLoader;
		private var isScorable:Boolean;
		private var isCompleted:Boolean;
		private var interaction:Object;
		// Getter
		public function get ID():String{ return id ; }
		public function get Score():Number{ return score ; }
		public function get Loader():SWFLoader{ return loader ; }
		public function get IsScorable():Boolean{ return isScorable ; }
		public function get IsCompleted():Boolean{ return isCompleted ; }
		public function get Interaction():Object{ return interaction ; }
		// Setters
		public function set ID(value:String){ id = value ; }
		public function set Score(value:Number){ score = value; }
		public function set Loader(value:SWFLoader){ loader = value; }
		public function set IsScorable(value:Boolean){ isScorable = value ; }
		public function set IsCompleted(value:Boolean){ isCompleted = value; }
		public function set Interaction(value:Object){ interaction = value ; }
	
		public function getClip(clipName:String):MovieClip{ return loader.getSWFChild(clipName) as MovieClip; }
	}
}