<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="Information.aspx.vb" Inherits="sdfp.Information" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <link rel="preconnect" href="https://fonts.googleapis.com"/>
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin=""/>
    <link href="https://fonts.googleapis.com/css2?family=Roboto:ital,wght@0,100;0,300;0,400;0,500;0,700;0,900;1,100;1,300;1,400;1,500;1,700;1,900&display=swap" rel="stylesheet"/>
           <link href="../img/signin_icon.png" rel="icon" />
        <title>User information</title>
    <style>
         body{
             background: linear-gradient(to bottom, #fdf3e6, #f5c8a1);
             overflow:hidden;
             height:100vh;
         }
         .back-button {
             background-color: #4A2D26; 
             color: white;
             border: none;
             border-radius: 50%;
             width: 40px;
             height: 40px;
             font-size: 20px;
             text-align: center;
             cursor: pointer;
             margin:1rem;
         }

             .back-button:hover {
                 background-color: #5E3A33;  
             }

         .container{
             display:grid;
             grid-template-columns:repeat(4,1fr);
             border:1px solid white;
             padding:1rem;
             width:70vw;
             margin:100px auto;
             grid-gap:10px;
             padding-left:5rem;
             padding-top:3rem;
         }

         #lblInfo {
             grid-column:1 / 6;
              font-family: "Roboto", serif;
              font-weight: 600;
              font-style: normal;
             font-size:25px;
         }
        
        .txtbox{
            cursor:default;
            height:3vh;
            border: none;
        }
        .txtbox:focus{
            outline:none;
        }

         #btnNext {
             float:right;
             width:8%;
             margin-top:3rem;
             margin-right:8rem;
         }
            #btnNext:hover{
                opacity:60%;
            }
         .info {
             grid-column:1/6;
         }
         #txtName{
             grid-column:1/2;
         }
         #lblAge{
            grid-column:1/2;
        }
         #txtAge{
             grid-column:1/2;
         }
         #lblSN{
             grid-column:1/2;
         }
         #txtSN{
            grid-column:1/2;
        }
         #lblSNDate{
            grid-column:2/3;
            grid-row: 6/7;
        }
         #txtSNDate{
            grid-column:2/3;
        }
         #lblDF{
            grid-column:1/2;
        }
         #txtDF{
            grid-column:1/2;
        }
         .imgProfile{
              grid-column:4/6;
              grid-row: 2/11;
              padding-left:5rem;
         }
         #ImageControl{
             border-radius:50%;
         }
         #txtGender{
             width:60%;
         }
         .label{
              font-family: "Roboto", serif;
              font-weight: 300;
              font-style: normal;
         }
         
    </style>
</head>
<body>
    <form id="form1" runat="server">
         <div>
            <asp:Button ID="btnBack" runat="server" Text="&lt;" CssClass="back-button" OnClick="btnBack_Click" />
        </div>
        <div class="container">
            <div class="info">
                <asp:Label ID="lblInfo" runat="server" Text="Informations:"></asp:Label>
            </div>

            
                 <asp:Label ID="lblName" class="label" runat="server" Text="Name"></asp:Label>
                 <asp:Label ID="lblBreed" class="label" runat="server" Text="Breed"></asp:Label>
                 <asp:Label ID="lblBirthday" class="label" runat="server" Text="Birthday"></asp:Label>
            

            
                <asp:TextBox ID="txtName" class="txtbox" runat="server" ReadOnly="true"></asp:TextBox>
                <asp:TextBox ID="txtBreed" class="txtbox" runat="server" ReadOnly="true"></asp:TextBox>
                <asp:TextBox ID="txtBirthday" class="txtbox" runat="server" ReadOnly="true"></asp:TextBox>
            

            
                 <asp:Label ID="lblAge" class="label" runat="server" Text="Age"></asp:Label>
                 <asp:Label ID="lblWeight" class="label" runat="server" Text="Weight (kg)"></asp:Label>
                 <asp:Label ID="lblGender" class="label" runat="server" Text="Gender"></asp:Label>
           

            
                 <asp:TextBox ID="txtAge" class="txtbox" runat="server" ReadOnly="true"></asp:TextBox>
                 <asp:TextBox ID="txtWeight" class="txtbox" runat="server" ReadOnly="true"></asp:TextBox>
                 <asp:TextBox ID="txtGender" class="txtbox" runat="server" ReadOnly="true"></asp:TextBox>
      
          
               
                 <asp:Label ID="lblSN" class="label" runat="server" Text="Spayed/Neutered"></asp:Label>
                 <asp:TextBox ID="txtSN" class="txtbox" runat="server" ReadOnly="true"></asp:TextBox>
          

           
                 <asp:Label ID="lblSNDate" class="label" runat="server" Text="Spayed/Neutered Date"></asp:Label>
                 <asp:TextBox ID="txtSNDate" class="txtbox" runat="server" ReadOnly="true"></asp:TextBox>
          

           
                <asp:Label ID="lblDF" class="label" runat="server" Text="Distinct Feature/Markings (Optional)"></asp:Label>
                <asp:TextBox ID="txtDF" class="txtbox" runat="server" ReadOnly="true"></asp:TextBox>
            

           





           

            


             <div class="imgProfile">
                 <!-- Image control to display the uploaded image -->
                <asp:Image ID="ImageControl" runat="server" Width="200px" Height="200px"  ImageUrl="../img/profile.png"/>
                <br /><br />
              <!-- FileUpload control for selecting an image -->
              <asp:FileUpload ID="FileUploadControl" runat="server" />
              <br /><br />
          
              <!-- Add button to trigger the image upload -->
              <asp:Button ID="ButtonAdd" runat="server" Text="Add Image" OnClick="ButtonAdd_Click" />
              <br /><br />

              

              <!-- Label for feedback messages -->
              <asp:Label ID="MessageLabel" runat="server" ForeColor="Red"></asp:Label>
          </div>

        </div>

         <asp:ImageButton ID="btnNext" runat="server" ImageUrl="../img/nextbutton.png"/>
        

    </form>
</body>
</html>
