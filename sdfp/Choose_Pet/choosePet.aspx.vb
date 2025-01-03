Public Class choosePet
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load

    End Sub
    Protected Sub btnDog_Click(sender As Object, e As ImageClickEventArgs) Handles btnDog.Click
        Response.Redirect("../fillup/fillUp.aspx")
    End Sub
    Protected Sub btnCat_Click(sender As Object, e As ImageClickEventArgs) Handles btnCat.Click
        Response.Redirect("../Cat/fillUp.aspx")
    End Sub

    Protected Sub btnRat_Click(sender As Object, e As ImageClickEventArgs) Handles btnRat.Click
        Response.Redirect("../logIn.aspx")
    End Sub

    Protected Sub btnSnake_Click(sender As Object, e As ImageClickEventArgs) Handles btnSnake.Click
        Response.Redirect("../logIn.aspx")
    End Sub

    Protected Sub btnFerret_Click(sender As Object, e As ImageClickEventArgs) Handles btnFerret.Click
        Response.Redirect("../logIn.aspx")
    End Sub

    Protected Sub btnBird_Click(sender As Object, e As ImageClickEventArgs) Handles btnBird.Click
        Response.Redirect("../logIn.aspx")
    End Sub

    Protected Sub btnRabbit_Click(sender As Object, e As ImageClickEventArgs) Handles btnRabbit.Click
        Response.Redirect("../logIn.aspx")
    End Sub

    Protected Sub btnFish_Click(sender As Object, e As ImageClickEventArgs) Handles btnFish.Click
        Response.Redirect("../logIn.aspx")
    End Sub

    Protected Sub ImageButton3_Click(sender As Object, e As ImageClickEventArgs) Handles ImageButton3.Click
        Response.Redirect("../logIn.aspx")
    End Sub
End Class