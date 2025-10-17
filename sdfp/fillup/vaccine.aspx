<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="vaccine.aspx.vb" Inherits="sdfp.vaccine" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
        <link rel="preconnect" href="https://fonts.googleapis.com"/>
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin=""/>
<link href="https://fonts.googleapis.com/css2?family=Coiny&display=swap" rel="stylesheet"/>
            <link href="../img/signin_icon.png" rel="icon" />
    <title>Fill up - Vaccine</title>
<style>
    body{
        background: linear-gradient(to bottom, #fdf3e6, #f5c8a1);
        height:100vh;
        overflow:hidden;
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
        #btnNext:hover{
            opacity:60%;
        }

    .dropdownStyle {
        background-color: orange;
        color: black;
        border: none;
        width: 50%;
        padding: 8px;
        font-size: 24px;
        cursor: pointer;
    }

    .dropdownStyle option {
        background-color: white;
        color: black;
    }
    
    .container{
         display: grid;
         grid-template-columns: repeat(4, 1fr);
    }
    .gridItem1{
        grid-column:0/1;
    }
    .gridItem2{
        grid-column:2/5;
        padding-left:8rem;
        padding-top:1rem;
    }
    .gridItem3{
        grid-column:1/5;
        padding-top:8rem;
        padding-left:15rem;
        width:100vw;
    }
    .gridItem4{
        grid-column:3/5;
        padding-left:17rem;
        
    }
    .gridItem5{
        grid-column:1/3;
        padding-top:10.5rem;
        padding-left:50rem;
    }
    .gridItem6{
        grid-column:4/5;
        padding-left:0.5rem;
        padding-top:0.5rem;
    }
     #imgPage{
       position:fixed;
         top:57rem;
         left:50rem;
       width:20vw;
      
    }
     #vaccine{
            font-family: "Coiny", serif;
            font-weight: 400;
            font-size: 80px;
            color: #f8ba75; 
            text-shadow: 
                -2px -2px 0 #73372d, 
                2px -2px 0 #73372d,
                -2px 2px 0 #73372d,
                2px 2px 0 #73372d;
     }
     .animatedImage {
        width: 400px;
        animation: bounce 2s infinite;
    }

    /* Keyframes for bounce animation */
    @keyframes bounce {
        0%, 20%, 50%, 80%, 100% {
            transform: translateY(0);
        }
        40% {
            transform: translateY(-30px);
        }
        60% {
            transform: translateY(-15px);
        }
    }
</style>

</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
             <div class="gridItem1">
                <asp:Button ID="btnBack" runat="server" Text="&lt;" CssClass="back-button" OnClick="btnBack_Click" />
            </div>
       
            <div class="gridItem2">
                <asp:Label ID="vaccine" runat="server" Text="Type of Vaccine"></asp:Label>
            </div>

            <div class="gridItem3">
                <asp:DropDownList ID="ddlVaccines" runat="server" CssClass="dropdownStyle" Height="70px" >
                    <asp:ListItem Text="🡳"></asp:ListItem>
                    <asp:ListItem Text="Rabies" Value="Rabies"></asp:ListItem>
                    <asp:ListItem Text="DA2PP (Distemper, Adenovirus, Parvovirus, Parainfluenza)" Value="DA2PP"></asp:ListItem>
                    <asp:ListItem Text="Bordetella bronchiseptica (Kennel Cough)" Value="Bordetella"></asp:ListItem>
                    <asp:ListItem Text="Leptospirosis" Value="Leptospirosis"></asp:ListItem>
                    <asp:ListItem Text="Lyme Disease" Value="LymeDisease"></asp:ListItem>
                    <asp:ListItem Text="Canine Influenza (CIV)" Value="CIV"></asp:ListItem>
                    <asp:ListItem Text="NONE" Value="None"></asp:ListItem>
                </asp:DropDownList>
            </div>

            <div class="gridItem4">
                <asp:Image ID="Image1" runat="server" CssClass="animatedImage" ImageUrl="../img/vaccinepet.png" Width="400px" />
            </div>

            <div class="gridItem5">
                <asp:Image ID="imgPage" runat="server" ImageUrl="../img/page9.png"/>
            </div>

            <div class="gridItem6">
                <asp:ImageButton ID="btnNext" runat="server" ImageUrl="../img/nextbutton.png" Width="150px"/>
            </div>
        </div>
         
        
       
    </form>
</body>
</html>
