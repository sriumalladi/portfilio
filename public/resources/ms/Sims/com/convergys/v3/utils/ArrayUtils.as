package com.convergys.v3.utils {

	public class ArrayUtils
	{
		public static function removeItem(sourceArray:Array , Item:*):Array
		{
			var newArray:Array = new Array();
			
			for(var i=0; i<sourceArray.length;i++){
			
				if(sourceArray[i] != Item){
					newArray.push( sourceArray[i])
				}
			}
			
			return newArray;
		}
		
	}
}