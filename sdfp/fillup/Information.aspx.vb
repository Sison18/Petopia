Imports System.IO
Imports MySql.Data.MySqlClient

Public Class Information
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs) Handles Me.Load
        If Not IsPostBack Then
            LoadData()
        End If
    End Sub

    Private Sub LoadData()
        ' Connection string to connect to your MySQL database
        Dim connectionString As String = "Server=127.0.0.1;Database=petrecords;Uid=root;Pwd=sison_09182024;"
        Dim query As String = "SELECT Name, Breed, Birthday, Age, Weight, Gender, SpayedNeutered, SNDate, DistinctFeature FROM Pets WHERE ID = @ID"

        Using connection As New MySqlConnection(connectionString)
            Try
                connection.Open()
                Dim cmd As New MySqlCommand(query, connection)
                cmd.Parameters.AddWithValue("@ID", Request.QueryString("id")) ' Assuming you're passing an ID via query string

                Dim reader As MySqlDataReader = cmd.ExecuteReader()

                If reader.Read() Then
                    ' Assign the data from the database to the TextBoxes
                    txtName.Text = reader("Name").ToString()
                    txtBreed.Text = reader("Breed").ToString()
                    txtBirthday.Text = Convert.ToDateTime(reader("Birthday")).ToString("yyyy-MM-dd")
                    txtAge.Text = reader("Age").ToString()
                    txtWeight.Text = reader("Weight").ToString()
                    txtGender.Text = reader("Gender").ToString()
                    txtSN.Text = If(reader("SpayedNeutered").ToString() = "1", "Yes", "No")
                    txtSNDate.Text = If(IsDBNull(reader("SNDate")), "", Convert.ToDateTime(reader("SNDate")).ToString("yyyy-MM-dd"))
                    txtDF.Text = reader("DistinctFeature").ToString()
                Else
                    MessageLabel.Text = "No data found for the specified ID."
                End If

                reader.Close()
            Catch ex As Exception
                MessageLabel.Text = "Error: " & ex.Message
            End Try
        End Using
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