<cfset theForm = arguments.event.getArg("person") />
<cfset theColspan = "2" />

<cfoutput>
	<html>
		<head>
			<link href="./views/styles.css" type="text/css" rel="stylesheet">
			<title>#application.headTagTitle# -- Edit Person</title>
			<script type='text/javascript' src='/META/plugins/ajax.jsmxengine.js'></script>
			<cfinclude template="../js/personScripts.cfm" />
			<cfinclude template="../js/personTypeScripts.cfm" />
			<cfinclude template="../js/personOrganizationHistoryScripts.cfm" />
		</head>
		<body onLoad="loadEditPerson(#theForm.getPerson_ID()#)">
			<table align="center" border="0">
				<tr class="header"><td colspan="#theColspan#" align="center">Edit Person: #theForm.getPerson_First_Name()# #theForm.getPerson_Last_Name()#</td></tr>
				<cfmodule template="../display/inc_navStrip.cfm" context="#url.event#" theColspan="#theColspan#">
				
				<form name="f1" action="index.cfm?event=editPerson" method="post">					
					<tr>
						<td colspan="#theColspan#">
							<table>
								<tr>
									<td class="required">First Name:</td>
									<td><input type="text" name="Person_First_Name" value="#theForm.getPerson_First_Name()#" onBlur="setPersonFirstName(this.value)" /></td>								
								</tr>
								<tr>
									<td>Middle Initial:</td>
									<td><input type="text" name="Person_Middle_Initial" value="#theForm.getPerson_Middle_Initial()#" maxlength="1" size="1" onBlur="setPersonMiddleInitial(this.value)" /></td>
								</tr>
								<tr>
									<td class="required">Last Name:</td>
									<td><input type="text" name="Person_Last_Name" value="#theForm.getPerson_Last_Name()#" onBlur="setPersonLastName(this.value)" /></td>
								</tr>
								<tr>
									<td class="required">Current Organization:</td>
									<cfset theSelectName = "Current_Organization_ID" />
									<cfset theOnChange="onChange=setPersonCurrentOrganization(this.value)" />
									<cfset theID = theForm.getCurrent_Organization_ID() />
									<td><cfinclude template="../dropdown/organization_Dropdown.cfm"></td>					
								</tr>
								<tr>
									<td>Phone Number:</td>
									<td><input type="text" name="Phone_Number" value="#theForm.getPhone_Number()#" onBlur="setPersonPhoneNumber(this.value)" /></td>
								</tr>
								<tr>
									<td>Person Level:</td>
									<td><input type="text" name="Person_Level" value="#theForm.getPerson_Level()#" onBlur="setPersonLevel(this.value)" /></td>
								</tr>							
							</table>						
						</td>
					</tr>
					<tr valign="top"> 
						<td colspan="#theColSpan#">
							<table border="0">
								<tr valign="top">
									<td>
										<table class="assocTable">
											<tr valign="top">
												<td align="center"><a href="index.cfm?event=showPersonTypeRefs">Type</a></td>
											</tr>
											<tr>
												<td>
													<table>
														<tr class="attributeHeader">
															<td>All</td>
															<td>Assigned</td>
														</tr>
														<tr valign="top">
															<td><span id="allType" /></td>
															<td><span id="assignedType"></td>
														</tr>	
													</table>
												</td>
											</tr>	
										</table>									
									</td>
									<td>
										<table class="assocTable">
											<tr valign="top">
												<td align="center"><a href="index.cfm?event=showDataElements">Data Element</a></td>
											</tr>
											<tr>
												<td>
													<table>
														<tr class="attributeHeader">
															<td>All</td>
															<td>Assigned</td>
														</tr>
														<tr valign="top">
															<td><span id="allDE" /></td>
															<td><span id="assignedDE"></td>
														</tr>	
													</table>										
												</td>												
											</tr>			
										</table>									
									</td>
									<td>
										<table class="assocTable">
											<tr valign="top">
												<td colspan="#theColspan#" align="center">Org History</td>
											</tr>
											<tr class="attributeHeader">
												<td>Org</td>
												<td>Enter DT</td>
											</tr>
											<tr>
												<td><span id="orgName"></td>	
												<td><span id="enterDT"></td>											
											</tr>			
										</table>									
									</td>
								</tr>
							</table>
						</td>
					</tr>
				</form>
			</table>
		</body>
	</html>
</cfoutput>