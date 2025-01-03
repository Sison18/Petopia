Public Class gender
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load

    End Sub
    Protected Sub btnBack_Click(sender As Object, e As EventArgs) Handles btnBack.Click
        Response.Redirect("weight.aspx")
    End Sub

    Protected Sub btnBlue_Click(sender As Object, e As ImageClickEventArgs) Handles btnBlue.Click
        Response.Redirect("distinctFeature.aspx")
    End Sub

    Protected Sub btnPink_Click(sender As Object, e As ImageClickEventArgs) Handles btnPink.Click
        Response.Redirect("distinctFeature.aspx")
    End Sub

End Class