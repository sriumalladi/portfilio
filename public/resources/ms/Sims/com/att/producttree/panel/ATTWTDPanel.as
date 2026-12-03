/**
*  VERSION: 1.0
*  AUTHOR : AJO K JOSE <> ajo.jose@gmail.com
*  DATE: 31-07-2013
* <b>Copyright 2013, Ajo K Jose. All rights reserved.</b> 
**/

package com.att.producttree.panel{
	
	import com.att.producttree.panel.SlidingPanel;
	import flash.display.MovieClip
	//import flash.utils.getDefinitionByName;

	import com.convergys.v3.controls.SelectableButton;
	import com.convergys.v3.events.ButtonEvent;
	import com.convergys.v3.events.As3FActivityEvent
	
	import com.greensock.TweenLite;
	import com.greensock.easing.*;
	import com.convergys.v3.controls.As3FButton;
	import com.convergys.v3.controls.MessagePanel;
	
	public class ATTWTDPanel extends SlidingPanel
	{
		/**
		 * <b>Copyright 2013, Ajo K Jose. All rights reserved.</b> 
		 * 
		 * @author Ajo K Jose, ajo.jose@gmail.com 
		 */
		public function ATTWTDPanel() {
			//com.att.producttree.panel.ATTWTDPanel
			// constructor code
		}

		override protected function initComponents():void
		{
			mcTitle = this.$mcDQTitle;
			btnSelect = this.$btnDQs;
			btnClose = this.$btnClose;
			msgPanel = this.$msgPanel;
			
			mcTitle.visible = false;
			btnClose.visible = false;
			btnSelect.setState(false);
			btnClose.setState(false);
			btnClose.x = 22;
			btnClose.y = 23;
			$reqHeight = this.y + 360;
		}

	}
}