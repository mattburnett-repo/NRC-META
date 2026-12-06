<cfset theForm = arguments.event.getArg("ent") />
<cfset theColspan = "2" />

<cfoutput>
	<html>
		<head>
			<link href="./views/styles.css" type="text/css" rel="stylesheet">
			<title>#application.headTagTitle# -- Edit Entity</title>
			<script type='text/javascript' src='/META/plugins/ajax.jsmxengine.js'></script>
			<cfinclude template="../js/entityScripts.cfm" />
		</head>
		<body onLoad="loadEditEntity(#theForm.getEntity_ID()#)">
			<table align="center" border="0">
				<tr class="header"><td colspan="#theColspan#">Edit Entity: #theForm.getEntity_Name()#</td></tr>
				<cfmodule template="../display/inc_navStrip.cfm" context="#url.event#" theColspan="#theColspan#">
				
				<form name="f1" action="index.cfm?event=processEditEntity" method="post">					
					<tr>
						<td class="required">Name</td>
						<td><input type="text" name="Entity_Name" value="#theForm.getEntity_Name()#" onBlur="setEntName(this.value)" /></td>
					</tr>
					<tr>
						<td class="required">Description</td>
						<td><input type="text" name="Entity_Descr" size="35" value="#theForm.getEntity_Descr()#" onBlur="setEntDescr(this.value)" /></td>
					</tr>
					<tr>
						<cfset theID = #theForm.getOriginating_Source_Code()# />
						<td class="required">Originating Source</td>
						<td>
							<cfset theSelectName = "originating_source_code" />	
							<cfset theOnChange = "onChange='setOrigSrcCode(this.value)'" />
							<cfinclude template="../dropdown/sourceRef_Dropdown.cfm" />
						</td>
					</tr>
					<tr>
						<cfset theID = #theForm.getInformation_System_ID()# />
						<td>Information System</td>
						<td>
							<cfset theSelectName = "information_system_id" />	
							<cfset theOnChange = "onChange='setInfoSysID(this.value)'" />
							<cfinclude template="../dropdown/information_systemsDropdown.cfm" />
						</td>
					</tr>			
					<!--- this is the "bottom" panel --->
					<tr valign="top"> 
						<td colspan="#theColSpan#">
							<table>
								<tr valign="top">
									<td>
										<table class="assocTable">
												<tr valign="top">
													<td align="center">Business Architecture Segment</td>	
												</tr>					
												<tr valign="top">
													<td>
														<table>
															<tr class="attributeHeader">
																<td>All</td>
																<td>Assigned</td>
															</tr>
															<tr valign="top">
																<td><span id="allBAS" /></td>
																<td><span id="assignedBAS"></td>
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
												<tr valign="top">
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
								</tr>
							</table>
						</td>
					</tr>
				</form>				
			</table>
		</body>
	</html>	
</cfoutput>