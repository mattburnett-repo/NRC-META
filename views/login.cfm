<cfif Len(arguments.event.getArg("message"))>
	<cfset theMsg = arguments.event.getArg("message") />
<cfelse>
	<cfset theMsg = "Please Log In" />
</cfif>

<cfset theColspan = "2" />

<cfoutput>
	<html>
		<head>
			<link href="./views/styles.css" type="text/css" rel="stylesheet">
			<title>#application.headTagTitle# -- #theMsg#</title>
		</head>
		<body>		
			<table align="center" border="0" class="assocTable">
				<tr>
					<td>
						<table>							
							<form name="f1" action="index.cfm?event=processUserLogin" method="post">
								<tr class="header"><td colspan="#theColspan#">#application.displayTitle#</td></tr>								
								<tr class="columnHeader"><td colspan="#theColspan#">#theMsg#</td></tr>
								<!--- <cfmodule template="./controls/display/inc_requiredFieldHeader.cfm" context="#url.event#" theColspan="#theColspan#"> --->
								<tr>
									<td class="required">Username</td>
									<td><input type="text" name="user_login_name" value=""></td>
								</tr>
								<tr>
									<td class="required">Password</td>
									<td><input type="password" name="user_password" value=""></td>
								</tr>
								<tr>
									<td colspan="#theColspan#" align="center"><input type="submit" name="submit" value="Log In"></td>
								</tr>
							</form>				
						</table>
					</td>
				</tr>
			</table>		
		</body>
	</html>
</cfoutput>