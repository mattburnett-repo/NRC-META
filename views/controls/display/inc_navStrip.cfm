<cfif not isDefined("attributes.context")>
	<cfset attributes.context = "" />
</cfif>
<cfif not isDefined("attributes.theColspan")>
	<cfset attributes.theColspan = "2" />
</cfif>
<cfif not isDefined("attributes.theHeaderClass")>
	<cfset attributes.theHeaderClass = "navStrip" />
</cfif>

<cfoutput>
	<tr class="#attributes.theHeaderClass#">
		<td colspan="#attributes.theColspan#" align="center">
			<a href="index.cfm?event=mainMenu">Main Menu</a>&nbsp;|&nbsp;
			
			<cfswitch expression="#attributes.context#">
				<cfcase value="mainMenu" />
				
				<!--- DATA ELEMENTS--->
				<cfcase value="enterDataElement">	
					<a href="index.cfm?event=showDataElements">Browse</a>&nbsp;|&nbsp;
				</cfcase>
				<cfcase value="editDataElement,processEnterDataElement">	
					<a href="index.cfm?event=enterDataElement">New</a>&nbsp;|&nbsp;
					<a href="index.cfm?event=showDataElements">Browse</a>&nbsp;|&nbsp;
				</cfcase>
				<cfcase value="showDataElements,processSearchDataElements">
					<a href="index.cfm?event=enterDataElement">New</a>&nbsp;|&nbsp;
					<a href="index.cfm?event=searchDataElements">Search</a>&nbsp;|&nbsp;
				</cfcase>
				<cfcase value="showDataElementRegistrationStatuses">
					<a href="index.cfm?event=dataElementRegistrationInfo">New</a>&nbsp;|&nbsp;
					<a href="index.cfm?event=showDataElements">Browse Data Elements</a>&nbsp;|&nbsp;
				</cfcase>

				<!--- ENTITY --->
				<cfcase value="showEntities">
					<a href="index.cfm?event=enterEntity">New</a>&nbsp;|&nbsp;
				</cfcase>
				<cfcase value="editEntity,processEnterEntity">
					<a href="index.cfm?event=enterEntity">New</a>&nbsp;|&nbsp;
					<a href="index.cfm?event=showEntities">Browse</a>&nbsp;|&nbsp;
				</cfcase>
				<cfcase value="enterEntity">
					<a href="index.cfm?event=showEntities">Browse</a>&nbsp;|&nbsp;
				</cfcase>
								
				<!--- INFORMATION_SYSTEM --->
				<cfcase value="showInformationSystems,deleteInformationSystem">	
					<a href="index.cfm?event=enterInformationSystem">New</a>&nbsp;|&nbsp;
				</cfcase>
				<cfcase value="editInformationSystem">			
					<a href="index.cfm?event=enterInformationSystem">New</a>&nbsp;|&nbsp;
					<a href="index.cfm?event=showInformationSystems">Browse</a>&nbsp;|&nbsp;					
				</cfcase>
				<cfcase value="enterInformationSystem,processEnterInformationSystem">		
					<a href="index.cfm?event=showInformationSystems">Browse</a>&nbsp;|&nbsp;		
				</cfcase>

				<!--- META_USER --->
				<cfcase value="enterMetaUser,processEnterMetaUser,editMetaUser,processEditMetaUser,deleteMetaUser">
					<a href="index.cfm?event=showMetaUsers">Browse</a>&nbsp;|&nbsp;
					<a href="index.cfm?event=showUserGroups">Browse Groups</a>&nbsp;|&nbsp;
					<a href="index.cfm?event=enterMetaUser">New</a>&nbsp;|&nbsp;
				</cfcase>
				<cfcase value="showMetaUsers">
					<a href="index.cfm?event=showUserGroups">Browse Groups</a>&nbsp;|&nbsp;
					<a href="index.cfm?event=enterMetaUser">New</a>&nbsp;|&nbsp;					
				</cfcase>	
								
				<!--- ORGANIZATION --->
				<cfcase value="showOrganizations,deleteOrganization">
					<a href="index.cfm?event=enterOrganization">New</a>&nbsp;|&nbsp;
				</cfcase>				
				<cfcase value="enterOrganization,processEnterOrganization">		
					<a href="index.cfm?event=showOrganizations">Browse</a>&nbsp;|&nbsp;
					<a href="index.cfm?event=enterOrganization">New</a>&nbsp;|&nbsp;
				</cfcase>
				<cfcase value="editOrganization">			
					<a href="index.cfm?event=enterOrganization">New</a>&nbsp;|&nbsp;		
					<a href="index.cfm?event=showOrganizations">Browse</a>&nbsp;|&nbsp;	
				</cfcase>

				<!--- PERMISSIBLE_VALUE --->
				<cfcase value="showPermissibleValues,deletePermissibleValue">
					<a href="index.cfm?event=showValueDomains">Value Domains</a>&nbsp;|&nbsp;
					<a href="index.cfm?event=enterPermissibleValue">New</a>&nbsp;|&nbsp;					
				</cfcase>
				<cfcase value="enterPermissibleValue,processEnterPermissibleValue">
					<a href="index.cfm?event=enterPermissibleValue">New</a>&nbsp;|&nbsp;
					<a href="index.cfm?event=showPermissibleValues">Browse</a>&nbsp;|&nbsp;					
				</cfcase>
				<cfcase value="editPermissibleValue">
					<a href="index.cfm?event=showValueDomains">Value Domains</a>&nbsp;|&nbsp;
					<a href="index.cfm?event=enterPermissibleValue">New</a>&nbsp;|&nbsp;
					<a href="index.cfm?event=showPermissibleValues">Browse</a>&nbsp;|&nbsp;					
				</cfcase>
							
				<!--- PERSON --->
				<cfcase value="showPersons,showDataStewards,deletePerson">
					<a href="index.cfm?event=enterPerson">New</a>&nbsp;|&nbsp;
				</cfcase>
				<cfcase value="enterPerson">					
					<a href="index.cfm?event=showPersons">Browse</a>&nbsp;|&nbsp;	
				</cfcase>
				<cfcase value="editPerson,processEnterPerson">	
					<a href="index.cfm?event=enterPerson">New</a>&nbsp;|&nbsp;
					<a href="index.cfm?event=showPersons">Browse</a>&nbsp;|&nbsp;								
				</cfcase>	
				
				<!--- REF TABLES --->
				<cfcase value="refTable">
					<a href="index.cfm?event=showNonRefTables">Non-Ref Tables</a>&nbsp;|&nbsp;
					<a href="index.cfm?event=showRefTables">Ref Tables</a>&nbsp;|&nbsp;
				</cfcase>
				<cfcase value="showPersonTypeRefs">
					<a href="index.cfm?event=showRefTables">Ref Tables</a>&nbsp;|&nbsp;
					<a href="index.cfm?event=showNonRefTables">Non-Ref Tables</a>&nbsp;|&nbsp;
					<a href="index.cfm?event=enterPersonTypeRef">New</a>&nbsp;|&nbsp;
				</cfcase>
				<cfcase value="editPersonTypeRef">
					<a href="index.cfm?event=showRefTables">Ref Tables</a>&nbsp;|&nbsp;
					<a href="index.cfm?event=showNonRefTables">Non-Ref Tables</a>&nbsp;|&nbsp;
					<a href="index.cfm?event=showPersonTypeRefs">Browse</a>&nbsp;|&nbsp;
				</cfcase>
				<cfcase value="showRegistrationStatusRefs">
					<a href="index.cfm?event=showRefTables">Ref Tables</a>&nbsp;|&nbsp;
					<a href="index.cfm?event=showNonRefTables">Non-Ref Tables</a>&nbsp;|&nbsp;
					<a href="index.cfm?event=enterRegistrationStatusRef">New</a>&nbsp;|&nbsp;
				</cfcase>
				<cfcase value="editRegistrationStatusRef">
					<a href="index.cfm?event=showRefTables">Ref Tables</a>&nbsp;|&nbsp;
					<a href="index.cfm?event=showNonRefTables">Non-Ref Tables</a>&nbsp;|&nbsp;
					<a href="index.cfm?event=showRegistrationStatusRefs">Browse</a>&nbsp;|&nbsp;
				</cfcase>
				<cfcase value="showSourceRefs">
					<a href="index.cfm?event=showRefTables">Ref Tables</a>&nbsp;|&nbsp;
					<a href="index.cfm?event=showNonRefTables">Non-Ref Tables</a>&nbsp;|&nbsp;
					<a href="index.cfm?event=enterSourceRef">New</a>&nbsp;|&nbsp;
				</cfcase>
				<cfcase value="editSourceRef">
					<a href="index.cfm?event=showRefTables">Ref Tables</a>&nbsp;|&nbsp;
					<a href="index.cfm?event=showNonRefTables">Non-Ref Tables</a>&nbsp;|&nbsp;
					<a href="index.cfm?event=showSourceRefs">Browse</a>&nbsp;|&nbsp;
				</cfcase>

				<!--- REPORTS --->
				<cfcase value="processDataElementsForReport,processSearchDataElementsForRegStatusReport,processSearchDataElementsForOrgReport">
					<a href="index.cfm?event=searchDataElementsForReport">Data Element Detail</a>&nbsp;|&nbsp;
					<a href="index.cfm?event=searchDataElementsForRegStatusReport">Registration Status</a>&nbsp;|&nbsp;
					<a href="index.cfm?event=searchDataElementsByOrgReport">Data Element by Organization</a>&nbsp;|&nbsp;
				</cfcase>
				
				<!--- USER_GROUP --->
				<cfcase value="editUserGroup">
					<a href="index.cfm?event=showMetaUsers">Browse Users</a>&nbsp;|&nbsp;
					<a href="index.cfm?event=showUserGroups">Browse</a>&nbsp;|&nbsp;
				</cfcase>
				<cfcase value="showUserGroups">
					<a href="index.cfm?event=showMetaUsers">Browse Users</a>&nbsp;|&nbsp;
				</cfcase>
								
				<!--- VALUE_DOMAIN --->
				<cfcase value="showValueDomains,deleteValueDomain">
					<a href="index.cfm?event=enterValueDomain">New</a>&nbsp;|&nbsp;
					<a href="index.cfm?event=showPermissibleValues">Permissible Values</a>&nbsp;|&nbsp;
				</cfcase>
				<cfcase value="enterValueDomain,processEnterValueDomain">
					<a href="index.cfm?event=showPermissibleValues">Permissible Values</a>&nbsp;|&nbsp;
					<a href="index.cfm?event=showValueDomains">Browse</a>&nbsp;|&nbsp;									
				</cfcase>
				<cfcase value="editValueDomain,assignPermissibleValueToValueDomain,removePermissibleValueFromValueDomain">
					<a href="index.cfm?event=showPermissibleValues">Permissible Values</a>&nbsp;|&nbsp;
					<a href="index.cfm?event=enterValueDomain">New</a>&nbsp;|&nbsp;
					<a href="index.cfm?event=showValueDomains">Browse</a>&nbsp;|&nbsp;						
				</cfcase>	
							
				<!--- DEFAULT --->
				<cfdefaultcase>
					<a href="index.cfm?event=showRefTables">Ref Tables</a>&nbsp;|&nbsp;
					<a href="index.cfm?event=showNonRefTables">Non-Ref Tables</a>&nbsp;|&nbsp;
				</cfdefaultcase>
			</cfswitch>			
			<a href="index.cfm?event=processUserLogout">Log Out</a>
		</td>
	</tr>
</cfoutput>