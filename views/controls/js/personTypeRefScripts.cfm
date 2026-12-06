<cfoutput>
	<script>
		function setPersonTypeRefName(theVal)
		{			
			http('GET', '#Application.REMOTING_ROOT#/person_type_ref/remote.cfc?method=setPersonTypeRefName&theCode=#theForm.getPerson_Type_CODE()#&theVal=' + theVal, noCallBack);
		}
		
		function setPersonTypeRefActiveFlag(theVal)
		{			
			http('GET', '#Application.REMOTING_ROOT#/person_type_ref/remote.cfc?method=setPersonTypeRefActiveFlag&theCode=#theForm.getPerson_Type_CODE()#&theVal=' + theVal, noCallBack);
		}
	</script>
</cfoutput>