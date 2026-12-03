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
	public class AsmtSummary extends AsmtActivity
	{
		public function AsmtSummary()
		{
			// com.convergys.cct.AsmtSummary
			//this.visible = false;
		}
		
		public function initialize(xmlData:XML,flag:Boolean):void
		{
			//trace();
			txtContent.htmlText = (flag) ? xmlData.Content.Pass : xmlData.Content.Fail;
			asmtStatusIcon.setResult(flag);
			
			show();
			
		}
		
		public function addTotalScore(score:Number):void{
			txtScore.htmlText = "<b>"+ String(Math.floor(score)) + "% </b>"
		}
		
		public function addSectionScore(sectionText:String , sectionScore:Number):void{
			
			txtSection.htmlText =  txtSection.htmlText + sectionText +"<b>   -   " + String(Math.floor(sectionScore) )+ "% </b><br/>" ;
		}
	}
}