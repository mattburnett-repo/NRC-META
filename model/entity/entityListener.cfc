<cfcomponent name="entityListener" displayname="dataElementListener" output="false" extends="MachII.framework.listener">
	<!--- talk to Coldspring beanFactory and get all of the data element records. --->
	<!--- beanFactory is set in application.cfc's onApplicationStart() method --->
	<!--- VAR SCOPE EVERYTHING --->	
	<cffunction name="configure" access="public" output="false" returntype="void">
		<!--- do nothing for now --->
	</cffunction>
	<cffunction name="getEntity" access="public" output="false" returntype="void">
		<cfargument name="event" type="MachII.framework.Event" required="true">	
		
		<cfscript>
			var ent_obj = application.beanFactory.getBean("entityService");
			var is_obj = application.beanFactory.getBean("information_systemService");
			var bus_arch_seg_ref_obj = application.beanFactory.getBean("business_architecture_segment_refService");
			var ent_bus_arch_seg_obj = application.beanFactory.getBean("entity_business_architecture_segmentGateway");
			
			var theEntity = ent_obj.getEntity(arguments.event.getArg("entity_id"), arguments.event.getArg("information_system_id"));
			var theEntBusArchSeg = ent_bus_arch_seg_obj.getByAttributesQuery(entity_id=arguments.event.getArg("entity_id"));
			
			var theISid = 0;
			
			if (isNumeric(theEntity.getInformation_System_ID()) neq true) {
				theISid = 0;
			} else {
				theISid = theEntity.getInformation_System_ID();
			}
			
			theEntity.InformationSystem = is_obj.getInformation_System(theISid);
			theEntity.EntBusArchSeg = theEntBusArchSeg;
			
			arguments.event.setArg("ent", theEntity);
		</cfscript>
	</cffunction>
	<cffunction name="getEntities" access="public" output="false" returntype="void">
		<cfargument name="event" type="MachII.framework.Event" required="true">		
			<cfset var obj = application.beanFactory.getBean("entityService") />
			<cfset var theArray = obj.getEntitys() />
			<cfset var arrObjects = arrayNew(1) />			
			
			<cfloop index="i" from="1" to="#ArrayLen(theArray)#">
				<cfset arguments.event.setArg("ENTITY_ID", #theArray[i].getEntity_ID()#)  />	
				<cfset getEntity(arguments.event) />		
				<cfset arrayAppend(arrObjects, arguments.event.getArg("ent")) />	<!--- don't use the service method this time; use the one in this component. --->
			</cfloop>
		
		<cfset arguments.event.setArg("entities", arrObjects) />		
	</cffunction>
	<cffunction name="setEntity" access="public" output="false" returntype="void">
		<cfargument name="event" type="MachII.framework.Event" required="true">	
			<cfscript>
				var theDataObject = createObject("component","META.model.entity.entity").init();
				var obj = application.beanFactory.getBean("entityService");
				var obj_gateway = application.beanFactory.getBean("entityGateway");
				var arr_Valid = "";
				var success = false;

				theDataObject.setEntity_ID(arguments.event.getArg("Entity_ID")); 
				theDataObject.setEntity_Descr(arguments.event.getArg("Entity_Descr"));
				theDataObject.setEntity_Name(arguments.event.getArg("entity_Name"));
				theDataObject.setOriginating_Source_Code(arguments.event.getArg("Originating_Source_Code"));
				
				// if we're entering a new record, use current date/user id for audit fields,
				// 	otherwise, just update with the old values to avoid overwriting the
				//	original values.
				if (arguments.event.getArg("recordAction") eq "enter") {
					theDataObject.setEnter_DT(Now());
					theDataObject.setEnter_By(session.User.USER_ID);
				} else {
					theDataObject.setEnter_DT(arguments.event.getArg("Enter_DT"));
					theDataObject.setEnter_By(arguments.event.getArg("Enter_By"));					
				}
				theDataObject.setUpdate_DT(Now());
				theDataObject.setUpdate_By(session.User.USER_ID);	
										
				arr_Valid = theDataObject.validate();
				
				if(ArrayLen(arr_Valid) gt 0) { // validate
					arguments.event.setArg("message", arr_valid[1].message);
					announceEvent("setValidationFail", arguments.event.getArgs());
				} else {											 // execute	
					success = obj.saveentity(theDataObject);
					
					if (success) {
						if (arguments.event.getArg("recordAction") eq "enter") {
							// get the new entity id so we can return, display the BAS/DE stuff and move on from there.
							theDataObject = obj_gateway.getByAttributesQuery(ENTITY_NAME=arguments.event.getArg("entity_Name"), ENTITY_DESCR=arguments.event.getArg("Entity_Descr"));
							arguments.event.setArg("ENTITY_ID", theDataObject.Entity_ID);
							arguments.event.setArg("INFORMATION_SYSTEM_ID", arguments.event.getArg("Information_System_ID"));
							announceEvent("editEntity", arguments.event.getArgs());													
						} else {
							announceEvent("setEntitySuccess");
						}
					} else {
						arguments.event.setArg("message", "The entity wasn't added to the database");
						announceEvent("setEntityFail", arguments.event.getArgs());
					}		
				}				
			</cfscript>	
	</cffunction>
	<cffunction name="deleteEntity" access="public" output="false" returntype="void">
		<cfargument name="event" type="MachII.framework.Event" required="true">
			<cfscript>
				var obj = application.beanFactory.getBean("entityService");
				
				// get the 'dependent objects'...
				var ent_bas_obj = application.beanFactory.getBean("entity_business_architecture_segmentService");	
				var ent_de_obj = application.beanFactory.getBean("data_element_entityService");	
				
				// ...and their respective id's
				var theBAS = ent_bas_obj.getentity_business_architecture_segments(ENTITY_ID=arguments.event.getArg("Entity_ID"));				
				var theDEs = ent_de_obj.getdata_element_entitys(ENTITY_ID=arguments.event.getArg("Entity_ID"));
				
				var i = 0;
				
				try {
					// first, we have to delete the 'dependent objects' to avoid constraint violations...
					for(i=1; i LTE ArrayLen(theBAS); i=i+1) 
					{
						ent_bas_obj.deleteentity_business_architecture_segment(ENTITY_ID=arguments.event.getArg("Entity_ID"), Business_Architecture_Segment_CODE = theBAS[i].getBusiness_Architecture_Segment_CODE());
					}
					for(i=1; i LTE ArrayLen(theDEs); i=i+1) 
					{
						ent_de_obj.deletedata_element_entity(ENTITY_ID=arguments.event.getArg("Entity_ID"), DATA_ELEMENT_ID = theDEs[i].getData_Element_ID());
					}
					
					// ...then we delete the 'base object'
					obj.deleteentity(arguments.event.getArg("ENTITY_ID"), arguments.event.getArg("INFORMATION_SYSTEM_ID"));
					
					announceEvent("setEntitySuccess");
				} catch(any e) {
					arguments.event.setArg("message", "The entity wasn't deleted.");
					announceEvent("setEntityFail", arguments.event.getArgs());							
				}	
			</cfscript>
	</cffunction>
</cfcomponent>