<cfoutput>
	<script>
		function loadAllPersonTypes()
		{
			http('GET', '#Application.REMOTING_ROOT#/person_person_type/remote.cfc?method=getAllPersonTypes', showAllPersonTypes);
		}
		function loadAssignedPersonTypes(thePersonID)
		{
			http('GET', '#Application.REMOTING_ROOT#/person_person_type/remote.cfc?method=getAssignedPersonTypes&thePersonID=' + thePersonID, showAssignedPersonTypes);
		}
		function showAllPersonTypes(result)
		{
			document.getElementById("allType").innerHTML = "" // clear out any left-behinds		
			for(i=0; i < result.person_type_code.length; i++) {						
				document.getElementById("allType").innerHTML += "<a href='javascript: assignTypeToPerson(\"" + result.person_type_code[i] + "\")'>" + result.person_type_name[i] + "</a><br>"				
			}	
		}
		function showAssignedPersonTypes(result)
		{
			document.getElementById("assignedType").innerHTML = "" // clear out any left-behinds		
			for(i=0; i < result.person_type_code.length; i++) {						
				document.getElementById("assignedType").innerHTML += "<a href='javascript: removeTypeFromPerson(\"" + result.person_type_code[i] + "\", #theForm.getPerson_ID()#)'>" + result.person_type_name[i] + "</a><br>"				
			}	
		}
		function assignTypeToPerson(theVal)
		{
			http('GET', '#Application.REMOTING_ROOT#/person_person_type/remote.cfc?method=assignTypeToPerson&thePersonID=#theForm.getPerson_ID()#&theVal=' + theVal, showAssignedPersonTypes);
		}
		function removeTypeFromPerson(theVal)
		{
			http('GET', '#Application.REMOTING_ROOT#/person_person_type/remote.cfc?method=removeTypeFromPerson&thePersonID=#theForm.getPerson_ID()#&theVal=' + theVal, showAssignedPersonTypes);
		}
	</script>
</cfoutput>