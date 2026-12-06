<cfoutput>
	<script>
		function loadEditOrganization()
		{
			loadAllPersons();
			loadOrganizationAssignedPersons(#theForm.getOrganization_ID()#);
			
		}
		
		function loadAllPersons()
		{
			http('GET', '#Application.REMOTING_ROOT#/organization/remote.cfc?method=getAllPersons', showAllPersons);
		}
		function loadOrganizationAssignedPersons(theOrgID)
		{
			http('GET', '#Application.REMOTING_ROOT#/organization/remote.cfc?method=getOrganizationAssignedPersons&theOrgID=' + theOrgID, showAssignedPersons);
		}	
		
		function showAllPersons(result) 
		{
			document.getElementById("allPerson").innerHTML = "" // clear out any left-behinds		
			for(i=0; i < result.person_id.length; i++) {						
				document.getElementById("allPerson").innerHTML += "<a href='javascript: assignPersonToOrganization(" + result.person_id[i] + ")'>" + result.person_name[i] + "</a><br>"				
			}	
		}
		function showAssignedPersons(result) 
		{
			document.getElementById("assignedPerson").innerHTML = "" // clear out any left-behinds		
			for(i=0; i < result.person_id.length; i++) {						
				document.getElementById("assignedPerson").innerHTML += "<a href='javascript: removePersonFromOrganization(" + result.person_id[i] + ")'>" + result.person_name[i] + "</a><br>"				
			}	
		}		
		
		function assignPersonToOrganization(thePerID)
		{
			http('GET', '#Application.REMOTING_ROOT#/organization/remote.cfc?method=assignPersonToOrganization&theOrgID=#theForm.getOrganization_ID()#&thePerID=' + thePerID, showAssignedPersons);
		}
		function removePersonFromOrganization(thePerID)
		{
			http('GET', '#Application.REMOTING_ROOT#/organization/remote.cfc?method=removePersonFromOrganization&theOrgID=#theForm.getOrganization_ID()#&thePerID=' + thePerID, showAssignedPersons);
		}
		
		// ajax stuff
		function setOrganizationName(theVal)
		{
			http('GET', '#Application.REMOTING_ROOT#/organization/remote.cfc?method=setOrganizationName&theOrgID=#theForm.getOrganization_ID()#&theVal=' + theVal, noCallBack);
		}
		function setOrganizationType(theVal)
		{
			http('GET', '#Application.REMOTING_ROOT#/organization/remote.cfc?method=setOrganizationType&theOrgID=#theForm.getOrganization_ID()#&theVal=' + theVal, noCallBack);
		}
		function setOrganizationDescription(theVal)
		{
			http('GET', '#Application.REMOTING_ROOT#/organization/remote.cfc?method=setOrganizationDescription&theOrgID=#theForm.getOrganization_ID()#&theVal=' + theVal, noCallBack);
		}
		function setOrganizationLevel(theVal)
		{
			http('GET', '#Application.REMOTING_ROOT#/organization/remote.cfc?method=setOrganizationLevel&theOrgID=#theForm.getOrganization_ID()#&theVal=' + theVal, noCallBack);
		}
		function setOrganizationComments(theVal)
		{
			http('GET', '#Application.REMOTING_ROOT#/organization/remote.cfc?method=setOrganizationComments&theOrgID=#theForm.getOrganization_ID()#&theVal=' + theVal, noCallBack);
		}
		function setOrganizationRegistrationAuthorityFlag(theVal)
		{
			http('GET', '#Application.REMOTING_ROOT#/organization/remote.cfc?method=setOrganizationRegistrationAuthorityFlag&theOrgID=#theForm.getOrganization_ID()#&theVal=' + theVal, noCallBack);
		}
	</script>
</cfoutput>