<cfoutput>
	<script>
		function loadEditPerson(theID)
		{
			loadAllPersonTypes();
			loadAssignedPersonTypes(theID);
			loadAllDataElements();
			loadPersonAssignedDataElements(theID);
			loadPersonOrganizationHistory(theID);
		}
		
		// related data element data
		function loadAllDataElements()
		{
			http('GET', '#Application.REMOTING_ROOT#/person_data_element/remote.cfc?method=getAllDataElements', showAllDataElements);
		}
		function loadPersonAssignedDataElements(thePerID)
		{
			http('GET', '#Application.REMOTING_ROOT#/person_data_element/remote.cfc?method=getPersonAssignedDataElements&thePerID=#theForm.getPerson_ID()#', showAssignedDataElements);
		}
		function showAllDataElements(result)
		{
			document.getElementById("allDE").innerHTML = "" // clear out any left-behinds		
			for(i=0; i < result.data_element_id.length; i++) {						
				document.getElementById("allDE").innerHTML += "<a href='javascript: assignDataElementToPerson(" + result.data_element_id[i] + ")'>" + result.data_element_name[i] + "</a><br>"				
			}
		}
		function showAssignedDataElements(result)
		{
			document.getElementById("assignedDE").innerHTML = "" // clear out any left-behinds		
			for(i=0; i < result.data_element_id.length; i++) {						
				document.getElementById("assignedDE").innerHTML += "<a href='javascript: removeDataElementFromPerson(" + result.data_element_id[i] + ")'>" + result.data_element_name[i] + "</a><br>"				
			}
		}
		
		function assignDataElementToPerson(theDeID)
		{
			http('GET', '#Application.REMOTING_ROOT#/person_data_element/remote.cfc?method=assignDataElementToPerson&thePerID=#theForm.getPerson_ID()#&theDeID=' + theDeID, showAssignedDataElements);
		}
		function removeDataElementFromPerson(theDeID)
		{
			http('GET', '#Application.REMOTING_ROOT#/person_data_element/remote.cfc?method=removeDataElementFromPerson&thePerID=#theForm.getPerson_ID()#&theDeID=' + theDeID, showAssignedDataElements);
		}
		// ajax stuff for edit page
		function setPersonFirstName(theVal)
		{			
			http('GET', '#Application.REMOTING_ROOT#/person/remote.cfc?method=setPersonFirstName&thePersonID=#theForm.getPerson_ID()#&theVal=' + theVal, noCallBack);
		}
		function setPersonMiddleInitial(theVal)
		{
			http('GET', '#Application.REMOTING_ROOT#/person/remote.cfc?method=setPersonMiddleInitial&thePersonID=#theForm.getPerson_ID()#&theVal=' + theVal, noCallBack);
		}
		function setPersonLastName(theVal)
		{
			http('GET', '#Application.REMOTING_ROOT#/person/remote.cfc?method=setPersonLastName&thePersonID=#theForm.getPerson_ID()#&theVal=' + theVal, noCallBack);
		}
		function setPersonCurrentOrganization(theVal)
		{
			http('GET', '#Application.REMOTING_ROOT#/person/remote.cfc?method=setPersonCurrentOrganization&thePersonID=#theForm.getPerson_ID()#&theVal=' + theVal, showPersonOrganizationHistory);
		}
		function setPersonPhoneNumber(theVal)
		{
			http('GET', '#Application.REMOTING_ROOT#/person/remote.cfc?method=setPersonPhoneNumber&thePersonID=#theForm.getPerson_ID()#&theVal=' + theVal, noCallBack);
		}
		function setPersonLevel(theVal)
		{
			http('GET', '#Application.REMOTING_ROOT#/person/remote.cfc?method=setPersonLevel&thePersonID=#theForm.getPerson_ID()#&theVal=' + theVal, noCallBack);
		}
	</script>
</cfoutput>