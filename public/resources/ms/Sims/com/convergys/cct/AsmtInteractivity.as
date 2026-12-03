/**
*  VERSION: 1.0
*  AUTHOR : AJO K JOSE <> ajo.jose@gmail.com
*  DATE: 31-07-2013
* <b>Copyright 2013, Ajo K Jose. All rights reserved.</b> 
**/
package com.convergys.cct
{
	import com.convergys.v3.controls.GUIPanel;
	import com.convergys.v3.controls.As3FButton
	import com.convergys.v3.events.ButtonEvent;
	import com.convergys.v3.events.As3FActivityEvent;
	import com.convergys.cct.AsmtActivity;
	/**
	 * <b>Copyright 2011, Ajo K Jose. All rights reserved.</b> 
	 * 
	 * @author Ajo K Jose, ajo.jose@gmail.com / ajo.jose@convergys.com
	 */
	public class AsmtInteractivity extends AsmtActivity
	{
		
		private var $attempt:Number = 0;
		private var $allowedAttempt:Number;
		
		public function get Attempt():Number{return $attempt;}
		public function set Attempt(value:Number):void{$attempt = value;}
		
		
		public function AsmtInteractivity()
		{
			// com.convergys.cct.AsmtReading
			btnStart.visible = false;
			btnStart.setState(false);
			btnStart.addEventListener(ButtonEvent.CLICK,btnClickHandler);
		}
		
		public function initialize(xmlData:XML):void
		{
			$allowedAttempt = Number(xmlData.attribute("alowedAttempt"));
			//txtContent.htmlText = xmlData.Content.Text;
			//txtTitle.htmlText = xmlData.Title.Text;
			
			btnStart.visible = true;
			btnStart.setState(true);
			
			show();
		}
		
		private function btnClickHandler(evt:ButtonEvent):void{
			$attempt += 1;
			btnStart.setState(false);
			dispatchEvent(new As3FActivityEvent(As3FActivityEvent.COMPLETE));
		}
	}
}