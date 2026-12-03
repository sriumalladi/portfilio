package com.convergys.v3.games
{

	import flash.display.*;
	import flash.text.*;
	import flash.events.*;
	import flash.ui.Keyboard;
	import com.greensock.*;
	import com.convergys.v3.events.As3FGameEvent;
	import flash.external.ExternalInterface;

	public class ChatBot extends MovieClip {
		//com.convergys.v3.games.ChatBot
		
		private var $id:Number;
		private var $userName:String = "Customer";
		private var $systemResponse:String = ""; 
		private var $command:String = ""
		private var $genericXml:XML  = null;
		
		public function set ID(value:Number){ $id = value ; };
		public function set GenericXML(value:XML){$genericXml = value;}
		public function get ID():Number{return $id;}
		public function get ChatLog():String{return $ChatString; };

		private var output_txt:String;
		private var input_txt:String;
		private var my_xml:XML;
		private var $UserChatEntryField:TextField; //input Text Box
		private var myOutputBox:TextField = new TextField  ;
		private var $ChatLog:TextField;
		private var $ChatString:String;
		private var $isResponseFound:Boolean = false;
		private var $notFoundCount:int ;


		public function ChatBot():void {
			CreateChatLogDisplay();
			createInputBox();
			createOutputBox();
			
		}
		
		public function initialize(xmlData:XML):void
		{		
			var t1:String = xmlData.Response.toString().replace("<Response>","").replace("</Response>","")
			var t2:String = $genericXml.Response.toString().replace("<Response>","").replace("</Response>","");
			var tempXml:XML = new XML("<Response>" + t1 + t2 + "</Response>");
			var tXML:String = "";
			var addedItems:String = "";
			
			for each (var child:XML in tempXml.children() ) {

				if( tempXml[child.name()].length() == 1){
					tXML += child.toXMLString() + "\n";
				}else{
					if(addedItems.indexOf(child.name()) == -1 ){
						tXML += consolidateNode(tempXml[child.name()]);
						addedItems += child.name();
					}
				}
					
			}
			
			//trace(tXML);
			//xmlData.Response.toXMLString()
			my_xml = new XML("<Response>" + tXML + "</Response>");
			//trace(my_xml);
			this.visible = true;
			$notFoundCount = 0;
			$UserChatEntryField.text = "Type here and press ENTER.";
			$UserChatEntryField.addEventListener(FocusEvent.FOCUS_IN, clearInputBox);
			//$UserChatEntryField.re
			addEventListener(KeyboardEvent.KEY_DOWN,onKeyDown);
			
			$userName = xmlData.Name;
			$ChatString = "";
			addToLog('<TEXTFORMAT LEADING="2"><P ALIGN="LEFT"><FONT COLOR="#FFFF00" LETTERSPACING="0" KERNING="0">' + xmlData.Message + '</FONT></P></TEXTFORMAT><br/>');
			dispatchEvent(new As3FGameEvent(As3FGameEvent.REQUEST));
			
			setState(true);
		}
		
		public function addToLog(htmlString:String){
			$ChatString +=  htmlString;
			$ChatLog.htmlText = $ChatString;
			$ChatLog.scrollV  = $ChatLog.numLines;
		}
		
		public function close(){
			this.visible = false;
			setState(false);
		}
		
		public function setState(pState:Boolean){
			if(pState){
				$UserChatEntryField.selectable = true;
				$UserChatEntryField.type = TextFieldType.INPUT;
				$UserChatEntryField.text = "Type here and press ENTER.";
			}else{
				stage.focus = stage;
				$UserChatEntryField.text = "";
				$UserChatEntryField.selectable = false;
				$UserChatEntryField.type = TextFieldType.DYNAMIC;
			}
		}
		
		private function consolidateNode(tx:XMLList):String{
			var n:String = tx[0].name();
			var t:String = "<" + n + ">" + "\n";
			for(var k=0; k<tx.length();k++){
				t += tx[k].children().toXMLString();
			}
			t += "</" + n + ">" + "\n";
			return t;
		}
		

		//create the textbox for input
		private function createInputBox():void {
			$UserChatEntryField = this["txtUserChatBox"];
			with ($UserChatEntryField) {
				type = TextFieldType.INPUT;
				autoSize = TextFieldAutoSize.LEFT;
				wordWrap=true;
			}
			
		}
		
		private function clearInputBox(evt:FocusEvent){
			if($UserChatEntryField.text == "Type here and press ENTER." ){
				$UserChatEntryField.text = " ";
			}
		}
		
		
		//create the textbox for output
		private function createOutputBox():void {
			with (myOutputBox) {
				autoSize = TextFieldAutoSize.LEFT;
				wordWrap=true;
			}
		}
		
		
		private function textInputCapture():void {
			input_txt = $UserChatEntryField.text;
			var str:String = $UserChatEntryField.text;
			findAnswer(str.toLowerCase());
			
			setState(false);
			dispatchEvent(new As3FGameEvent(As3FGameEvent.RESPOND));
			
			addToLog('<TEXTFORMAT LEADING="2"><P ALIGN="LEFT"><FONT COLOR="#00FF66" LETTERSPACING="0" KERNING="0"> You > '+ input_txt +'</FONT></P></TEXTFORMAT><br/>');
			TweenMax.to($msgClip, 1.5, {alpha:1, repeatDelay:1, repeat:1, yoyo:true, onComplete:tweenCompleteHandler});
			
			if($systemResponse != ""){
				addToLog($systemResponse);
				$systemResponse = "";
			}
		}
		

		private function tweenCompleteHandler(){
			addToLog( '<TEXTFORMAT LEADING="2"><P ALIGN="LEFT"><FONT COLOR="#FFFFFF" LETTERSPACING="0" KERNING="0">' + $userName + ' > '+ output_txt +'</FONT></P></TEXTFORMAT><br/>');
			if(! $isResponseFound && $command == "" ){
				addToLog('<TEXTFORMAT LEADING="2"><P ALIGN="LEFT"><FONT COLOR="#FF3300" LETTERSPACING="0" KERNING="0"> > Please check your spelling and the chat scenario with your trainer </FONT></P></TEXTFORMAT><br/>');
			}
			if($command == "exit"){
				//Done
				$command = ""; 
				dispatchEvent(new As3FGameEvent(As3FGameEvent.COMPLETE));
				ExternalInterface.call("submitChatLog", $ChatString, $userName);
			}else{
				setState(true);
				dispatchEvent(new As3FGameEvent(As3FGameEvent.REQUEST));
			}
		}

		//create the textbox for recording 
		private function CreateChatLogDisplay():void {
			$ChatLog = this["txtChatLog"]
			$ChatString = "";
			with ($ChatLog) {
				wordWrap=true;
				mouseWheelEnabled=true;
				selectable = true;
			}
			txtChatLog.selectable = true;
		}
		
		private function onKeyDown(evt:KeyboardEvent):void {
			if (evt.keyCode == Keyboard.ENTER) {
				textInputCapture();
			}
		}

		// ===============================================
		// ::: TOOLS :::
		// ===============================================

		private function findAnswer(the_str:String):void {
			var str_array:Array=this.shaveChars(the_str);
			var indexstr:int=0;
			findmatch(str_array,indexstr,my_xml.children());
		}//end of function findAnswer

		// search the xml based on text entered
		private function findmatch(str_array:Array,indexstr:int,xml:XMLList):void {
			var indexstr2:int=indexstr;
			var indexxml:int=0;
			outerLoop:for (var i:int=indexstr2; i < str_array.length; i++) {
				for (var j:int=0; j < xml.length(); j++) {
					if (str_array[i] == xml[j].name()) {
						//trace("found" + xml[j].name());
						break outerLoop;
					}//end of if 
				}//end of for1
			}
			//end of for2

			indexstr2=i;
			indexxml=j;

			if (indexstr2 == str_array.length || indexxml == xml.length()) {
				// Could not find a keyword or pattern
				$notFoundCount += 1;
				$isResponseFound = false;
				var r:Number;
				
				
				if($notFoundCount < 5){
					r = Math.floor(Math.random() * $genericXml.notFound.Response.length());
					this.output_txt =  $genericXml.notFound.Response[r];
				}else if( $notFoundCount >= 5 && $notFoundCount < 8 ){
					r = Math.floor(Math.random() * $genericXml.Angry.Response.length());
					this.output_txt =  $genericXml.Angry.Response[r];
				}else{
					this.output_txt = 'You are such a waste of time.!<br/><FONT COLOR="#FFFF00"> > user <b>'+ $userName +'</b> has left the room</FONT>';
					$command = "exit";
				}

				
				ExternalInterface.call("submitChatInput", input_txt, $userName);

			} else if (xml[indexxml].children().children() != undefined) {
				//This is a pattren
				findmatch(str_array,indexstr2,xml[indexxml].children());
			
			} else if (xml[indexxml].children().children() == undefined && xml[indexxml].text() != undefined) {
				// Found what I need
				$notFoundCount = 0;
				$isResponseFound = true;
				if( xml[indexxml].hasOwnProperty("@systemResponse")){
					$systemResponse = '<TEXTFORMAT LEADING="2"><P ALIGN="LEFT"><FONT COLOR="#FFFF00" LETTERSPACING="0" KERNING="0"> > ' + xml[indexxml].attribute("systemResponse") + '</FONT></P></TEXTFORMAT><br/>';
				}
				
				if( xml[indexxml].hasOwnProperty("@command")){
					$command = xml[indexxml].attribute("command");
				}
				//trace(xml[indexxml].text());
				this.output_txt = xml[indexxml].text();
			
			} else {
				$isResponseFound = false;
				this.output_txt="I don't know " + xml[indexxml].name() + " that is.";
			}//end of else

		}//end of function findmatch

		// removes unwanted characters
		private function shaveChars(the_str:String):Array {
			var the_strlow:String=the_str.toLowerCase();
			var str_array:Array=the_strlow.split(/\?|\.|\!|\,|\'|\"|\s+/g);
			return str_array;

		}
		//sort array of input strings on length
		private function sortstringarray(a:Array):void {
			var l:int=a.length;
			for (var i:int=0; i < l - 1; i++) {
				for (var j:int=i + 1; j < l; j++) {
					if (a[i].length < a[j].length) {
						var temp=a[j];
						a[j]=a[i];
						a[i]=temp;
					}//end of if 
				}//end of for1
			}//end of for2
		}//end of function sortstringarray

	}//end of class
}//end of package