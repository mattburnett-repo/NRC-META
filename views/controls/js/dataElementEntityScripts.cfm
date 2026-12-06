<cfoutput>
	<script>
		// get
		function getAllEntities()
		{			
			http('GET', '#Application.REMOTING_ROOT#/entity/remote.cfc?method=getAllEntities', showAllEntities);
		}
		function getDataElementAssignedEntities(theID)
		{
			http('GET', '#Application.REMOTING_ROOT#/data_element_entity/remote.cfc?method=getDataElementAssignedEntities&theDeID=#theForm.getData_Element_ID()#', showAssignedEntities);
		}
		
		// assign
		function assignEntityToDataElement(theID)
		{
			http('GET', '#Application.REMOTING_ROOT#/data_element_entity/remote.cfc?method=assignEntityToDataElement&theDeID=#theForm.getData_Element_ID()#&theEntId=' + theID, showAssignedEntities);
		}
		function removeEntityFromDataElement(theID)
		{
			http('GET', '#Application.REMOTING_ROOT#/data_element_entity/remote.cfc?method=removeEntityFromDataElement&theDeID=#theForm.getData_Element_ID()#&theEntId=' + theID, showAssignedEntities);
		}
		
		//show
		function showAllEntities(result)
		{
			document.getElementById("allEnt").innerHTML = "" // clear out any left-behinds		
			for(i=0; i < result.entity_id.length; i++) {						
				document.getElementById("allEnt").innerHTML += "<a href='javascript: assignEntityToDataElement(" + result.entity_id[i] + ")'>" + result.entity_name[i] + "</a><br>"				
			}					
		}	
		
		function showAssignedEntities(result)
		{
			document.getElementById("assignedEnt").innerHTML = "" // clear out any left-behinds		
			for(i=0; i < result.entity_id.length; i++) {						
				document.getElementById("assignedEnt").innerHTML += "<a href='javascript: removeEntityFromDataElement(" + result.entity_id[i] + ")'>" + result.entity_name[i] + "</a><br>"				
			}					
		}	
	</script>
</cfoutput>