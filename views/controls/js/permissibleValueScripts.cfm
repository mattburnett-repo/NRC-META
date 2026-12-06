<cfoutput>
	<script>		
		// ajax setters
		function setValueMeaningDescription(theVal)
		{
			http('GET', '#Application.REMOTING_ROOT#/permissible_value/remote.cfc?method=setValueMeaningDescription&theCode=#theForm.getPermissible_Value_CODE()#&theValueDomainID=#theForm.getValue_Domain_ID()#&theVal=' + theVal, noCallBack);
		}
		function setPermissibleValueBeginDT(theVal)
		{			
			http('GET', '#Application.REMOTING_ROOT#/permissible_value/remote.cfc?method=setPermissibleValueBeginDT&theCode=#theForm.getPermissible_Value_CODE()#&theValueDomainID=#theForm.getValue_Domain_ID()#&theVal=' + theVal, noCallBack);
		}
		function setPermissibleValueEndDT(theVal)
		{
			http('GET', '#Application.REMOTING_ROOT#/permissible_value/remote.cfc?method=setPermissibleValueEndDT&theCode=#theForm.getPermissible_Value_CODE()#&theValueDomainID=#theForm.getValue_Domain_ID()#&theVal=' + theVal, noCallBack);
		}
	</script>
</cfoutput>