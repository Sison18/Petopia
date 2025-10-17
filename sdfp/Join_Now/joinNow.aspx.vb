Imports System.Data.SqlClient
Imports MySql.Data.MySqlClient

Public Class joinNow
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load

    End Sub

    Protected Sub SignUpBtn_Click(sender As Object, e As EventArgs) Handles signUpBtn.Click
        ' Connection string
        Dim connectionString As String = "Server=127.0.0.1; Database=log_indb; Uid=root; Pwd=sison_09182024;"

        ' Retrieve form data
        Dim firstNameValue As String = firstName.Text
        Dim lastNameValue As String = lastName.Text
        Dim birthdayValue As String = $"{year.SelectedValue}-{month.SelectedValue}-{day.SelectedValue}"
        Dim addressValue As String = address.Text
        Dim emailValue As String = email.Text
        Dim passwordValue As String = password.Text
        Dim hashedPassword As String = HashPassword(passwordValue) ' Hash the password for security
        Dim genderValue As String = If(female.Checked, "Female", If(male.Checked, "Male", "Custom"))

        Try
            Using conn As New MySqlConnection(connectionString)
                conn.Open()

                ' SQL query to insert data
                Dim query As String = "INSERT INTO user_info_two (first_name, last_name, birthday, address, email, password, gender) " &
                                      "VALUES (@firstName, @lastName, @birthday, @address, @email, @password, @gender)"

                Using cmd As New MySqlCommand(query, conn)
                    ' Add parameters
                    cmd.Parameters.AddWithValue("@firstName", firstNameValue)
                    cmd.Parameters.AddWithValue("@lastName", lastNameValue)
                    cmd.Parameters.AddWithValue("@birthday", birthdayValue)
                    cmd.Parameters.AddWithValue("@address", addressValue)
                    cmd.Parameters.AddWithValue("@email", emailValue)
                    cmd.Parameters.AddWithValue("@password", hashedPassword)
                    cmd.Parameters.AddWithValue("@gender", genderValue)

                    ' Execute query
                    cmd.ExecuteNonQuery()
                End Using
            End Using

            ' Redirect or display success message
            Response.Write("<script>alert('Registration successful!')</script>")
        Catch ex As MySqlException
            ' Handle exceptions
            Response.Write("<script>alert('Error: " & ex.Message & "')</script>")
        End Try

        Response.Redirect("../Choose_Pet/choosePet.aspx")
    End Sub


    ' Function to hash passwords
    Private Function HashPassword(password As String) As String
        ' Example: Hash password using SHA256
        Dim sha256 As New System.Security.Cryptography.SHA256Managed()
        Dim bytes As Byte() = System.Text.Encoding.UTF8.GetBytes(password)
        Dim hash As Byte() = sha256.ComputeHash(bytes)
        Return Convert.ToBase64String(hash)
    End Function



End Class