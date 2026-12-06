<cfoutput>
	<script>
		function loadEditInformationSystem(theID)
		{
			getAllDataElements(); 
			getAssignedDataElements(theID);
		}
		
		// data element stuff
		function getAllDataElements()
		{
			http('GET', '#Application.REMOTING_ROOT#/information_system_data_element/remote.cfc?method=getAllDataElements', showAllDataElements);
		}
		function showAllDataElements(result)
		{
			document.getElementById("allDE").innerHTML = "" // clear out any left-behinds		
			for(i=0; i < result.data_element_id.length; i++) {						
				document.getElementById("allDE").innerHTML += "<a href='javascript: assignDataElementToInfoSys(" + result.data_element_id[i] + ", #theForm.getInformation_System_ID()#)'>" + result.data_element_name[i] + "</a><br>"				
			}	
		}
		function showAssignedDataElements(result)
		{
			document.getElementById("assignedDE").innerHTML = "" // clear out any left-behinds		
			for(i=0; i < result.data_element_id.length; i++) {						
				document.getElementById("assignedDE").innerHTML += "<a href='javascript: removeDataElementFromInfoSys(" + result.data_element_id[i] + ", #theForm.getInformation_System_ID()#)'>" + result.data_element_name[i] + "</a><br>"				
			}	
		}
		function getAssignedDataElements(theID)
		{
			http('GET', '#Application.REMOTING_ROOT#/information_system_data_element/remote.cfc?method=getDataElementByInfoSysID&theID=' + theID, showAssignedDataElements);
		}				
		function assignDataElementToInfoSys(theDeID, theIsID)
		{
			http('GET', '#Application.REMOTING_ROOT#/information_system_data_element/remote.cfc?method=assignDataElementToInfoSys&theDeID=' + theDeID + '&theIsID=' + theIsID, showAssignedDataElements);
		}
		function removeDataElementFromInfoSys(theDeID, theIsID)
		{
			http('GET', '#Application.REMOTING_ROOT#/information_system_data_element/remote.cfc?method=removeDataElementInfoSys&theDeID=' + theDeID + '&theIsID=' + theIsID, showAssignedDataElements);
		}
		
		// set
		function setInfoSysName(theVal)
		{
			http('GET', '#Application.REMOTING_ROOT#/information_system/remote.cfc?method=setInfoSysName&theIsID=#theForm.getInformation_System_ID()#&theVal=' + theVal, noCallBack);
		}
		function setInfoSysDesc(theVal)
		{
			http('GET', '#Application.REMOTING_ROOT#/information_system/remote.cfc?method=setInfoSysDesc&theIsID=#theForm.getInformation_System_ID()#&theVal=' + theVal, noCallBack);
		}
		function setInfoSysSource(theVal)
		{
			http('GET', '#Application.REMOTING_ROOT#/information_system/remote.cfc?method=setInfoSysSource&theIsID=#theForm.getInformation_System_ID()#&theVal=' + theVal, noCallBack);
		}
		function setInfoSysSystemNumber(theVal)
		{
			http('GET', '#Application.REMOTING_ROOT#/information_system/remote.cfc?method=setInfoSysSystemNumber&theIsID=#theForm.getInformation_System_ID()#&theVal=' + theVal, noCallBack);
		}
		function setNRCsystemFlag(theVal)
		{
			http('GET', '#Application.REMOTING_ROOT#/information_system/remote.cfc?method=setNRCsystemFlag&theIsID=#theForm.getInformation_System_ID()#&theVal=' + theVal, noCallBack);
		}					
	</script>
</cfoutput>