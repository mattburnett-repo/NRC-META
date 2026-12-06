<cfcomponent name="remote" extends="META.model.baseRemote">	
	<cffunction name="getAllBAS" access="remote" returntype="query">
		<cfquery name="q1" datasource="#application.dsn#">
			SELECT Business_Architecture_Segment_CODE AS theCode, Business_Architecture_Segment_Name AS theName
			FROM Business_Architecture_Segment_REF
			ORDER BY Business_Architecture_Segment_Name
		</cfquery>
		
		<cfreturn q1 />
	</cffunction>
	
	<cffunction name="getAssignedBAS" access="remote" returntype="query">
		<cfargument name="entID" required="true">			
			<cfquery name="q1" datasource="#application.dsn#">
				SELECT Business_Architecture_Segment_CODE AS theCode, Business_Architecture_Segment_Name AS theName
				FROM Business_Architecture_Segment_REF
				WHERE Business_Architecture_Segment_CODE IN (#getBasByEntID(arguments.entID)#)
				ORDER BY Business_Architecture_Segment_Name
			</cfquery>					
		<cfreturn q1 />
	</cffunction>
	
	<cffunction name="getBasByEntID" access="private" returntype="string">
		<cfargument name="entID" required="true">
			<cfquery name="q1" datasource="#application.dsn#">
				SELECT Business_Architecture_Segment_Code AS theBasCode
				FROM Entity_Business_Architecture_Segment
				WHERE Entity_ID = #arguments.entID#
			</cfquery>
			
			<cfif q1.recordcount eq 0>
				<cfreturn "'NNN'" /> <!--- any old nonsense value will do here, as long as it's in single quotes. --->
			<cfelse>
				<cfreturn QuotedValueList(q1.theBasCode) />
			</cfif>	
	</cffunction>
	
	<cffunction name="assignBasToEnt" access="remote" returntype="query">
		<cfargument name="entID" required="true">
		<cfargument name="theBasCode" required="true">

		<cfscript>
			obj = application.beanFactory.getBean("entity_business_architecture_segmentDAO");
			theDataObject =  createObject("component","META.model.entity_business_architecture_segment.entity_business_architecture_segment").init();
			
			theDataObject.setEntity_ID(Arguments.entID);
			theDataObject.setBusiness_Architecture_Segment_Code(Arguments.theBasCode);
			theDataObject.setEnter_DT(Now());
			theDataObject.setEnter_By(session.User.User_ID);
			theDataObject.setUpdate_DT(Now());
			theDataObject.setUpdate_By(session.User.User_ID);
			
			obj.create(theDataObject);
			
			return getAssignedBAS(Arguments.entID);
		</cfscript>			
	</cffunction>
	
	<cffunction name="removeBasFromEnt" access="remote" returntype="query">
		<cfargument name="entID" required="true">
		<cfargument name="theBasCode" required="true">
		
		<cfscript>
			obj = application.beanFactory.getBean("entity_business_architecture_segmentService");
			obj.deleteentity_business_architecture_segment(Arguments.entID,Arguments.theBasCode);
			
			return getAssignedBAS(Arguments.entID);
		</cfscript>
	</cffunction>
</cfcomponent>