/**
*  VERSION: 1.0
*  AUTHOR : AJO K JOSE <> ajo.jose@gmail.com
*  DATE: 31-07-2013
* <b>Copyright 2013, Ajo K Jose. All rights reserved.</b> 
**/

package com.att.producttree.panel{
	
	import flash.display.MovieClip
	//import flash.utils.getDefinitionByName;

	import com.convergys.v3.controls.SelectableButton;
	import com.convergys.v3.events.ButtonEvent;
	import com.convergys.v3.events.As3FActivityEvent
	
	import com.greensock.TweenLite;
	import com.greensock.easing.*;
	import com.convergys.v3.controls.As3FButton;
	import com.convergys.v3.controls.MessagePanel;
	
	public class SlidingPanel extends MovieClip
	{
		private var isOpened:Boolean = false;
		protected var $reqHeight:Number;
		
		protected var btnSelect:SelectableButton;
		protected var btnClose:As3FButton;
		protected var msgPanel:MessagePanel;
		protected var mcTitle:MovieClip;
		
		public function set Text(value:String){msgPanel.Text = value;}
		

		/**
		 * <b>Copyright 2013, Ajo K Jose. All rights reserved.</b> 
		 * 
		 * @author Ajo K Jose, ajo.jose@gmail.com 
		 */
		public function SlidingPanel() {
			//com.att.producttree.panel.ATTDQsPanel
			// constructor code
			initComponents();
		}
		
		public function initialize():void {
			//trace("initialize ATT Info Panel UI..");
			mcTitle.visible = false;
			//btnSelect.setState(true);
			btnClose.addEventListener(ButtonEvent.CLICK, btnClickHandler);
			btnSelect.addEventListener(ButtonEvent.SELECT, btnSelectHandler);
			msgPanel.addEventListener(As3FActivityEvent.CLOSE_COMPLETE,pnlCloseHandler);
			msgPanel.x = 0-msgPanel.width;
			msgPanel.y = mcTitle.y+ mcTitle.height;
		}
		
		public function setState(blnState:Boolean):void
		{
			btnSelect.setState(blnState);
			btnClose.setState(blnState);
		}
		
		protected function initComponents():void
		{
			//Child will
		}
		
		private function pnlCloseHandler(evt:As3FActivityEvent):void{
			//msgPanel.close();
			btnClose.visible = false;
			if(mcTitle.y < 0){
				TweenLite.to(mcTitle, .3, {y:0, onComplete:animCompleteHandler, onCompleteParams:[0,3] });
			}else{
				TweenLite.to(mcTitle, .5, {x:0, onComplete:animCompleteHandler, onCompleteParams:[0,1] });
			}
			
		}
		
		public function close():void{
			if(! isOpened ){
				return;
			}
			
			btnClose.setState(false);
			TweenLite.to(btnClose, 1.0, {x: mcTitle.x});
			msgPanel.close();
		}
		
		private function btnClickHandler(evt:ButtonEvent):void{
			
			dispatchEvent(new ButtonEvent(ButtonEvent.SELECT ,{Type:"Panel" ,Status:false}));
			close();
		}
		
		private function btnSelectHandler(evt:ButtonEvent){
			if(isOpened){
				return;
			}
			isOpened = true;
			mcTitle.visible = true;
			TweenLite.to(mcTitle, .5, {x:0-mcTitle.width, onComplete:animCompleteHandler, onCompleteParams:[0,0] });
			dispatchEvent(new ButtonEvent(ButtonEvent.SELECT ,{Type:"Panel" ,Status:true}));
		}
		
		private function animCompleteHandler(id:Number , flag:Number = 0){
			
			switch(flag){
				case 0:
					var ypos:Number = 0
					if($reqHeight > stage.stageHeight){
						ypos = stage.stageHeight - $reqHeight;
						TweenLite.to(mcTitle, .5, {y:ypos, onComplete:animCompleteHandler, onCompleteParams:[0,2] });
					}else{
						openMsgPanel();
					}
					break;
				case 1:
					isOpened = false;
					btnSelect.Checked = false;
					mcTitle.visible = false;
					break;
				case 2:
					openMsgPanel();
					break;
				case 3:
					TweenLite.to(mcTitle, .5, {x:0, onComplete:animCompleteHandler, onCompleteParams:[0,1] });
					break;
					
			}	
		}
		
		private function openMsgPanel():void
		{
			btnClose.visible = true;
			btnClose.x = mcTitle.x;
			btnClose.y = mcTitle.y;
			TweenLite.to(btnClose, .3, {x: mcTitle.x - 43 });
			msgPanel.y = mcTitle.y + 60;
			
			btnClose.setState(true);
			//msgPanel.Text = "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nunc urna ipsum, volutpat at pretium accumsan, laoreet nec diam. Maecenas ipsum nulla, interdum ut suscipit et, lacinia eu ipsum. Vivamus varius ut sapien iaculis viverra. Sed sit amet leo vestibulum, suscipit libero sit amet, dapibus massa. Curabitur sagittis, nisi et gravida sodales, augue ligula malesuada lorem, et cursus velit ipsum dapibus tellus. Integer ac imperdiet tortor. Nunc ac ligula ac est molestie semper. In facilisis dui ullamcorper, lobortis libero fermentum, suscipit ante. Morbi cursus diam quis leo rutrum vestibulum imperdiet sed metus. Aenean tincidunt aliquet sapien quis consequat. Nulla tincidunt vehicula massa";
			msgPanel.show();
			
		}
		
	}
}