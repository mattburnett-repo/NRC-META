<cfoutput>
	<script>
		function setRegistrationStatusRefName(theVal)
		{			
			http('GET', '#Application.REMOTING_ROOT#/registration_status_ref/remote.cfc?method=setRegistrationStatusRefName&theCode=#theForm.getRegistration_Status_CODE()#&theVal=' + theVal, noCallBack);
		}
		
		function setRegistrationStatusRefActiveFlag(theVal)
		{			
			http('GET', '#Application.REMOTING_ROOT#/registration_status_ref/remote.cfc?method=setRegistrationStatusRefActiveFlag&theCode=#theForm.getRegistration_Status_CODE()#&theVal=' + theVal, noCallBack);
		}
	</script>
</cfoutput>