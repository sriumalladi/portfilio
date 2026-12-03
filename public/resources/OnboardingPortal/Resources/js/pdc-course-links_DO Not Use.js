// JavaScript Document

// Created By Prasanth Bhanu on 23rd April 2015. 
//For linking PDC coures Resources from OMD portal

function openResource(resID){
				switch(Number(resID)){
					case 0:
						// Open Additional Resources SharePoint Link from 'Resources.fla'
						window.open("https://sharepoint.convergys.com/sites/cmtldvpt/addl_resource/SitePages/additional_resources.html","_blank","toolbar=yes, scrollbars=yes, location=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 1:
						// Open Standard Operating Procedures from 'sop.fla'
						window.open("https://sharepoint.convergys.com/sites/opsdocs/default.aspx","_blank","toolbar=yes, scrollbars=yes, location=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 2:
						// Download journal from  'journal.fla'
						window.open("resources/TL_Onboarding_Journal_TL_Edition.pdf","_blank","toolbar=yes, scrollbars=yes, location=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 3:
						// MyConvergys Portal from TL_jnl_page5.fla
						window.open("https://my.convergys.com/portal/dt","_blank","toolbar=yes, scrollbars=yes, location=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 4:
						// QuickConnect from TL_jnl_page5.fla
						window.open("https://quickconnect.convergys.com/","_blank","toolbar=yes, scrollbars=yes, location=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 5:
						// Global Operating Model (GOM)  from TL_jnl_page5.fla
						window.open("https://sharepoint.convergys.com/sites/gom/SitePages/Welcome.aspx","_blank","toolbar=yes, scrollbars=yes, location=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 6:
						//Global Process Solutions (GPS)  from TL_jnl_page5.fla
						window.open("https://sharepoint.convergys.com/sites/opsdocs/default.aspx","_blank","toolbar=yes, scrollbars=yes, location=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 7:
						//Convergys Leadership Development SharePoint site  from TL_jnl_page5.fla
						window.open("https://sharepoint.convergys.com/sites/cmtldvpt/","_blank","toolbar=yes, scrollbars=yes, location=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 8:
						//Glossary / Acronym list  from TL_jnl_page5.fla
						window.open("https://sharepoint.convergys.com/sites/gom/Lists/Acronyms/AllItems.aspx","_blank","toolbar=yes, scrollbars=yes, location=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 9:
						// Convergys Leaders as Coaches  from TL_jnl_page5.fla
						window.open("https://sharepoint.convergys.com/sites/cmtldvpt/CLC/","_blank","toolbar=yes, scrollbars=yes, location=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 10:
						// Download OM version of journal from  'TL_journal.fla'
						window.open("resources/TL_Onboarding_Journal_Manager_Edition.pdf","_blank","toolbar=yes, scrollbars=yes, location=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 11:
						// Download Check List PDF from 'TL_journal.fla'
						window.open("resources/CheckLists_Journal_Manager_Edition.pdf","_blank","toolbar=yes, scrollbars=yes, location=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 12:
						//ASk the Experts || Open Additional Resources SharePoint Link from 'Resources.fla'
						window.open("https://sharepoint.convergys.com/sites/cmtldvpt/addl_resource/AskTheExperts/","_blank","toolbar=yes, scrollbars=yes, location=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 13:
						//Building Learders || Open Additional Resources SharePoint Link from 'Resources.fla'
						window.open("https://sharepoint.convergys.com/sites/cmtldvpt/BuildingLeaders/","_blank","toolbar=yes, scrollbars=yes, location=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 14:
						//GOM || Open Additional Resources SharePoint Link from 'Resources.fla'
						window.open("https://sharepoint.convergys.com/sites/gom/","_blank","toolbar=yes, scrollbars=yes, location=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 15:
						//GPS || Open Additional Resources SharePoint Link from 'Resources.fla'
						window.open("https://sharepoint.convergys.com/sites/opsdocs/","_blank","toolbar=yes, scrollbars=yes, location=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 16:
						//Skill Pack || Open Additional Resources SharePoint Link from 'Resources.fla'
						window.open("https://sharepoint.convergys.com/sites/cmtldvpt/addl_resource/SitePages/Skill%20Pack.aspx","_blank","toolbar=yes, scrollbars=yes, location=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 17:
						//Ops Connect  || Open Additional Resources SharePoint Link from 'Resources.fla'
						window.open("https://sharepoint.convergys.com/sites/cmtldvpt/addl_resource/SitePages/Ops_Connect.aspx","_blank","toolbar=yes, scrollbars=yes, location=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 18:
						//Home Agent Only: Home Agent Process Solutions SharePoint  || Open Additional Resources SharePoint Link from 'Resources.fla'
						window.open("https://sharepoint.convergys.com/sites/homeagent/default.aspx","_blank","toolbar=yes, scrollbars=yes, location=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 19:
						// Download OM journal from  'OM_journal'
						window.open("resources/OM_Onboarding_Journal_OM_Edition.pdf","_blank","toolbar=yes, scrollbars=yes, location=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 20:
						// Download OM journal SOM Edition from  'OM_journal' NEED to GET NEW PDF***
						window.open("resources/OM_Onboarding_Journal_SOM-Site_Director_Edition.pdf","_blank","toolbar=yes, scrollbars=yes, location=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 21:
						// Download SOM journal SOM Edition from  'SM/SM_journal'
						window.open("resources/SOM_Onboarding_Journal_SOM_Edition.pdf","_blank","toolbar=yes, scrollbars=yes, location=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 22:
						// Download SOM journal SD Edition from  'SL/SM_journal'
						window.open("resources/SOM_Onboarding_Journal_SD_Edition.pdf","_blank","toolbar=yes, scrollbars=yes, location=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 23:
						// Download SOM Checklist SD Edition from  'SL/SM_journal'
						window.open("resources/SD_Checklist_and_Forms_for_SOM_Onboarding.pdf","_blank","toolbar=yes, scrollbars=yes, location=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 24:
						// Download OM Checklist SOM Edition from  'SM/OM_journal'
						window.open("resources/SOM_Checklists_and_Forms_for_OM_Onboarding.pdf","_blank","toolbar=yes, scrollbars=yes, location=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
				}
			}
		
			function openCourse(courseId){
			//alert("courseId : "+courseId);
				switch(Number(courseId)){
					case 0:
						//Open course TLD - Convergys Global Operations - How Do I Fit
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=custld010055_ORG&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 1:
						//TLD – Onboarding to Convergys and TL Role
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=custldcentx010015&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 2:
						//TLD – Global Process Solutions
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=custld010019_ORG&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 3:
						//Home Agent Only – Providing Technology Support to Home Agents
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=cusha010022_default_org&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 4:
						//TLD – QuickConnect
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=custld010015_ORG&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 5:
						//Home Agent – QuickConnect
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=cusha010007_default_org&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 6:
						//Home Agent – Tools
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=cusha010013_default_org&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 7:
						//TLD – Global HR Policy
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=custld010024_ORG&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 8:
						//CMG-023-ESTARTCVG AGENT DAILY TIMEKEEPING
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=cvgtqid023_org&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 9:
						//eSTART Staff Training 
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=EST08112010&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 10:
						//eSTARTCVG Staff Training Module XII - Timekeeping Management Visual Walkthrough 
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=estartcvg010002_org&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 11:
						//TLD – Introduction to Support Groups
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=custld010031pub_ORG&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 12:						   
						//VerintBasicTraining    
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=cvgver005_ORG&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 13:
						//Verint Basic Training (Evaluations Only)
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=cvgver006_ORG&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 14:
						//TLD – Manager Observation Form
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=custld010050_ORG&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 15:
						//TLD – eCoaching
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=custld010017pub_v2_ORG&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 16:
						//TLD – Managing Performance Through Effective Communication
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=custldcentx010016&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 17:
						//Skill Pack - Listening and Empathy 
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=SPLWE-001&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 18:
						//TLD – iMDS – Level 1
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=custld010002_ORG&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 19:					
						//TLD – CMS – Level 1
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=custld010008_ORG&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 20:
						//TLD – IEX Level 1           
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=custld010012_ORG&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 21:
						//•	TLD – CRDB                               
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=custld010010_ORG&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 22:
						//TLD – Time Management
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=custld010051_ORG&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 23:
						//Home Agent – Time Management from a Home Agent Perspective
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=cusha010018_default_org&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 24:
						//Skill Pack – Time Management
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=SPTM_0212&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 25:
						//TLD – Understanding Convergys Financials
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=custld010003_ORG&XRootOrgId=Convergys ","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 26:
						//TLD – Metrics, Financials, and the Contract
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=custld010052_ORG&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 27:
						//TLD – FCR – Level 1
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=custld010013_ORG&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 28:
						//TLD – Managing Performance by Establishing Accountability
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=custld010026_ORG&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 29:
						//TLD - Managing Performance by Building and Sustaining Trust
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=custld010032_ORG&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 30:
						//TLD – iMDS - Level 2
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=custld010007_ORG&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 31:
						//TLD – IEX Level 2
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=custld010035_ORG&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 32:
						//TLD – Handling Escalated Calls
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=custld010030_ORG&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 33:
						//TLD – Agent Separation Process
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=custld010028_ORG&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 34:
						//Home Agent – Virtual Termination and Resignation
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=cuscvg010083_ORG&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 35:
						//Home Agent – The SMS Ticketing System
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=cusha010011_default_org&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 36:
						//TLD – The Power of Questions
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=custld010038_ORG&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 37:
						//TLD – Situational Coaching 
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=custld010036_ORG&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 38:
						//TLD – iMDS – Level 3
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=custld010011_ORG&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 39:
						//TLD – IEX – Level 3 
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=custld010027_ORG&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 40:
						//Skill Pack: Performance Management 
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=SPPM120620120608&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 41:
						//TLD – Goals, Plan, Achieve                            
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=custld010054pub_ORG&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 42:
						//Skill Pack: TL Competencies and Development Plans
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=SkillPack010001&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 43:
						//Home Agent – Leadership Competencies for a Virtual Environment
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=cusha010008_default_org&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 44:
						//TLD – Root Cause Analysis 
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=custld010037_ORG&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 45:
						//TLD – Clear, Concise, and Effective Writing  
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=custldcentx010017&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 46:
						//Skill Pack – Conflict Management 
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=SkillPack010002&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 47:
						//Skill Pack – Managing Change 
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=SkillPack010008&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 48:
						//**SP LIKNK ** Global Operating Model (GOM) Tutorial  								
						window.open("https://sharepoint.convergys.com/sites/gom/SitePages/Welcome.aspx","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 49:
						//**SP LIKNK ** Operations SOP – OM and Above – Triad Sessions – Non eCoaching Programs
						window.open("https://sharepoint.convergys.com/sites/opsdocs/default.aspx","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 50:
						//**SP LIKNK ** eCoaching TL Job Aid – App Library – Agent Productivity
						window.open("https://sharepoint.convergys.com/sites/opsdocs/default.aspx","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 51:
						//**SP LIKNK ** eCoaching – Job Aid – Progressive Counseling Aid 
						window.open("https://sharepoint.convergys.com/sites/opsdocs/default.aspx","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 52:
						//**SP LIKNK ** Ask the Expert – 
						window.open("https://sharepoint.convergys.com/sites/cmtldvpt/","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 53:
						//**SP LIKNK ** Metrics SOP – AP – Managing Agent Productivity
						window.open("https://sharepoint.convergys.com/sites/opsdocs/default.aspx","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 54:
						//**SP LIKNK ** Ask the Expert – What is Net Throughput?
						window.open("https://sharepoint.convergys.com/sites/cmtldvpt/","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 55:
						//**SP LIKNK ** Program Mastery SOPs
						window.open("https://sharepoint.convergys.com/sites/opsdocs/default.aspx","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 56:
						//**SP LIKNK ** Profile Management – Job Aid – HRSC – Employee Data Change
						window.open("https://sharepoint.convergys.com/sites/opsdocs/default.aspx","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 57:
						//**SP LIKNK ** Profile Management – Job Aid – HRSC – Setting Up a Delegate
						window.open("https://sharepoint.convergys.com/sites/opsdocs/default.aspx","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 58:
						//**SP LIKNK ** Profile Management – Job Aid – HRSC – Employee Termination
						window.open("https://sharepoint.convergys.com/sites/opsdocs/default.aspx","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 59:
						// TLD – The SMS Ticketing System addedd on 1/30/15
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=custld070007_Org&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 60:
						//**SP LIKNK ** Building Leaders – Change Management Part 1: Learning to Successfully Manage Change
						//window.open("https://sharepoint.convergys.com/sites/opsdocs/default.aspx","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 61:
						//**SP LIKNK ** Building Leaders – Change Management Part 2: Leading Others Through Change
						//window.open("https://sharepoint.convergys.com/sites/opsdocs/default.aspx","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 62:
						//**SP LIKNK ** TLD – Understanding Workforce Management and the Staffing Process
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=custld010053pub_ORG&XRootOrgId=Convergys ","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 63:
						//**SP LIKNK ** Ask the Expert – Coaching – The Challenging Conversation Model
						window.open("https://sharepoint.convergys.com/sites/cmtldvpt/","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 64:
						// Skill Pack – Collaboration
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=SPC-001&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 65:
						// Skill Pack – Meeting Management
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=SkillPack010007&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 66:
						// Skill Pack – Managing Virtual Teams
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=SPMVT-001&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 67:
						// Skill Pack – Team Building for Team Leaders
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=SPTBTL-001&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 68:
						// Skill Pack – Winning Support from Your Colleagues
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=SkillPack010005&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 69:
						// Skill Pack – Working Through Difficult Conversations
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=SPWTDC-001&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 70:
						// Skill Pack – Building Interviewing Skills
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=SkillPack010009&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 71:
						// Skill Pack – Dignity and Respect
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=SkillPack010006&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 72:
						// The Leadership Development Channel, Human Resources
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=Books24x7&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 73:
						//**SP LIKNK ** BLANK
						//window.open("https://sharepoint.convergys.com/sites/opsdocs/default.aspx","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 74:
						// The Leadership Development Channel, Personal Effectiveness
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=Books24x7&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 75:
						// GOM Learning Series
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=cusgom010002_ORG&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 76:
						//**SP LIKNK ** BLANK
						//window.open("https://sharepoint.convergys.com/sites/opsdocs/default.aspx","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 77:
						//**SP LIKNK ** Microsoft Office Suite Online Tutorials 
						window.open("http://www.gcflearnfree.org/office","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 78:
						//**SP LIKNK ** Intro to Outlook 2013
						window.open("http://office.microsoft.com/en-us/outlook-help/training-courses-for-outlook-2013-HA104032127.aspx","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 79:
						//**SP LIKNK ** Intro to Excel 2013
						window.open("http://office.microsoft.com/en-us/excel-help/training-courses-for-excel-2013-HA104032083.aspx","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 80:
						//**SP LIKNK ** Ask the Experts: Outlook Client / Outlook Web Email
						window.open("https://sharepoint.convergys.com/sites/cmtldvpt/","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 81:
						//**SP LIKNK ** Home Agent – Introduction 
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=cusha010001_default_org&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 82:
						//**SP LIKNK ** Home Agent – SharePoint 
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=cusha010024_default_org&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 83:
						//**SP LIKNK ** Home Agent – What Makes a Successful Home Agent Employee? 
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=cusha010002_default_org&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 84:
						//**SP LIKNK ** Home Agent –Being Managed in a Virtual Team
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=cusha010003_default_org&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 85:
						//**SP LIKNK ** Home Agent – The Home Agent Technology Platform
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=cusha010005_default_org&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break
					case 86:
						//**SP LIKNK ** Home Agent – Internet and VOIP Fundamentals
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=cusha010006_default_org&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break
					case 87:
						//**SP LIKNK ** Home Agent –Communication in a Home Agent Environment
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=cusha010004_default_org&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 88:
						//TLD – Net Throughput NEED TO UPDATE THE LINK BELOW                        
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=custld010060_ORG&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;				
					case 89:
						//                        
						//window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=custld010060_ORG&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 90:
						//                        
						//window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=custld010060_ORG&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 91:
						// eCoaching OM to Executive Job Aid – Audit – Enter and Search.                       
						window.open("https://sharepoint.convergys.com/sites/opsdocs/default.aspx","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 92:
						// Ask the Expert – How do I use the eCoaching Usage report?                       
						window.open("https://sharepoint.convergys.com/sites/cmtldvpt/","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 93:
						//   Service Desk Procedures                        
						window.open("https://sharepoint.convergys.com/sites/opsdocs/default.aspx","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 94:
						//Site Operating Plan                         
						window.open("https://sharepoint.convergys.com/sites/gom/SitePages/Welcome.aspx","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 95:
						//COMING SOON   OMD – The Client/Vendor Relationship                                
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=cuscvr0100222_org&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 96:
						// OMD – Accountability   3/2/15                      
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=cusacc0100011_org&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 97:
						// Coming Soon Critical Skills for Leaders – Leadership                       
						//window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=custld010060_ORG&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 98:
						//        Coming Soon Home Agent – Navigating the Agent Desktop RAVE  
						//window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=custld010060_ORG&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 99:
						//  New Hire Convergys Code of Business Conduct and Ethics Training                      
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=cuscvg010081_ORG&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 100:
						//  OMD Convergys Global Operations – How Do I Fit in?                      
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=custld010063_ORG&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 101:
						//  OMD – Onboarding to Convergys and OM Role                       
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=cusomd010001_ORG&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 102:
						// Ask the Expert – How do I use the iMDS At Your Fingertips report?....                       
						window.open("https://sharepoint.convergys.com/sites/cmtldvpt/","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 103:
						// Global Process Solutions (GPS) SharePoint Site - Time Keeping and Leave Management                       
						window.open("https://sharepoint.convergys.com/sites/opsdocs/default.aspx","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 104:
						// Global Process Solutions (GPS) SharePoint Site - Quality – Additional GPS Resources                       
						window.open("https://sharepoint.convergys.com/sites/opsdocs/default.aspx","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 105:
						// Global Process Solutions (GPS) SharePoint Site - Coaching Tools                       
						window.open("https://sharepoint.convergys.com/sites/opsdocs/default.aspx","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 106:
						// Global Process Solutions (GPS) SharePoint Site - Profile Management - Additional GPS Resource                       
						window.open("https://sharepoint.convergys.com/sites/opsdocs/default.aspx","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 107:
						// Global Process Solutions (GPS) SharePoint Site - CMS Additional GPS Resources                       
						window.open("https://sharepoint.convergys.com/sites/opsdocs/default.aspx","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 108:
						// Global Process Solutions (GPS) SharePoint Site - TotalView IEX – Additional GPS Resources                       
						window.open("https://sharepoint.convergys.com/sites/opsdocs/default.aspx","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 109:
						// Global Process Solutions (GPS) SharePoint Site - Time Management - Additional GPS Resources                       
						window.open("https://sharepoint.convergys.com/sites/opsdocs/default.aspx","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 110:
						// Global Process Solutions (GPS) SharePoint Site - Workforce Management – Additional GPS Resources                       
						window.open("https://sharepoint.convergys.com/sites/opsdocs/default.aspx","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 111:
						// Complete a Talent Profile                    
						window.open("https://my.convergys.com/portal/dt","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
						
					case 112:
						//2015 New Hire Convergys Code of Business Conduct and Ethics Training 
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=cuscvg010106_ORG&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
						
					case 113:
						//**2015 SP LIKNK ** Convergys Privacy and Security Awareness Training 
						window.open("https://my.convergys.com/pdcredir/PdcRedirect?Page=CourseInfo&XID=cuscvg010105_ORG&XRootOrgId=Convergys","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 114:
						//Welcome to Convergys Video
						window.open("https://sharepoint.convergys.com/sites/gom/GOM%20Wiki/NewHireOrientation_Agenda.aspx","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 115:
						//Coming Soon Ask the Expert – How do I use eStart? 
						window.open("https://sharepoint.convergys.com/sites/cmtldvpt/","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 116:
						//GOM > Site Success Plan 
						window.open("https://sharepoint.convergys.com/sites/gom/SitePages/Welcome.aspx","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
					case 117:
						//Workday – Getting Started 
						alert("open");
						window.open("https://pdc.convergys.com/app/servlet/goTo?Page=CourseInfo&DirectLinkID=3511421","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;						
					case 118:
						//Workday - Introduction
						window.open("https://pdc.convergys.com/app/servlet/goTo?Page=CourseInfo&DirectLinkID=3422817","_blank","toolbar=yes, scrollbars=yes, resizable=yes, top=0, left=0, width=800, height=600");
						break;
				}
			}
			