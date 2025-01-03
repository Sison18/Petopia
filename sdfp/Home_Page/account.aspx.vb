Imports System.Data.SqlClient
Imports System.IO

Public Class account
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
        ' Simulate server-side processing
        'System.Threading.Thread.Sleep(1000) ' Simulates a 3-second delay

        ' S E A R C H '
        ' Perform search if the search box is not empty
        If IsPostBack Then
            Dim searchQuery As String = txtSearch.Text.Trim()
            If Not String.IsNullOrEmpty(searchQuery) Then
                ' Search and bind the results
                Dim results As DataTable = SearchDatabase(searchQuery)
                ' gvResults.DataSource = results
                ' gvResults.DataBind()
            End If
        End If

        If Not IsPostBack Then
            LoadNotifications()
        End If
    End Sub

    ' NOTIFICATION '
    Private Sub LoadNotifications()
        ' Simulate fetching notifications from a database or API
        Dim notifications As New List(Of Notification) From {
            New Notification With {.Message = "Mamamu commented on your post.", .Time = "1m"},
            New Notification With {.Message = "UnggoySiMax liked your photo.", .Time = "1h"},
            New Notification With {.Message = "Your Location has been updated.", .Time = "2h"},
            New Notification With {.Message = "We have a new dietary plan for you to check out!", .Time = "3h"},
            New Notification With {.Message = "hahahahhdjshfawehglkjd", .Time = "1d"},
             New Notification With {.Message = "We have a new dietary plan for you to check out!", .Time = "3h"},
              New Notification With {.Message = "We have a new dietary plan for you to check out!", .Time = "3h"},
               New Notification With {.Message = "We have a new dietary plan for you to check out!", .Time = "3h"}
        }

        ' Bind the list to the repeater
        rptNotifications.DataSource = notifications
        rptNotifications.DataBind()
    End Sub

    ' Class to represent a notification
    Public Class Notification
        Public Property Message As String
        Public Property Time As String
    End Class

    ' S E A R C H '
    Private Function SearchDatabase(query As String) As DataTable
        ' Replace with your connection string
        Dim connectionString As String = "YourConnectionStringHere"
        Dim queryString As String = "SELECT * FROM YourTable WHERE YourColumn LIKE @SearchQuery"

        Dim dataTable As New DataTable()

        Using connection As New SqlConnection(connectionString)
            Using command As New SqlCommand(queryString, connection)
                command.Parameters.AddWithValue("@SearchQuery", "%" & query & "%")
                Dim adapter As New SqlDataAdapter(command)
                adapter.Fill(dataTable)
            End Using
        End Using

        Return dataTable
    End Function

    ' l O G O U T '
    Protected Sub btnLogout_Click(sender As Object, e As EventArgs)
        Session.Abandon()

        FormsAuthentication.SignOut()

        Response.Redirect("~/Login.aspx")
    End Sub


    ' M A P '
    Protected Sub btnShowMap_Click(sender As Object, e As EventArgs)
        Dim closeButton As String = "<button type='button' class='close-button' onclick='closeMapPanel()'>×</button>"
        Dim mapIframe As String = "<iframe src=""https://www.google.com/maps/embed?pb=!1m16!1m12!1m3!1d61796.62357157718!2d121.06421596189344!3d14.525456241032684!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!2m1!1spet%20clinic%20near%20me!5e0!3m2!1sen!2sph!4v1733808716740!5m2!1sen!2sph"" width=""1400"" height=""700"" style=""border:0;"" allowfullscreen="" loading=""lazy"" referrerpolicy=""no-referrer-when-downgrade""></iframe>"

        mapContainer.Controls.Add(New Literal With {.Text = closeButton & mapIframe})
        mapContainer.Visible = True
    End Sub

    Protected Sub btnHeart_Click(sender As Object, e As ImageClickEventArgs) Handles btnHeart.Click
        Response.Redirect("health.aspx")
    End Sub

    Protected Sub btnVR_Click(sender As Object, e As EventArgs) Handles btnVR.Click
        Response.Redirect("vaccination.aspx")
    End Sub

    Protected Sub btnEnrichment_Click1(sender As Object, e As EventArgs) Handles btnEnrichment.Click
        Response.Redirect("enrichement.aspx")
    End Sub

    Protected Sub btnAccount_Click(sender As Object, e As EventArgs) Handles btnAccount.Click
        Response.Redirect("account.aspx")
    End Sub
    Protected Sub btnHome_Click(sender As Object, e As ImageClickEventArgs)
        Response.Redirect("home.aspx")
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

    Protected Sub btnEditInformation_Click(sender As Object, e As EventArgs) Handles btnEditInformation.Click
        ' Show the TextBox and hide the Label
        txtInformation.Text = lblInformation.Text
        txtInformation2.Text = lblInformation2.Text
        txtInformation3.Text = lblInformation3.Text
        txtInformation4.Text = lblInformation4.Text

        lblInformation.Visible = False
        txtInformation.Visible = True

        lblInformation2.Visible = False
        txtInformation2.Visible = True

        lblInformation3.Visible = False
        txtInformation3.Visible = True

        lblInformation4.Visible = False
        txtInformation4.Visible = True
    End Sub
End Class