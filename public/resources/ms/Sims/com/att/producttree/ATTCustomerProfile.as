/**
*  VERSION: 1.0
*  AUTHOR : AJO K JOSE <> ajo.jose@gmail.com
*  DATE: 31-07-2013
* <b>Copyright 2013, Ajo K Jose. All rights reserved.</b> 
**/

package  com.att.producttree{
	
	import flash.display.MovieClip
	import com.convergys.v3.controls.SelectableButton;
	import com.convergys.v3.events.ButtonEvent;
	import com.convergys.v3.controls.ButtonGroup;
	
	public class ATTCustomerProfile extends MovieClip
	{
		
		private var $btnGroup:ButtonGroup;
		private var $id:Number;
		private var $selectedRoleID:Number = -1;
		
		public function get ID():Number{return $id;}
		public function set ID(value:Number):void{$id = value;}
		public function get SelectedItem():SelectableButton {return $btnGroup.SelectedItem; }
		public function get SelectedIndex():int {return $btnGroup.SelectedIndex; }
		/**
		 * <b>Copyright 2013, Ajo K Jose. All rights reserved.</b> 
		 * 
		 * @author Ajo K Jose, ajo.jose@gmail.com 
		 */
		public function ATTCustomerProfile() {
			//com.att.producttree.ATTCustomerProfile
			$btnGroup = new ButtonGroup();
			$btnGroup.addButton($btnTV);
			$btnGroup.addButton($btnInternet);
			$btnGroup.addButton($btnHP);
			$btnGroup.addButton($btnWireless);
			$btnGroup.addEventListener(ButtonEvent.SELECT,btnSelectHandler);
			$btnGrnl.setState(false);
			$btnGrnl.addEventListener(ButtonEvent.SELECT,btnSelectHandler);
		}
		
		public function setState(blnState:Boolean):void
		{
			//if($selectedRoleID == 1 && blnState ){
				$btnGroup.setState(blnState);
			//}
			var frm:Number = (blnState) ? 1:2;
			$gobo.gotoAndStop(frm);
		}
		
		public function deSelect():void
		{
			if($selectedRoleID == 1){
				if(SelectedItem != null){
					SelectedItem.Checked = false;
				}
			}else{
				$btnGrnl.Checked = false;
			}
		}
		
		public function setRole(roleID:Number):void{
			$selectedRoleID = roleID;
			if($selectedRoleID == 0 || $selectedRoleID == 2){
				setState(false);
				$btnGrnl.setState(true);
				$icon.gotoAndStop($id+2);
			}else{
				setState(false);
				$btnGrnl.setState(false);
				$icon.gotoAndStop(1);
			}
			$label.gotoAndStop($id + 1);
		}
		
		
		private function btnSelectHandler(evt:ButtonEvent):void{
			dispatchEvent(new ButtonEvent(ButtonEvent.SELECT));
		}
	}
	
}