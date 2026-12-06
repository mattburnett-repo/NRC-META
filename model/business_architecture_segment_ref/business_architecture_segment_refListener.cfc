<cfcomponent name="business_architecture_segment_refListener" displayname="business_architecture_segment_refListener" output="false" extends="MachII.framework.listener">
	<!--- talk to Coldspring beanFactory and get all of the data element records. --->
	<!--- beanFactory is set in application.cfc's onApplicationStart() method --->
	<!--- VAR SCOPE EVERYTHING --->	
	<cffunction name="configure" access="public" output="false" returntype="void">
		<!--- do nothing for now --->
	</cffunction>
	<cffunction name="getBusinessArchitectureSegmentRef" access="public" output="false" returntype="void">
		<cfargument name="event" type="MachII.framework.Event" required="true">	
			<cfset var obj = application.beanFactory.getBean("business_architecture_segment_refService") />
			<cfset theDataObject = obj.getbusiness_architecture_segment_ref(arguments.event.getArg("business_architecture_segment_code")) />
			
		<cfset arguments.event.setArg("bASf", theDataObject) />
	</cffunction>
	<cffunction name="getBusinessArchitectureSegmentRefs" access="public" output="false" returntype="void">
		<cfargument name="event" type="MachII.framework.Event" required="true">	
			<cfset var obj = application.beanFactory.getBean("business_architecture_segment_refService") />
			<cfset theDataObject = obj.getbusiness_architecture_segment_refs() />
							
		<cfset arguments.event.setArg("bASfS", theDataObject) />
	</cffunction>
</cfcomponent>