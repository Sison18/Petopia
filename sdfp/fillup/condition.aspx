<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="condition.aspx.vb" Inherits="sdfp.condition" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
        <link rel="preconnect" href="https://fonts.googleapis.com"/>
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin=""/>
<link href="https://fonts.googleapis.com/css2?family=Coiny&display=swap" rel="stylesheet"/>
  <link href="../img/signin_icon.png" rel="icon" />
  <title>Fill up - condition</title>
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
      #btnNext {  
        float:right;
        width:8%;
        margin-top:4rem;
        margin-right:33rem;
      }
        #btnNext:hover{
            opacity:60%;
        }
   
     #rblCondition input[type="radio"] {
        appearance: none; 
        border: 10px solid orange;
        border-radius: 50%; 
        outline: none; 
        background-color: transparent; 
        cursor: pointer; 
        width:70px;
        height:70px;
        display: flex;
        justify-content: space-between;
     }
         #rblCondition input[type="radio"]:checked {
            background-color: orange; 
         }
         #rblCondition .label{
             display: flex;
            flex-direction:column; 
            align-items: center; 
            font-size: 25px; 
            color: black; 
            gap:1rem;
            padding-right:7rem;
         }
     #txtSpecified{
         background-color:#F5E9DD;
         padding:1.5rem;
         border:2px solid #FD953A;
         width:40vw;
         display: none; 
         margin-top: 20px; 
     }
     h3 {
          font-family: "Coiny", serif;
         font-weight: 400;  
        font-size: 55px;
        color: #f8ba75; 
        text-shadow: 
            -2px -2px 0 #73372d, 
            2px -2px 0 #73372d,
            -2px 2px 0 #73372d,
            2px 2px 0 #73372d;
     }
     #imgPage{
       position:fixed;
       top:57rem;
       left:50rem;
       width:20vw;
       padding-bottom:100px;
    }
      .label{
         font-family: "Coiny", serif;
     }
  </style>
    <script type="text/javascript">
        function toggleSpecifiedTextbox() {
            var yesOption = document.getElementById('<%= rblCondition.ClientID %>_0');
            var specifiedTextbox = document.getElementById('<%= txtSpecified.ClientID %>');

            if (yesOption.checked) {
                specifiedTextbox.style.display = "block";
            } else {
                specifiedTextbox.style.display = "none";
            }
        }
    </script>
</head>
<body>
    <form id="form1" runat="server">
         <div>
            <asp:Button ID="btnBack" runat="server" Text="&lt;" CssClass="back-button" OnClick="btnBack_Click" />
        </div>
        
        <div style="margin-left: 35rem; margin-top: 10rem;">
            <h3>Has Health Condition?</h3>
            <asp:RadioButtonList ID="rblCondition" runat="server" RepeatDirection="Horizontal" AutoPostBack="false" ClientIDMode="Static" onchange="toggleSpecifiedTextbox()" CssClass="orange-radio-list">
                <asp:ListItem class="label" Text="Yes" Value="Yes" />
                <asp:ListItem class="label" Text="No" Value="No" />
            </asp:RadioButtonList>
            <br />
            <asp:TextBox ID="txtSpecified" runat="server" Placeholder="Specify condition"/>
        </div>
        

        <asp:ImageButton ID="btnNext" runat="server" ImageUrl="../img/nextbutton.png"/>
        <asp:Image ID="imgPage" runat="server" ImageUrl="../img/page7.png"/>
    </form>
</body>
</html>
