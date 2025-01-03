Public Class fillUp
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load

    End Sub

    Protected Sub btnBack_Click(sender As Object, e As EventArgs) Handles btnBack.Click
        Response.Redirect("../Choose_Pet/choosePet.aspx")
    End Sub

    Protected Sub btnNext_Click(sender As Object, e As ImageClickEventArgs) Handles btnNext.Click
        Response.Redirect("breed.aspx")
    End Sub

End Class