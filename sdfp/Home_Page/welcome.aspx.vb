Public Class welcome
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        ' Simulate server-side processing
        System.Threading.Thread.Sleep(1000) ' Simulates a 3-second delay
    End Sub

    Protected Sub btnHome_Click(sender As Object, e As ImageClickEventArgs) Handles btnHome.Click
        Response.Redirect("home.aspx")
    End Sub

End Class