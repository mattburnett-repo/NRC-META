<cfset theForm = arguments.event.getArg("org") />
<cfset theColspan = "2" />

<cfoutput>
	<html>
		<head>
			<link href="./views/styles.css" type="text/css" rel="stylesheet">
			<title>#application.headTagTitle# -- Edit Organization</title>
			<script type='text/javascript' src='/META/plugins/ajax.jsmxengine.js'></script>
			<cfinclude template="../js/organizationScripts.cfm" />
		</head>
		<body onLoad="loadEditOrganization()">
			<table align="center" border="0">
				<tr>
					<td>
						<table>
							<tr class="header"><td colspan="#theColspan#" align="center">Edit Organization: #theForm.getOrg_Name()#</td></tr>
							<cfmodule template="../display/inc_navStrip.cfm" context="#url.event#" theColspan="#theColspan#">
							
							<form name="f1" action="index.cfm?event=processEditOrganization" method="post">								
								<tr>
									<td class="required">Name</td>
									<td><input type="text" name="Org_Name" value="#theForm.getOrg_Name()#" onBlur="setOrganizationName(this.value)" /></td>
								</tr>
								<tr>
									<td class="required">Description</td>
									<td><input type="text" name="Org_Descr" value="#theForm.getOrg_Descr()#"  onBlur="setOrganizationDescription(this.value)"  /></td>
								</tr>
								<tr>
									<td class="required">Is Registration Authority</td>
									<td>
										<input type="radio" name="Registration_Authority_FLG" value="T" onChange="setOrganizationRegistrationAuthorityFlag(this.value)" <cfif theForm.getRegistration_Authority_FLG() eq "T">checked</cfif>/>Yes
										<input type="radio" name="Registration_Authority_FLG" value="F" onChange="setOrganizationRegistrationAuthorityFlag(this.value)" <cfif theForm.getRegistration_Authority_FLG() eq "F">checked</cfif>/>No
									</td>
								</tr>
								<tr>
									<td>Type</td>
									<td><input type="text" name="Org_Type" value="#theForm.getOrg_Type()#" onBlur="setOrganizationType(this.value)"  /></td>
								</tr>								
								<tr>
									<td>Organization Level</td>
									<td><input type="text" name="Org_Level" value="#theForm.getOrg_Level()#"  onBlur="setOrganizationLevel(this.value)"  /></td>
								</tr> 
								<tr>
									<td>Comments</td>
									<td><input type="text" name="Org_Comments" value="#theForm.getOrg_Comments()#"  onBlur="setOrganizationComments(this.value)"  /></td>
								</tr>															
							</form>
						</table>					
					</td>				
				</tr>
				<tr valign="top"> 
					<td colspan="#theColspan#">
						<table align="center">
							<tr valign="top">
								<td>
									<table class="assocTable">
										<tr valign="top">
											<td align="center">Person:</td>
										</tr>
										<tr>
											<td>
												<table>
													<tr class="attributeHeader">
														<td>All</td>
														<td>Assigned</td>
													</tr>
													<tr valign="top">
														<td><span id="allPerson" /></td>
														<td><span id="assignedPerson"></td>
													</tr>	
												</table>
											</td>
										</tr>	
									</table>									
								</td>
								<!--- <td>
									<table border="1">
										<tr valign="top">
											<td align="center">Org History?:</td>
										</tr>
										<tr>
											<td>
												<table>
													<tr class="attributeHeader">
														<td>Person</td>
														<td>Enter DT</td>
													</tr>
												</table>
											</td>
										</tr>	
									</table>									
								</td> --->
							</tr>
						</table>
					</td>
				</tr>				
			</table>
		</body>
	</html>
</cfoutput>