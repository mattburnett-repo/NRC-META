<cfoutput>
	<script>
		function loadPersonOrganizationHistory(thePersonID)
		{
			http('GET', '#Application.REMOTING_ROOT#/person_organization_history/remote.cfc?method=getPersonOrganizationHistory&thePersonID=' + thePersonID, showPersonOrganizationHistory);
		}
		function showPersonOrganizationHistory(result) 
		{
			document.getElementById("orgName").innerHTML = "" 	// clear out any left-behinds	
			document.getElementById("enterDT").innerHTML = ""
			
			// the formatting in IE is all screwed up, and this doesn't really do anything about it...
			// now, display the data
			for(i=0; i < result.organization_id.length; i++) {				
				document.getElementById("orgName").innerHTML += result.org_name[i] + "<br>"
				document.getElementById("enterDT").innerHTML += result.enter_dt[i] + "<br>"
			}
		}
	</script>
</cfoutput>