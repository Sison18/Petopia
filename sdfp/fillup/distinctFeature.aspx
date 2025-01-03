<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="distinctFeature.aspx.vb" Inherits="sdfp.distinctFeature" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
     <link rel="preconnect" href="https://fonts.googleapis.com"/>
 <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin=""/>
 <link href="https://fonts.googleapis.com/css2?family=Coiny&display=swap" rel="stylesheet"/>
         <link href="../img/signin_icon.png" rel="icon" />
      <title>Fill up - distinct feature</title>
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
        #lblGender {
            font-family: 'Comic Sans MS', 'Arial', sans-serif; 
            font-size: 60px;
            font-weight: bold;
            color: #f8ba75; 
            text-shadow: 
                -2px -2px 0 #73372d, 
                2px -2px 0 #73372d,
                -2px 2px 0 #73372d,
                2px 2px 0 #73372d;
        }
        .container {
            display:flex;
            justify-content:center;
            align-items:center;
            flex-direction:column;
        }

        #imgGolden{
            position:relative;
            z-index:1;
            animation: bounce 1.5s infinite;
        }
        #txtDistinctFeature{
            display:flex;
            justify-content:center;
            background-color:#ECB176;
            border:3px, solid, #ffffff;
            border-radius:20px;
            width:50vw;
            height:18vh;
            position:relative;
            top:-45px;
            text-align:center; 
            font-size:3.5rem;
            color:white;
            font-family: "Coiny", serif;
  font-weight: 400;
        }
        #btnNext {
            float:right;
            width:8%;
            margin-top:1rem;
            margin-right:4rem;
        }
            #btnNext:hover{
                opacity:60%;
            }
        #txtDistinctFeature:hover {
            background-color: #fcbc73;
        }
        #txtDistinctFeature:focus{
            outline: 2px solid white;
        }
        #imgPage{
           margin-top:9rem;
           margin-left:50rem;
           width:20vw;
           padding-bottom:100px;
        }
      @keyframes bounce {
          0%, 100% {
            transform: translateY(0);
          }
          50% {
            transform: translateY(-10px);
          }
}
    </style>

    <script type="text/javascript">
        function clearTextBox(txtDistinctFeature) {
            if (txtDistinctFeature.value === "Distinct Feature") {
                txtDistinctFeature  .value = ""; 
        }
    }   
        function restoreTextBox(txtDistinctFeature) {
            if (txtDistinctFeature.value.trim() === "") {
            txtDistinctFeature.value = "Distinct Feature";
        }
        }
    </script>
</head>
<body>
    <form id="form1" runat="server">
         <div>
            <asp:Button ID="btnBack" runat="server" Text="&lt;" CssClass="back-button" OnClick="btnBack_Click" />
        </div>
        <div class="container">
            <asp:Image ID="imgGolden" runat="server" ImageUrl="../img/golden.png" />
            <asp:TextBox ID="txtDistinctFeature" runat="server"  Text="Distinct Feature" onfocus="clearTextBox(this)"  onblur="restoreTextBox(this)"></asp:TextBox>
        </div>
         <asp:ImageButton ID="btnNext" runat="server" ImageUrl="../img/nextbutton.png"/>
        <asp:Image ID="imgPage" runat="server" ImageUrl="../img/page5.png"/>
    </form>
</body>
</html>
