<cfoutput>
	<script>		
		function loadEditEntity(theID)
		{
			loadAllBAS(); 
			loadAssignedBAS(theID);
			loadAllDEs();
			loadAssignedDEs(theID);
		}	
		
		// supply data to the spans in lower panel(s)
		// Business Architecture Segements
		function loadAllBAS ()
		{
			http('GET', '#Application.REMOTING_ROOT#/entity_business_architecture_segment/remote.cfc?method=getAllBAS', getAllBAS);
		}	
		function loadAssignedBAS (theEntID)
		{
			http('GET', '#Application.REMOTING_ROOT#/entity_business_architecture_segment/remote.cfc?method=getAssignedBAS&entID=' + theEntID, getAssignedBAS);
		}							
		function getAllBAS(result)
		{
			document.getElementById("allBAS").innerHTML = "" // clear out any left-behinds		
			for(i=0; i < result.thecode.length; i++) {						
				document.getElementById("allBAS").innerHTML += "<a href='javascript: assignBasToEnt(\"" + result.thecode[i] + "\")'>" + result.thename[i] + "</a><br>"				
			}					
		}	
		function getAssignedBAS(result)
		{
			document.getElementById("assignedBAS").innerHTML = "" // clear out any left-behinds		
			for(i=0; i < result.thecode.length; i++) {						
				document.getElementById("assignedBAS").innerHTML += "<a href='javascript: removeBasFromEnt(\"" + result.thecode[i] + "\")'>" + result.thename[i] + "</a><br>"				
			}					
		}			
		function assignBasToEnt(theBAScode)
		{
			http('GET', '#Application.REMOTING_ROOT#/entity_business_architecture_segment/remote.cfc?method=assignBasToEnt&entID=#theForm.getEntity_ID()#&theBasCode=' + theBAScode, getAssignedBAS);
		}
		function removeBasFromEnt(theBAScode)
		{
			http('GET', '#Application.REMOTING_ROOT#/entity_business_architecture_segment/remote.cfc?method=removeBasFromEnt&entID=#theForm.getEntity_ID()#&theBasCode=' + theBAScode, getAssignedBAS);
		}	
		// Data Elements
		function loadAllDEs ()
		{
			http('GET', '#Application.REMOTING_ROOT#/data_element/remote.cfc?method=getAllDataElements', getAllDataElements);
		}	
		function getAllDataElements(result)
		{
			document.getElementById("allDE").innerHTML = "" // clear out any left-behinds		
			for(i=0; i < result.data_element_id.length; i++) {						
				document.getElementById("allDE").innerHTML += "<a href='javascript: assignDeToEnt(" + result.data_element_id[i] + ")'>" + result.data_element_name[i] + "</a><br>"				
			}					
		}	
		function loadAssignedDEs (theEntID)
		{
			http('GET', '#Application.REMOTING_ROOT#/data_element_entity/remote.cfc?method=getEntityAssignedDataElements&theEntID=' + theEntID, getAssignedDEs);
		}	
		function getAssignedDEs(result)
		{
			document.getElementById("assignedDE").innerHTML = "" // clear out any left-behinds		
			for(i=0; i < result.data_element_id.length; i++) {						
				document.getElementById("assignedDE").innerHTML += "<a href='javascript: removeDeFromEnt(" + result.data_element_id[i] + ")'>" + result.data_element_name[i] + "</a><br>"				
			}					
		}
		function assignDeToEnt(theDeID)
		{
			http('GET', '#Application.REMOTING_ROOT#/data_element_entity/remote.cfc?method=assignDataElementToEntity&theEntID=#theForm.getEntity_ID()#&theDeID=' + theDeID, getAssignedDEs);
		}
		function removeDeFromEnt(theDeID)
		{
			http('GET', '#Application.REMOTING_ROOT#/data_element_entity/remote.cfc?method=removeDataElementFromEntity&theEntID=#theForm.getEntity_ID()#&theDeID=' + theDeID, getAssignedDEs);
		}	
		
		// onChange functions
		function setEntName(theVal)
		{			
			http('GET', '#Application.REMOTING_ROOT#/entity/remote.cfc?method=setEntityName&entID=#theForm.getEntity_ID()#&theName=' + theVal, noCallBack);
		}
		function setEntDescr(theVal)
		{
			http('GET', '#Application.REMOTING_ROOT#/entity/remote.cfc?method=setEntityDesc&entID=#theForm.getEntity_ID()#&theDesc=' + theVal, noCallBack);
		}
		function setOrigSrcCode(theVal)
		{
			http('GET', '#Application.REMOTING_ROOT#/entity/remote.cfc?method=setEntityOrigSource&entID=#theForm.getEntity_ID()#&theSourceCode=' + theVal, noCallBack);
		}
		function setInfoSysID(theVal)
		{
			http('GET', '#Application.REMOTING_ROOT#/entity/remote.cfc?method=setEntityInfoSys&entID=#theForm.getEntity_ID()#&theInfoSysID=' + theVal, noCallBack);
		}
	</script>
</cfoutput>