<cfoutput>
	<script>
		// setters
		function setValueDomainName(theVal)
		{
			http('GET', '#Application.REMOTING_ROOT#/value_domain/remote.cfc?method=setValueDomainName&theVal=' + theVal + '&valueDomainID=#theForm.getValue_Domain_ID()#', noCallBack);
		}
		function setValueDomainDescription(theVal)
		{
			http('GET', '#Application.REMOTING_ROOT#/value_domain/remote.cfc?method=setValueDomainDescription&theVal=' + theVal + '&valueDomainID=#theForm.getValue_Domain_ID()#', noCallBack);
		}	
		function setValueDomainSourceCode(theVal)
		{
			http('GET', '#Application.REMOTING_ROOT#/value_domain/remote.cfc?method=setValueDomainSourceCode&theVal=' + theVal + '&valueDomainID=#theForm.getValue_Domain_ID()#', noCallBack);
		}			
		function setValueDomainDatatype(theVal)
		{
			http('GET', '#Application.REMOTING_ROOT#/value_domain/remote.cfc?method=setValueDomainDatatype&theVal=' + theVal + '&valueDomainID=#theForm.getValue_Domain_ID()#', noCallBack);
		}
		function setValueDomainDataLength(theVal)
		{
			http('GET', '#Application.REMOTING_ROOT#/value_domain/remote.cfc?method=setValueDomainDataLength&theVal=' + theVal + '&valueDomainID=#theForm.getValue_Domain_ID()#', noCallBack);
		}
		function setValueDomainUnitOfMeasureName(theVal)
		{
			http('GET', '#Application.REMOTING_ROOT#/value_domain/remote.cfc?method=setValueDomainUnitOfMeasureName&theVal=' + theVal + '&valueDomainID=#theForm.getValue_Domain_ID()#', noCallBack);
		}
		function setValueDomainFormat(theVal)
		{
			http('GET', '#Application.REMOTING_ROOT#/value_domain/remote.cfc?method=setValueDomainFormat&theVal=' + theVal + '&valueDomainID=#theForm.getValue_Domain_ID()#', noCallBack);
		}		
			
		function valForm(theForm)	
		{
				if(theForm.permissible_value_code.value == "") {
					alert("Please select a Permissible Value.")
					theForm.permissible_value_code.focus()
					return false
				} else if(theForm.value_meaning_descr.value == "") {
					alert("Please enter a Value Meaning Description.")
					theForm.value_meaning_descr.focus()
					return false
				} else {
					return true
				} // end if theForm...
		} // end function
		
		<!--- 
		function assignPermissibleValue(theForm) 
		{	
			if(theForm.permissible_value_code.value == "") {alert("Please select a Permissible Value."); theForm.permissible_value_code.focus(); return false;}
			if(theForm.Value_Meaning_Descr.value == "") {alert("Please enter a Value Meaning Description."); theForm.Value_Meaning_Descr.focus(); return false;}
			
			var valDomID = theForm.theValueDomainID.value;
			var permValCode = theForm.permissible_value_code.value;
			var valMeanDesc = theForm.Value_Meaning_Descr.value; // URL encode this?
			var beginDate = theForm.Permissible_Value_Begin_DT.value;
			var endDate = theForm.Permissible_Value_End_DT.value;
			var theQueryString = '&valDomID=' + valDomID + '&permValCode=' + permValCode + '&valMeanDesc=' + valMeanDesc + '&beginDate=' + beginDate + '&endDate=' + endDate;
							
			// alert(theQueryString)
		
			http('GET', '#Application.REMOTING_ROOT#/permissible_value/remote.cfc?method=assignToValueDomain' + theQueryString, noCallBack)
			
			// getAssignedPermissibleValues();

			return false // so the form doesn't submit (since this is really an ajax, not a 'form submit', thing)
		}		 
		--->
	</script>
</cfoutput>