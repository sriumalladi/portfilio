package com.convergys.v3.recruiterSim {
	
	
	import com.convergys.v3.games.GBLInteractiveShell
	import com.convergys.v3.activity.MultiPagePane;
	import com.convergys.v3.games.GBLNavPanel;
	
	public class MSRecruiterShell extends GBLInteractiveShell {
		
		
		
		override public function get ProfileControl():MovieClip{ return $ddMenu;}
		//override public function get Preloader():UIPreloader{ return $uiPreloader; }
		override public function get ContentPage():MultiPagePane {return $contentPageSymbol;}
		override public function get NavControl():GBLNavPanel{ return $navPanel};
		
		//public function MSRecruiterShell() {
			// constructor code
			//com.convergys.v3.recruiterSim.MSRecruiterShell
		//}
		
		
	}
	
}
