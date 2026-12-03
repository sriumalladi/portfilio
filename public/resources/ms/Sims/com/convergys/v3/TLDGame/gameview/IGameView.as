package com.convergys.v3.TLDGame.gameview
{
	import flash.display.MovieClip;

	public interface IGameView
	{
		function initialize():void;
		function startGame():void;
		function pauseGame():void;
		function resumeGame():void;
		
		function setState(pstate:Boolean):void;
		function reset():void
		//
		function setFeedback(isCorrect:Boolean):void
		function showResult(isCorrect:Boolean):void
		
	}
}