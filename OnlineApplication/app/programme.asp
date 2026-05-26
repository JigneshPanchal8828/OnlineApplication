<!-- #include file="header-admin.inc" -->

<%

	strTask = Request.Querystring("task")
	
	strMonthNow = Month(now)
	strDayNow = Day(now)
	strYearNow = Year(now)
	
	strDateNow = strYearNow & "-" & strMonthNow & "-" & strDayNow
	
	Response.Write strDateNow
	
	strHourNow = Hour(now)
	strMinuteNow = Minute(now)
	strSecondNow = Second(now)
	strTimeNow = strHourNow & ":" & strMinuteNow & ":" & strSecondNow

	Select Case strTask
	Case "create"
	Call Create
	Case "update"
	Call Update2
	End Select

'############# View Sub

Sub Create

'Now enter the rest of the info

		Set objAddContact = Server.CreateObject("ADODB.Command")
		
		objAddContact.ActiveConnection = strConnect
		
		objAddContact.CommandText = "insert into oa_programme (oa_email, prog_id, mode, entry_point, starting_year) values ('" & Session("email") & "','" & Request.Form("prog_id") & "','" & Request.Form("mode") & "','" & Request.Form("entry_point") & "','" & Request.Form("starting_year") & "')"

		objAddContact.CommandType = adCmdText
		objAddContact.Execute

		Set objAddContact = Nothing

		strPage = "view_programme.asp"

		Response.Redirect("view_programme.asp")
 


	End Sub
	
	Sub Update2
	Set objUpdateContact = Server.CreateObject("ADODB.Command")
		
		objUpdateContact.ActiveConnection = strConnect

		objUpdateContact.CommandText = "update oa_programme set prog_id = '" & Request.Form("prog_id") & "', mode='" & Request.Form("mode") & "', entry_point = '" & Request.Form("entry_point") & "', starting_year = '" & Request.Form("starting_year") & "' where oa_email = '" & Session("email") & "'"

		objUpdateContact.CommandType = adCmdText
		objUpdateContact.Execute

		Set objUpdateContact = Nothing
		
		IF(Request.Form("Submit")="Next Page") Then
			Response.Redirect("oa_educational.asp")
		Else
			Response.Redirect("view_programme.asp")
		End If
		
	
	End Sub
	


	%>