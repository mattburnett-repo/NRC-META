<cfset theColspan="6" />

<cfoutput>
	<html>
		<head>
			<link href="./views/styles.css" type="text/css" rel="stylesheet">
			<title>#application.headTagTitle# -- Main Menu</title>
		</head>
		<body>
			<table align="center" border="0">
				<tr class="header"><td colspan="#theColspan#">#application.displayTitle#</td></tr>				
				<cfmodule template="./controls/display/inc_navStrip.cfm" context="#url.event#" theColspan="#theColspan#">
				
				<tr valign="top">
					<td> <!--- DATA ELEMENTS --->
						<table class="assocTable">
							<tr class="columnHeader"><td>Data Element</td></tr>
							<tr>
								<td>
									<a href="index.cfm?event=enterDataElement">- Enter Data Element</a>
								</td>
							</tr>
							<tr>
								<td>
									<a href="index.cfm?event=showDataElements">- Browse Data Elements</a>								
								</td>
							</tr>
							<tr><td>&nbsp;</td></tr>
							<tr>
								<td>
									<a href="index.cfm?event=searchDataElements">- Search Data Elements</a>								
								</td>
							</tr>							
						</table>
					</td>
					<td>		<!--- ENTITIES --->
						<table class="assocTable">
							<tr class="columnHeader"><td>Entity</td></tr>
							<tr>
								<td>
									<a href="index.cfm?event=enterEntity">- Enter Entity</a>
								</td>
							</tr>
							<tr>
								<td>
									<a href="index.cfm?event=showEntities">- Browse Entities</a>								
								</td>
							</tr>
						</table>
					</td>
					<td>	<!--- PERSON --->
						<table class="assocTable">
							<tr class="columnHeader"><td>Person</td></tr>
							<tr>
								<td>
									<a href="index.cfm?event=enterPerson">- Enter Person</a>
								</td>
							</tr>
							<tr>
								<td>
									<a href="index.cfm?event=showPersons">- Browse Persons</a>								
								</td>
							</tr>
							<tr><td>&nbsp;</td></tr>			
						</table>
					</td>					
					<td>		<!--- VALUE DOMAINS/PERMISSIBLE VALUES --->
						<table class="assocTable">
							<tr class="columnHeader"><td>Value Domain</td></tr>
							<tr><td><a href="index.cfm?event=enterValueDomain">- Enter Value Domain</a></td></tr>
							<tr><td><a href="index.cfm?event=showValueDomains">- Browse Value Domains</a></tr>
							<tr><td>&nbsp;</td></tr>
							<tr><td><a href="index.cfm?event=enterPermissibleValue">- Enter Permissible Value</a></td></tr>
							<tr><td><a href="index.cfm?event=showPermissibleValues">- Browse Permissible Values</a></tr>
						</table>
					</td>
					<td> 		<!--- REPORTS --->
						<table class="assocTable">
							<tr class="columnHeader"><td>Generate META Reports</td></tr>
							<tr>
								<td><a href="index.cfm?event=searchDataElementsForReport">- Data Element Details</td>
							</tr>
							<tr>
								<td><a href="index.cfm?event=searchDataElementsForRegStatusReport">- Registration Status</td>
							</tr>
							<tr>
								<td><a href="index.cfm?event=searchDataElementsByOrgReport">- Data Element by Organization</td>
							</tr>
						</table>
					</td>						
					<td>		<!--- ADMIN --->
						<table class="assocTable">
							<tr class="columnHeader"><td>Administer META</td></tr>
							<tr>
								<td>
									<a href="index.cfm?event=enterMetaUser">- Enter User</a>
								</td>
							</tr>
							<tr>
								<td>
									<a href="index.cfm?event=showMetaUsers">- Browse Users</a>								
								</td>
							</tr>
							<tr>
								<td>
									<a href="index.cfm?event=showUserGroups">- Browse User Groups</a>	
								</td>	
							</tr>																		
							<tr><td>&nbsp;</td></tr>
							<tr>
								<td>
									<a href="index.cfm?event=showRefTables">- Browse Reference Tables</a>
								</td>
							</tr>
							<tr>
								<td>
									<a href="index.cfm?event=showNonRefTables">- Browse Non-Reference Tables</a>
								</td>
							</tr>	
						</table>
					</td>
				</tr>
			</table>
		</body>
	</html>	
</cfoutput>