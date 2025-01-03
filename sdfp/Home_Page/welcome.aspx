<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="welcome.aspx.vb" Inherits="sdfp.welcome" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
         <link href="../img/signin_icon.png" rel="icon" />
     <title>Petopia</title>
    <style>
         body{
             background:#F6DCC1;
           
           
         }
         #imgText{
             position:absolute;
             top:2rem;
             left:18rem;
         }
         #imgPaw{
             position:absolute;
             top:2rem;
             left:12rem;
            
         }
         #btnHome{
             position:absolute;
             top:45rem;
             left:90rem;
             padding-top:5px;
             transition: transform 0.3s ease, box-shadow 0.3s ease;
         }
         #btnHome:hover{
            background-color:#ECB176;
            border-radius:20px;
            transform: translateY(-10px) scale(1.05); 
        }
         .text{
             position:absolute;
             top:35rem;
             left:54rem;
             font-weight:100;
             font-size:50px;
         }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <asp:Image ID="imgText" runat="server" ImageURL="../img/wText.png" Width="70%"/> <br />
            <div>
                <asp:Image ID="imgPaw" runat="server" ImageURL="../img/wPaw.png"  Width="80%"/> <br />
                <div class="text">
                    <asp:Label ID="txtWelcome" runat="server" Text="Welcome "></asp:Label><br />
                    <asp:Label ID="Label2" runat="server" Text="to Petopia "></asp:Label>
                </div>
            </div>
        </div>
        <asp:ImageButton ID="btnHome" runat="server" ImageURL="../img/wButton.png"  Width="13%"/>
    </form>
</body>
</html>
