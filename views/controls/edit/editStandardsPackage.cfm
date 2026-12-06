<cfset theForm = arguments.event.getArg("sP") />

<cfoutput>
	<html>
		<head>
			<title>#application.headTagTitle# -- Edit Standards Package</title>
		</head>
		<body>
			<table align="center" border="0">
				<tr class="header"><td colspan="2" align="center">Edit Standards Package:</td></tr>
				<cfmodule template="../display/inc_navStrip.cfm" context="#url.event#" theColspan="#theColspan#">
				
				<form name="f1" action="index.cfm?event=processEditStandardsPackage" method="post">
					<input type="hidden" name="Standards_Package_ID" value="#theForm.getStandards_Package_ID()#" />
					<input type="hidden" name="recordAction" value="edit" />			
					<input type="hidden" name="Enter_By" value="#theForm.getEnter_By()#" />
					<input type="hidden" name="Enter_DT" value="#theForm.getEnter_DT()#" />
					<tr>
						<td>Document Version:</td>
						<td><input type="text" name="Document_Version" value="#theForm.getDocument_Version()#" /></td>
					</tr>
					<tr>
						<td>Comments:</td>
						<td><input type="text" name="Comment_TEXT" value="#theForm.getComment_TEXT()#" /></td>
					</tr>
					<tr>
						<td>Notes:</td>
						<td><input type="text" name="Notes_TEXT" value="#theForm.getNotes_TEXT()#" /></td>
					</tr>
					<tr>
						<td>Is EARB Review:</td>
						<td>
							<input type="radio" name="EARB_Review_FLG" value="T" <cfif theForm.getEARB_Review_FLG() eq "T">checked="true"</cfif>/>Yes
							<input type="radio" name="EARB_Review_FLG" value="F" <cfif theForm.getEARB_Review_FLG() eq "F">checked="true"</cfif> />No
						</td>
					</tr>
					<tr>
						<td>Is Data Steward Review:</td>
						<td>
							<input type="radio" name="Data_Steward_Review_FLG" value="T" <cfif theForm.getData_Steward_Review_FLG() eq "T">checked="true"</cfif> />Yes
							<input type="radio" name="Data_Steward_Review_FLG" value="F" <cfif theForm.getData_Steward_Review_FLG() eq "F">checked="true"</cfif> />No
						</td>
					</tr>
					<tr>
						<td>Is Project Manager Review:</td>
						<td>
							<input type="radio" name="Project_Manager_Review_FLG" value="T" <cfif theForm.getProject_Manager_Review_FLG() eq "T">checked="true"</cfif> />Yes
							<input type="radio" name="Project_Manager_Review_FLG" value="F" <cfif theForm.getProject_Manager_Review_FLG() eq "F">checked="true"</cfif> />No
						</td>
					</tr>
					<tr>
						<td>Is Data Architect Review:</td>
						<td>
							<input type="radio" name="Data_Architect_Review_FLG" value="T" <cfif theForm.getData_Architect_Review_FLG() eq "T">checked="true"</cfif> />Yes
							<input type="radio" name="Data_Architect_Review_FLG" value="F" <cfif theForm.getData_Architect_Review_FLG() eq "F">checked="true"</cfif> />No
						</td>
					</tr>
					<tr>
						<td colspan="2" align="center"><input type="submit" name="submit" value="Submit" /></td>
					</tr>
				</form>
			</table>
		</body>
	</html>
</cfoutput>