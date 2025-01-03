<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="logIn.aspx.vb" Inherits="sdfp.logIn" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
        <title>Petopia - Log in or Sign Up</title>

    <link rel="preconnect" href="https://fonts.googleapis.com"/>
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin=""/>
    <link href="https://fonts.googleapis.com/css2?family=Roboto:ital,wght@0,100;0,300;0,400;0,500;0,700;0,900;1,100;1,300;1,400;1,500;1,700;1,900&display=swap" rel="stylesheet"/>
    <link href="img/signin_icon.png" rel="icon" />
    <style>
        body {
            background: linear-gradient(to bottom, #fdf3e6, #f5c8a1);
            height: 100vh; 
            margin: 0; 
            display: flex;
            justify-content: center; 
            align-items: center; 
            font-family: "Roboto", serif;
        }

        #form1 {
            background-color: #FFFFFF;
            height: 65vh;
            width: 23vw;
            border-radius: 2rem;
             box-shadow: 0px 4px 15px rgba(0, 0, 0, 0.1);
        }

        #img {
            width: 150px;
            margin-top: 4rem;
            margin-left: 9rem;
            margin-bottom: 3rem;
            display: inline-block;
            transition: transform 0.5s ease-in-out;
            animation: fadeInBounce 1.5s ease-out; 
        }
            #img:hover {
              transform: rotateY(360deg);
            }

        .container2 {
            height: 365px;
            position: relative;
            left: 2rem;
        }

        #tb_username {
            border: 2px, solid, gray;
            border-radius: 7px;
            Height: 40px;
            Width: 300px;
            position: relative;
            left:1.7rem;
            padding-left:1rem;
            border: 1px solid #ccc;
        }

        #tb_password {
            border: 2px, solid, gray;
            border-radius: 7px;
            Height: 40px;
            Width: 300px;
            position: relative;
            left:1.7rem;
            top: 1.5rem;
            border: 1px solid #ccc;
            padding-left:1rem;
        }

        #l_forgetPass a {
            position: relative;
            left: 2rem;
            top: 2.2rem;
            color: #ECB176;
            text-decoration: none;
            font-size: 15px;
        }

            #l_forgetPass a:hover {
                opacity:40%;
            }

        #btn_signin {
            position: relative;
            left: 2rem;
            top: 4rem;
            background: linear-gradient(to right, #f5a166, #f57c4b);
            border-radius: 2rem;
            border: none;
            color: white;
            font-size: 1.5rem;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            transition: transform 0.2s, background 0.3s, box-shadow 0.3s; 
        }

            #btn_signin:hover {
                border: 2px, solid, #ECB176;
                background: linear-gradient(to right, #f57c4b, #d95f2a); 
                transform: scale(1.05); 
                box-shadow: 0 6px 10px rgba(0, 0, 0, 0.15); 
            }

        .bottomLabel {
            margin-left: 2rem;
            margin-top: 1rem;
            font-size: 1.8rem;
           
            font-weight: 400;
        }
        #joinNow-btn{
            color:#f57c4b;
        } 
            #joinNow-btn:hover{
                opacity:50%;
            }  

        @keyframes fadeInBounce {
          0% {
            opacity: 0;
            transform: scale(0.5) translateY(-50px);
          }
          50% {
            opacity: 0.5;
            transform: scale(1.1) translateY(10px);
          }
          100% {
            opacity: 1;
            transform: scale(1) translateY(0);
          }
        }

        input[type="text"], 
        input[type="password"] {
          outline: none; 
          transition: border-color 0.3s, box-shadow 0.3s; 
        }

        input[type="text"]:focus, 
        input[type="password"]:focus {
          border-color: #f5a166; 
          box-shadow: 0 2px 8px rgba(245, 161, 102, 0.5); 
        }
    </style>
      <script type="text/javascript">
          function togglePassword() {
              var passwordField = document.getElementById("<%= tb_password.ClientID %>");
          }
    </script>
</head>
<body>
     <div class="container">
     <form id="form1" runat="server">
         <img src="img/signin_icon.png" id="img" #alt="Alternate Text"/>
         <div class="container2" >
             <asp:TextBox ID="tb_username" runat="server" placeholder="Username"></asp:TextBox> <br />       
              <asp:TextBox ID="tb_password" runat="server" TextMode="Password" placeholder="Password" /><br />
              
              <asp:Button ID="btn_signin" runat="server" Text="Sign in" Height="50px" Width="309px" /><br />
             
             
         </div>
     </form>
     <div class="bottomLabel">
         <asp:Label ID="l_Ntpc" runat="server" Text="New to PetCare? "></asp:Label>  
         <a href="Join_Now/joinNow.aspx" id="joinNow-btn">Join Now!</a>
     </div>
 </div>
</body>
</html>
