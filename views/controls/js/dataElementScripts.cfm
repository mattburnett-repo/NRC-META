<cfoutput>
	<script>
		// DON'T FORGET ABOUT THIS ONE :)
		function loadEditDataElement(theID)
		{
			getAllInformationSystems(); 
			getAssignedInformationSystems(theID);
			getAllEntities();
			getDataElementAssignedEntities(theID);
			getAllDataStewards();
			getAllPersons();
			getDataElementAssignedPersons(theID);
			getDataElementAssignedDataStewards(theID);
			getDataElementRegistrationStatusHistory(theID);
			getAssignedAliases();
			getValueDomain();
		}
		// data steward stuff
		function getAllDataStewards()
		{
			http('GET', '#Application.REMOTING_ROOT#/person/remote.cfc?method=getAllDataStewards', showAllDataStewards);
		}
		function assignDSToDataElement(theID)
		{
			http('GET', '#Application.REMOTING_ROOT#/person/remote.cfc?method=assignDSToDataElement&theDeID=#theForm.getData_Element_ID()#&theDsID=' + theID, showAssignedDataStewards);
		}
		function removeDSFromDataElement(theID)
		{
			http('GET', '#Application.REMOTING_ROOT#/person/remote.cfc?method=removeDSFromDataElement&theDeID=#theForm.getData_Element_ID()#&theDsID=' + theID, showAssignedDataStewards);
		}
		function getDataElementAssignedDataStewards(theID)
		{
			http('GET', '#Application.REMOTING_ROOT#/person/remote.cfc?method=getAssignedDataStewards&theDeID=#theForm.getData_Element_ID()#', showAssignedDataStewards);
		}
		function showAllDataStewards(result)
		{
			document.getElementById("allDS").innerHTML = "" // clear out any left-behinds		
			for(i=0; i < result.data_steward_id.length; i++) {						
				document.getElementById("allDS").innerHTML += "<a href='javascript: assignDSToDataElement(" + result.data_steward_id[i] + ")'>" + result.data_steward_name[i] + "</a><br>"				
			}				
		}
		function showAssignedDataStewards(result)
		{
			document.getElementById("assignedDS").innerHTML = "" // clear out any left-behinds		
			for(i=0; i < result.data_steward_id.length; i++) {						
				document.getElementById("assignedDS").innerHTML += "<a href='javascript: removeDSFromDataElement(" + result.data_steward_id[i] + ")'>" + result.data_steward_name[i] + "</a><br>"				
			}				
		}
		
		// person stuff
		function getAllPersons() // ... that aren't data stewards
		{
			http('GET', '#Application.REMOTING_ROOT#/person_data_element/remote.cfc?method=getAllPersons', showAllPersons);
		}			
		function getDataElementAssignedPersons(theID)
		{
			http('GET', '#Application.REMOTING_ROOT#/person_data_element/remote.cfc?method=getDataElementAssignedPersons&theDeID=' + theID, showAssignedPersons);
		}
		function showAllPersons(result)
		{
			document.getElementById("allPersons").innerHTML = "" // clear out any left-behinds		
			for(i=0; i < result.person_id.length; i++) {						
				document.getElementById("allPersons").innerHTML += "<a href='javascript: assignPersonToDataElement(" + result.person_id[i] + ")'>" + result.person_name[i] + "</a><br>"				
			}				
		}
		function showAssignedPersons(result)
		{
			document.getElementById("assignedPersons").innerHTML = "" // clear out any left-behinds		
			for(i=0; i < result.person_id.length; i++) {						
				document.getElementById("assignedPersons").innerHTML += "<a href='javascript: removePersonFromDataElement(" + result.person_id[i] + ")'>" + result.person_name[i] + "</a><br>"				
			}				
		}
		function assignPersonToDataElement(thePerID)
		{
			http('GET', '#Application.REMOTING_ROOT#/person_data_element/remote.cfc?method=assignPersonToDataElement&theDeID=#theForm.getData_Element_ID()#&thePerID=' + thePerID, showAssignedPersons);
		}
		function removePersonFromDataElement(thePerID)
		{
			http('GET', '#Application.REMOTING_ROOT#/person_data_element/remote.cfc?method=removePersonFromDataElement&theDeID=#theForm.getData_Element_ID()#&thePerID=' + thePerID, showAssignedPersons);
		}
		
		// information system stuff
		function getAllInformationSystems()
		{
			http('GET', '#Application.REMOTING_ROOT#/information_system/remote.cfc?method=getInformationSystems', showAllInformationSystems);
		}
		function getAssignedInformationSystems(theID)
		{
			http('GET', '#Application.REMOTING_ROOT#/information_system_data_element/remote.cfc?method=getInfoSysByDataElementID&theID=' + theID, showAssignedInformationSystems);
		}
		function assignInfoSysToDataElement(theIsID)
		{
			http('GET', '#Application.REMOTING_ROOT#/information_system_data_element/remote.cfc?method=assignInfoSysToDataElement&theIsID=' + theIsID + '&theDeID=#theForm.getData_Element_ID()#', showAssignedInformationSystems);
		}
		function removeInfoSysFromDataElement(theIsID)
		{
			http('GET', '#Application.REMOTING_ROOT#/information_system_data_element/remote.cfc?method=removeInfoSysFromDataElement&theIsID=' + theIsID + '&theDeID=#theForm.getData_Element_ID()#', showAssignedInformationSystems);
		}
		function showAllInformationSystems(result)
		{
			document.getElementById("allIS").innerHTML = "" // clear out any left-behinds		
			for(i=0; i < result.information_system_id.length; i++) {						
				document.getElementById("allIS").innerHTML += "<a href='javascript: assignInfoSysToDataElement(" + result.information_system_id[i] + ")'>" + result.system_name[i] + "</a><br>"				
			}	
		}			
		function showAssignedInformationSystems (result)
		{
			document.getElementById("assignedIS").innerHTML = "" // clear out any left-behinds	
			for(i=0; i < result.information_system_id.length; i++) {						
				document.getElementById("assignedIS").innerHTML += "<a href='javascript: removeInfoSysFromDataElement(" + result.information_system_id[i] + ")'>" + result.system_name[i] + "</a><br>"				
			}	
		}
		
		// alias stuff
		function getAssignedAliases()
		{			
			http('GET', '#Application.REMOTING_ROOT#/data_element/remote.cfc?method=getAssignedAliases&theDeID=#theForm.getData_Element_ID()#', showAllDataElementAliases);
		}
		function showAllDataElementAliases(result)
		{
			document.getElementById("de_alias").innerHTML = "" // clear out any left-behinds	
			for(i=0; i < result.data_element_alias_id.length; i++) {						
				document.getElementById("de_alias").innerHTML += "<a href='javascript: removeDataElementAlias(" + result.data_element_alias_id[i] + ")'>" + result.data_element_alias_name[i] + "</a><br>"				
			}
		}				
		function setDataElementAlias(theVal)
		{	
			http('GET', '#Application.REMOTING_ROOT#/data_element/remote.cfc?method=setDataElementAlias&theDeID=#theForm.getData_Element_ID()#&theVal=' + theVal, getAssignedAliases);			
		}
		function removeDataElementAlias(theVal)
		{			
			http('GET', '#Application.REMOTING_ROOT#/data_element/remote.cfc?method=removeDataElementAlias&theID=' + theVal + '&theDeID=#theForm.getData_Element_ID()#', getAssignedAliases);			
		}
				
		// ajax setters
		function setDataElementName(theVal)
		{
			http('GET', '#Application.REMOTING_ROOT#/data_element/remote.cfc?method=setDataElementName&theDeID=#theForm.getData_Element_ID()#&theVal=' + theVal, noCallBack);			
		}
		function setDataElementOriginatingSource(theVal)
		{
			http('GET', '#Application.REMOTING_ROOT#/data_element/remote.cfc?method=setDataElementOriginatingSource&theDeID=#theForm.getData_Element_ID()#&theVal=' + theVal, noCallBack);			
		}
		function setDataElementCurrentRegistrationStatusCode(theVal)
		{
			http('GET', '#Application.REMOTING_ROOT#/data_element/remote.cfc?method=setDataElementCurrentRegistrationStatusCode&theDeID=#theForm.getData_Element_ID()#&theVal=' + theVal, showDataElementRegistrationStatusHistory);						
		}		
		function setDataElementValueDomainID(theVal)
		{			
			http('GET', '#Application.REMOTING_ROOT#/data_element/remote.cfc?method=setDataElementValueDomainID&theDeID=#theForm.getData_Element_ID()#&theVal=' + theVal, noCallBack);			
		}
		function setDataElementDefinition(theVal)
		{
			http('GET', '#Application.REMOTING_ROOT#/data_element/remote.cfc?method=setDataElementDefinition&theDeID=#theForm.getData_Element_ID()#&theVal=' + theVal, noCallBack);			
		}						
		function setDataElementAuthoritativeSource(theVal)
		{
			http('GET', '#Application.REMOTING_ROOT#/data_element/remote.cfc?method=setDataElementAuthoritativeSource&theDeID=#theForm.getData_Element_ID()#&theVal=' + theVal, noCallBack);			
		}		
		
		// alias stuff is above, in it's own block
		
		function setDataElementSystemOfRecord(theVal)
		{
			http('GET', '#Application.REMOTING_ROOT#/data_element/remote.cfc?method=setDataElementSystemOfRecord&theDeID=#theForm.getData_Element_ID()#&theVal=' + theVal, noCallBack);			
		}
		function setDataElementStandardsPackageID(theVal)
		{
			http('GET', '#Application.REMOTING_ROOT#/data_element/remote.cfc?method=setDataElementStandardsPackageID&theDeID=#theForm.getData_Element_ID()#&theVal=' + theVal, noCallBack);			
		}
		function setDataElementStandardsPackageFlag(theVal)
		{
			http('GET', '#Application.REMOTING_ROOT#/data_element/remote.cfc?method=setDataElementStandardsPackageFlag&theDeID=#theForm.getData_Element_ID()#&theVal=' + theVal, noCallBack);			
		}
		function setDataElementIsDerivedFlag(theVal)
		{
			http('GET', '#Application.REMOTING_ROOT#/data_element/remote.cfc?method=setDataElementIsDerivedFlag&theDeID=#theForm.getData_Element_ID()#&theVal=' + theVal, noCallBack);			
		}
		function setDataElementIsTargetFlag(theVal)
		{
			http('GET', '#Application.REMOTING_ROOT#/data_element/remote.cfc?method=setDataElementIsTargetFlag&theDeID=#theForm.getData_Element_ID()#&theVal=' + theVal, noCallBack);			
		}
		function setDataElementIsBaselineFlag(theVal)
		{
			http('GET', '#Application.REMOTING_ROOT#/data_element/remote.cfc?method=setDataElementIsBaselineFlag&theDeID=#theForm.getData_Element_ID()#&theVal=' + theVal, noCallBack);			
		}
	</script>
</cfoutput>