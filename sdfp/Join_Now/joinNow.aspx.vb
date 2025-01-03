Public Class joinNow
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load

    End Sub

    Protected Sub SignUpBtn_Click(sender As Object, e As EventArgs) Handles signUpBtn.Click
        Dim firstName As String = Me.firstName.Text
        Dim lastName As String = Me.lastName.Text
        Dim selectedMonth As String = Me.month.SelectedValue
        Dim selectedDay As String = Me.day.SelectedValue
        Dim selectedYear As String = Me.year.SelectedValue
        Dim address As String = Me.address.Text
        Dim email As String = Me.email.Text
        Dim password As String = Me.password.Text

        Dim gender As String = ""
        If Me.female.Checked Then
            gender = "Female"
        ElseIf Me.male.Checked Then
            gender = "Male"
        ElseIf Me.custom.Checked Then
            gender = "Custom"
        End If

        If String.IsNullOrEmpty(firstName) Or String.IsNullOrEmpty(lastName) Or String.IsNullOrEmpty(address) Or String.IsNullOrEmpty(email) Or String.IsNullOrEmpty(password) Then
            Response.Write("<script>alert('Please fill in all required fields.')</script>")
            Return
        End If

        Response.Redirect("../Choose_Pet/choosePet.aspx")
    End Sub

End Class