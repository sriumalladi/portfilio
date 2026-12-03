/**
*  VERSION: 1.0
*  AUTHOR : AJO K JOSE <> ajo.jose@gmail.com
*  DATE: 31-07-2013
* <b>Copyright 2013, Ajo K Jose. All rights reserved.</b> 
**/
package com.convergys.v3.activity.assessment
{
	import flash.display.MovieClip;
	
	public class Interaction
	{
		private var id:String;
		private var score:Number;
		private var type:String;
		private var description:String;
		private var correct_responses:String;
		private var learner_response:String;
		private var result:Boolean;
		private var reason:String;

		// Getter
		public function get ID():String{ return id ; }
		public function get Score():Number{ return score ; }
		public function get Type():String{ return type ; }
		public function get Description():String{ return description ; }
		public function get CorrectResponses():String{ return correct_responses ; }
		public function get LearnerResponse():String{ return learner_response ; }
		public function get Result():Boolean{ return result ; }
		public function get Reason():String{ return reason ; }
		// Setters
		public function set ID(value:String){ id = value ; }
		public function set Score(value:Number){ score = value; }
		public function set Type(value:String){ type = value ; }
		public function set Description(value:String){ description = value ; }
		public function set CorrectResponses(value:String){ correct_responses = value ; }
		public function set LearnerResponse(value:String){ learner_response = value ; }
		public function set Reason(value:String){ reason = value ; }
		public function set Result(value:Boolean){ result = value ; }
		
	}
}