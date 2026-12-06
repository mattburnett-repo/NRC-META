<!--- 
	this file provides global vars to the application as an include for Application.cf?, 
		and is also used as an include for the remote methods in remote cfc's found in the model
		nodes.
--->

<cfset application.headTagTitle = "META Version 0.3 (Proof of Concept/Demonstration of Functionality)" />
<cfset application.displayTitle = "META Version 0.3 <br/> (Proof of Concept/Demonstration of Functionality)" />
<cfset application.dsn = "META_DSN" />

<!--- these are used mostly for the cfc remoting/ajax stuff --->
<cfset Application.HTTP_ROOT = "http://#cgi.SERVER_NAME#/META" />
<cfset Application.REMOTING_ROOT = Application.HTTP_Root & "/model" />

<!--- this is a list of events that won't trip the authentication filter/event --->
<cfset application.l_authEvents = "login,processUserLogin,processUserLogout" />