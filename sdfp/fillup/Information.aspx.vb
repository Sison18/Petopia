Imports System.IO

Public Class Information
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load

    End Sub

    Protected Sub btnBack_Click(sender As Object, e As EventArgs) Handles btnBack.Click
        Response.Redirect("vaccine.aspx")
    End Sub

    Protected Sub btnNext_Click(sender As Object, e As ImageClickEventArgs) Handles btnNext.Click
        Response.Redirect("../Home_Page/welcome.aspx")
    End Sub

    Protected Sub ButtonAdd_Click(sender As Object, e As EventArgs) Handles ButtonAdd.Click
        If FileUploadControl.HasFile Then
            Try
                ' Validate the file type (optional, only allow images)
                Dim allowedExtensions As String() = {".jpg", ".jpeg", ".png", ".gif"}
                Dim fileExtension As String = Path.GetExtension(FileUploadControl.FileName).ToLower()

                If Not allowedExtensions.Contains(fileExtension) Then
                    MessageLabel.Text = "Only image files (.jpg, .jpeg, .png, .gif) are allowed."
                    Exit Sub
                End If

                ' Set the folder path to save the uploaded image
                Dim folderPath As String = Server.MapPath("~/Uploads/")

                ' Create the folder if it does not exist
                If Not Directory.Exists(folderPath) Then
                    Directory.CreateDirectory(folderPath)
                End If

                ' Save the uploaded file to the server
                Dim filePath As String = folderPath & Path.GetFileName(FileUploadControl.FileName)
                FileUploadControl.SaveAs(filePath)

                ' Display the uploaded image in the Image control
                ImageControl.ImageUrl = "~/Uploads/" & Path.GetFileName(FileUploadControl.FileName)
            Catch ex As Exception
                ' Handle errors during upload
                MessageLabel.Text = "Error uploading the image: " & ex.Message
            End Try
        Else
            ' If no file is selected, prompt the user
            MessageLabel.Text = "Please select an image to upload."
        End If
    End Sub
End Class