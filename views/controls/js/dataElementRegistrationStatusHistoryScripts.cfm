<cfoutput>
	<script>
		function getDataElementRegistrationStatusHistory(theID)
		{
			http('GET', '#Application.REMOTING_ROOT#/data_element_registration_status_history/remote.cfc?method=getDataElementRegistrationStatusHistory&theDeID=' + theID, showDataElementRegistrationStatusHistory);			
		}
		
		function showDataElementRegistrationStatusHistory(result)
		{
			document.getElementById("rshCode").innerHTML = "" 	// clear out any left-behinds	
			document.getElementById("rshEnterDT").innerHTML = ""
			
			// the formatting in IE is all screwed up, and this doesn't really do anything about it...			
			// now, display the data
			for(i=0; i < result.thecode.length; i++) {				
				document.getElementById("rshCode").innerHTML += result.thecode[i] + "<br>"
				document.getElementById("rshEnterDT").innerHTML += result.enter_dt[i] + "<br>"
			}					
		}	
	</script>
</cfoutput>