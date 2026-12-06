<!--- defaults, before we even look at whether there are incoming values --->
<cfset data_view = "" />
<cfset de_create = "" />
<cfset de_edit = "" />
<cfset de_delete = "" />
<cfset de_approve = "" />
<cfset rs_create = "" />
<cfset rs_edit = "" />
<cfset rs_delete = "" />		
<cfset ns_create = "" />
<cfset ns_edit = "" />
<cfset ns_delete = "" />
<cfset per_create = "" />
<cfset per_edit = "" />
<cfset per_delete = "" />
<cfset org_create = "" />
<cfset org_edit = "" />
<cfset org_delete = "" />
<cfset ent_create = "" />
<cfset ent_edit = "" />
<cfset ent_delete = "" />
<cfset lu_create = "" />
<cfset lu_edit = "" />
<cfset lu_delete = "" />

<!--- <cfdump var="#arguments.event.getArg('mU.Privileges')#"> --->
<!--- 
<cfoutput query="#arguments.event.getArg('mU.Privileges')#">
	#Privilege_ID#<br>
</cfoutput>
 --->
<cfoutput>
	<tr valign="top">
		<td>
			<table border="0">
				<tr>
					<td colspan="2">
						<table width="100%">
							<tr bgcolor="#application.headerColor#"><td colspan="2" align="center">Data</td></tr>
							<tr>
								<td>View</td>
								<td align="right"><input type="checkbox" name="priv.data_view" #data_view# /></td>
							</tr>		
							<tr>
								<td colspan="2">&nbsp;</td>
							</tr>	
						</table>
					</td>	
				</tr>
				<tr>
					<td colspan="2">
						<table width="100%">
							<tr bgcolor="#application.headerColor#"><td colspan="2" align="center">Data Elements</td></tr>
							<tr>
								<td>Create</td>
								<td align="right"><input type="checkbox" name="priv.de_create" #de_create# /></td>
							</tr>
							<tr>
								<td>Edit</td>
								<td align="right"><input type="checkbox" name="priv.de_edit" #de_edit# /></td>
							</tr>
							<tr>
								<td>Delete</td>
								<td align="right"><input type="checkbox" name="priv.de_delete" #de_delete# /></td>
							</tr>
							<tr>
								<td>Approve (not implemented in Phase 1)</td>
								<td align="right"><input type="checkbox" name="priv.de_approve" #de_approve# /></td>
							</tr>							
						</table>
					</td>					
				</tr>			
				<tr>
					<td colspan="2">
						<table width="100%">
							<tr bgcolor="#application.headerColor#"><td colspan="2" align="center">Registration Status</td></tr>
							<tr>
								<td>Create</td>
								<td align="right"><input type="checkbox" name="priv.rs_create" #rs_create# /></td>
							</tr>
							<tr>
								<td>Edit</td>
								<td align="right"><input type="checkbox" name="priv.rs_edit" #rs_edit# /></td>
							</tr>
							<tr>
								<td>Delete</td>
								<td align="right"><input type="checkbox" name="priv.rs_delete" #rs_delete# /></td>
							</tr>					
						</table>
					</td>					
				</tr>
				<tr>
					<td colspan="2">
						<table width="100%">
							<tr bgcolor="#application.headerColor#"><td colspan="2" align="center">NRC Systems</td></tr>
							<tr>
								<td>Create</td>
								<td align="right"><input type="checkbox" name="priv.ns_create" #ns_create# /></td>
							</tr>
							<tr>
								<td>Edit</td>
								<td align="right"><input type="checkbox" name="priv.ns_edit" #ns_edit# /></td>
							</tr>
							<tr>
								<td>Delete</td>
								<td align="right"><input type="checkbox" name="priv.ns_delete" #ns_delete# /></td>
							</tr>					
						</table>
					</td>					
				</tr>
			</table>
		</td>
		<td>
			<table border="0" width="225px">						
				<tr>
					<td colspan="2">
						<table width="100%">
							<tr bgcolor="#application.headerColor#"><td colspan="2" align="center">Persons</td></tr>
							<tr>
								<td>Create</td>
								<td align="right"><input type="checkbox" name="priv.per_create" #per_create# /></td>
							</tr>
							<tr>
								<td>Edit</td>
								<td align="right"><input type="checkbox" name="priv.per_edit" #per_edit# /></td>
							</tr>
							<tr>
								<td>Delete</td>
								<td align="right"><input type="checkbox" name="priv.per_delete" #per_delete# /></td>
							</tr>					
						</table>
					</td>					
				</tr>
				<tr>
					<td colspan="2">
						<table width="100%">
							<tr bgcolor="#application.headerColor#"><td colspan="2" align="center">Organizations</td></tr>
							<tr>
								<td>Create</td>
								<td align="right"><input type="checkbox" name="priv.org_create" #org_create# /></td>
							</tr>
							<tr>
								<td>Edit</td>
								<td align="right"><input type="checkbox" name="priv.org_edit" #org_edit# /></td>
							</tr>
							<tr>
								<td>Delete</td>
								<td align="right"><input type="checkbox" name="priv.org_delete" #org_delete# /></td>
							</tr>					
						</table>
					</td>					
				</tr>	
				<tr>
					<td colspan="2">
						<table width="100%">
							<tr bgcolor="#application.headerColor#"><td colspan="2" align="center">Entity</td></tr>
							<tr>
								<td>Create</td>
								<td align="right"><input type="checkbox" name="priv.ent_create" #ent_create# /></td>
							</tr>
							<tr>
								<td>Edit</td>
								<td align="right"><input type="checkbox" name="priv.ent_edit" #ent_edit# /></td>
							</tr>
							<tr>
								<td>Delete</td>
								<td align="right"><input type="checkbox" name="priv.ent_delete" #ent_delete# /></td>
							</tr>					
						</table>
					</td>					
				</tr>						
				<tr>
					<td colspan="2">
						<table width="100%">
							<tr bgcolor="#application.headerColor#"><td colspan="2" align="center">Look-up Values</td></tr>
							<tr>
								<td>Create</td>
								<td align="right"><input type="checkbox" name="priv.lu_create" #lu_create# /></td>
							</tr>
							<tr>
								<td>Edit</td>
								<td align="right"><input type="checkbox" name="priv.lu_edit" #lu_edit# /></td>
							</tr>
							<tr>
								<td>Delete</td>
								<td align="right"><input type="checkbox" name="priv.lu_delete" #lu_delete# /></td>
							</tr>					
						</table>
					</td>					
				</tr>	
			</table>
		</td>
	</tr>
</cfoutput>