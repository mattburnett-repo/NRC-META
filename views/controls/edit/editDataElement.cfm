<cfset theForm = arguments.event.getArg("dE") />
<cfset theColspan = "2" />

<cfoutput>
	<html>
		<head>
			<link href="./views/styles.css" type="text/css" rel="stylesheet">
			<title>#application.headTagTitle# -- Edit Data Element</title>
			<script type='text/javascript' src='/META/plugins/ajax.jsmxengine.js'></script>
			<cfinclude template="../js/dataElementEntityScripts.cfm" />
			<cfinclude template="../js/dataElementRegistrationStatusHistoryScripts.cfm" />
			<cfinclude template="../js/dataElementScripts.cfm" />			
		</head>
		<body onLoad="loadEditDataElement(#theForm.getData_Element_ID()#)">
			<table align="center" border="0">
				<tr class="header"><td colspan="#theColspan#">Edit Data Element: #theForm.getData_Element_Name()#</td></tr>
				<cfmodule template="../display/inc_navStrip.cfm" context="#url.event#" theColspan="#theColspan#">
				
				<form name="f2" action="index.cfm?event=processEditDataElement" method="post">
					<tr valign="top">
						<td>
							<table>
								<tr>
									<td class="required">Name</td>
									<td><input type="text" name="Data_Element_Name" value="#theForm.getData_Element_Name()#" onBlur="setDataElementName(this.value)" /></td>
								</tr>
								<tr>
									<td class="required">Originating Source</td>
									<td>
										<cfset theOnChange="onChange=setDataElementOriginatingSource(this.value)" />
										<cfset theID="#theForm.getOriginating_Source_CODE()#" />
										<cfset theSelectName = "originating_source_code" />
										<cfinclude template="../dropdown/sourceRef_Dropdown.cfm" />
									</td>
								</tr>
								<tr>
									<td class="required">Current Registration Status</td>								
									<td>
										<cfset theOnChange="onChange=setDataElementCurrentRegistrationStatusCode(this.value)" />
										<cfset theSelectName="Current_Registration_Status_CODE">
										<cfset theID="#theForm.getCurrent_Registration_Status_CODE()#" />
										<cfinclude template="../dropdown/registrationStatus_Dropdown.cfm" />
									</td>
								</tr>
								<tr>
									<td class="required">Value Domain</td>
									<td>
										<cfset theID = #theForm.getValue_Domain_ID()# />
										<cfset theSelectName = "value_domain_id" />	
										<cfset autoChange = "setValDomainID" />
										<cfinclude template="../dropdown/valueDomain_Dropdown.cfm" />
									</td>
								</tr>
								<tr>
									<td>Definition</td>
									<td><input type="text" name="Data_Element_Definition" size="35" value="#theForm.getData_Element_Definition()#" onBlur="setDataElementDefinition(this.value)" /></td>
								</tr>														
								<tr>
									<td>Authoritative Source</td>
									<td>
										<cfset theOnChange="onChange=setDataElementAuthoritativeSource(this.value)" />
										<cfset theID="#theForm.getAuthoritative_Data_Source_CODE()#" />
										<cfset theSelectName = "authoritative_data_source_code" />
										<cfinclude template="../dropdown/sourceRef_Dropdown.cfm" />
									</td>
								</tr>
								<tr>
									<td>Alias</td>
									<td><input type="text" id="Data_Element_Alias" name="Data_Element_Alias" value="" onBlur="setDataElementAlias(this.value); this.value='';" /></td>
								</tr>																									
							</table>
						</td>
						<td>
							<table>
								<tr>
									<td>System of Record</td>
									<td>
										<cfset theOnChange="onChange=setDataElementSystemOfRecord(this.value)" />
										<cfset theSelectName="system_of_record_id">
										<cfset theID="#theForm.getSystem_of_Record_Information_System_ID()#" />
										<cfinclude template="../dropdown/information_systemsDropdown.cfm" />
									</td>
								</tr>								
								<tr>
									<td>Standards Package ID</td>
									<td>
										<cfset theOnChange="onChange=setDataElementStandardsPackageID(this.value)" />
										<cfset theID="#theForm.getStandards_Package_ID()#" />
										<cfinclude template="../dropdown/standardPackages_Dropdown.cfm" />
									</td>
								</tr>
								<tr>
									<td>Is Standards Package</td>
									<td>							
										<input type="radio" name="Standards_Package_FLG" value="T" onChange="setDataElementStandardsPackageFlag(this.value)" <cfif theForm.getStandards_Package_Flg() eq "T">checked="true"</cfif>/>Yes
										<input type="radio" name="Standards_Package_FLG" value="F" onChange="setDataElementStandardsPackageFlag(this.value)" <cfif theForm.getStandards_Package_Flg() eq "F">checked="true"</cfif> />No
									</td>
								</tr>
								<tr>
									<td>Is Derived</td>
									<td>
										<input type="radio" name="Derived_FLG" value="T" onChange="setDataElementIsDerivedFlag(this.value)" <cfif theForm.getDerived_Flg() eq "T">checked="true"</cfif>/>Yes
										<input type="radio" name="Derived_FLG" value="F" onChange="setDataElementIsDerivedFlag(this.value)" <cfif theForm.getDerived_Flg() eq "F">checked="true"</cfif>/>No
									</td>
								</tr>
								<tr>
									<td>Is Target</td>
									<td>
										<input type="radio" name="Target_FLG" value="T" onChange="setDataElementIsTargetFlag(this.value)" <cfif theForm.getTarget_Flg() eq "T">checked="true"</cfif>/>Yes
										<input type="radio" name="Target_FLG" value="F" onChange="setDataElementIsTargetFlag(this.value)" <cfif theForm.getTarget_Flg() eq "F">checked="true"</cfif>/>No
									</td>
								</tr>
								<tr>
									<td>Is Baseline</td>
									<td>
										<input type="radio" name="Baseline_FLG" value="T" onChange="setDataElementIsBaselineFlag(this.value)" <cfif theForm.getBaseline_Flg() eq "T">checked="true"</cfif>/>Yes
										<input type="radio" name="Baseline_FLG" value="F" onChange="setDataElementIsBaselineFlag(this.value)" <cfif theForm.getBaseline_Flg() eq "F">checked="true"</cfif>/>No
									</td>
								</tr>
							</table>						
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
												<!--- <td align="center"><a href="index.cfm?event=showAliases">Alias</a></td> --->
												<td align="center">Alias</td>
											</tr>
											<tr class="attributeHeader">
												<td>Name</td>
											</tr>
											<tr>
												<td>
													<table border="0"><span id="de_alias"></table>												
												</td>												
											</tr>									
										</table>								
									</td>
									<td>
										<table class="assocTable">
											<tr valign="top">
												<td align="center"><a href="index.cfm?event=showInformationSystems">Information System</a></td>
											</tr>
											<tr>
												<td>
													<table>
														<tr class="attributeHeader">
															<td>All</td>
															<td>Assigned</td>
														</tr>
														<tr valign="top">
															<td><span id="allIS" /></td>
															<td><span id="assignedIS"></td>
														</tr>	
													</table>
												</td>
											</tr>	
										</table>									
									</td>
									<td>
										<table class="assocTable">
											<tr valign="top">
												<td align="center"><a href="index.cfm?event=showEntities">Entity</a></td>
											</tr>
											<tr>
												<td>
													<table>
														<tr class="attributeHeader">
															<td>All</td>
															<td>Assigned</td>												
														</tr>
														<tr valign="top">
															<td><span id="allEnt" /></td>
															<td><span id="assignedEnt"></td>												
														</tr>	
													</table>
												</td>
											</tr>									
										</table>									
									</td>
									<td>
										<table class="assocTable">
											<tr valign="top">
												<td align="center"><a href="index.cfm?event=showDataStewards">Data Steward</a></td>
											</tr>
											<tr>
												<td>
													<table>
														<tr class="attributeHeader">
															<td>All</td>
															<td>Assigned</td>												
														</tr>
														<tr valign="top">
															<td><span id="allDS" /></td>
															<td><span id="assignedDS"></td>												
														</tr>						
													</table>	
												</td>
											</tr>									
										</table>								
									</td>
									<td>
										<table class="assocTable">
											<tr valign="top">
												<td align="center"><a href="index.cfm?event=showPersons">Person</a></td>
											</tr>
											<tr>
												<td>
													<table>
														<tr class="attributeHeader">
															<td>All</td>
															<td>Assigned</td>												
														</tr>
														<tr valign="top">
															<td><span id="allPersons" /></td>
															<td><span id="assignedPersons"></td>												
														</tr>						
													</table>	
												</td>
											</tr>									
										</table>								
									</td>
									<td>
										<table class="assocTable">
											<tr valign="top"><td colspan="#theColspan#" align="center">Reg. Status History</td></tr>
											<tr>
												<td>
													<table>
														<tr class="attributeHeader">
															<td>Code</td>
															<td>Enter DT</td>												
														</tr>
														<tr>
															<td><span id="rshCode"></td>	
															<td><span id="rshEnterDT"></td>											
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