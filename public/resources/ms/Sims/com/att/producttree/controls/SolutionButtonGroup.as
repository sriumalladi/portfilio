/**
*  VERSION: 1.0
*  AUTHOR : AJO K JOSE <> ajo.jose@gmail.com
*  DATE: 31-07-2013
* <b>Copyright 2013, Ajo K Jose. All rights reserved.</b> 
**/

package  com.att.producttree.controls{
	
	import flash.display.MovieClip
	import com.convergys.v3.controls.SelectableButton;
	import com.convergys.v3.events.ButtonEvent;
	import com.convergys.v3.controls.ButtonGroup;
	
	public class SolutionButtonGroup extends ButtonGroup
	{
		protected var $ActiveButtonList:Array = new Array();
		//com.att.producttree.controls.SolutionButtonGroup;
		
		public function setActiveButtons(buttonIDList:Array):void
		{
			$ActiveButtonList = buttonIDList;
			reset();
			setState(false);
			
			for(var i=0; i< $ActiveButtonList.length ;i++){
				var id = $ActiveButtonList[i];
				$ButtonList[id].setState(true);
			}
		}
		
		override protected function onSelectOption(evt:ButtonEvent){
			for(var i=0; i< $ActiveButtonList.length ;i++ ){
				var id=$ActiveButtonList[i];
				if( evt.target != $ButtonList[id]){
					$ButtonList[id].Checked = false;
				}else{
					$SelectedIndex = id;
				}
			}
			
			$Selected = evt.target as SelectableButton;
			dispatchEvent(new ButtonEvent(ButtonEvent.SELECT));
		}
	}
}