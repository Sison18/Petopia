<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="gender.aspx.vb" Inherits="sdfp.gender" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
        <link rel="preconnect" href="https://fonts.googleapis.com"/>
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin=""/>
<link href="https://fonts.googleapis.com/css2?family=Coiny&display=swap" rel="stylesheet"/>
            <link href="../img/signin_icon.png" rel="icon" />
        <title>Fill up - gender</title>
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
             font-family: "Coiny", serif;
            font-weight: 400;     
            font-size: 70px;
            color: #f8ba75; 
            text-shadow: 
                -2px -2px 0 #73372d, 
                2px -2px 0 #73372d,
                -2px 2px 0 #73372d,
                2px 2px 0 #73372d;
        }

        .container {
            display:flex;
            flex-direction:column;
            justify-content:center;
            align-items:center;
            position:relative;
        }
        #btnPink{
             position:relative;
             top:20px;
             right:30px;   
             border: none;
             border-radius: 15px;
             padding: 10px;
             cursor: pointer; 
             transition: transform 0.3s ease, box-shadow 0.3s ease, background-color 0.3s ease;
        }
            #btnPink:hover {
                transform: translateY(-10px) scale(1.05); 
                box-shadow: 0 8px 12px rgba(0, 0, 0, 0.2);
                background-color: #FBCFE8; 
            }

               #btnPink:hover img {
                    transform: rotate(-5deg) scale(1.1); 
                    transition: transform 0.3s ease; 
                }

                #btnPink:hover span {
                    color: #d9534f; 
                    transition: color 0.3s ease; 
                }
         #btnBlue{
            position:relative;
            top:20px;
            left:30px;
            border: none;
            border-radius: 15px;
            padding: 10px;
            cursor: pointer;
            transition: transform 0.3s ease, box-shadow 0.3s ease, background-color 0.3s ease;
         }

                #btnBlue:hover {
                    transform: translateY(-10px) scale(1.05); 
                    box-shadow: 0 8px 12px rgba(0, 0, 0, 0.2);
                    background-color: #DBEAFE; 
                }

                   #btnBlue:hover img {
                        transform: rotate(-5deg) scale(1.1); 
                        transition: transform 0.3s ease; 
                    }

                    #btnBlue:hover span {
                        color: #d9534f; 
                        transition: color 0.3s ease; 
                    }
        #imgPups {
             position:relative;
             bottom:90px;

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
          <div>
            <asp:Button ID="btnBack" runat="server" Text="&lt;" CssClass="back-button" OnClick="btnBack_Click" />
         </div>
        <div class="container">
            <asp:Label ID="lblGender" runat="server" Text="Gender"></asp:Label>
            <div class="img-btn">
                <asp:ImageButton ID="btnPink" runat="server"  ImageUrl="../img/pink.png" Width="45%"/>
                <asp:ImageButton ID="btnBlue" runat="server"  ImageUrl="../img/blue.png" Width="45%"/>
            </div>
            <asp:Image ID="imgPups" runat="server"  ImageUrl="../img/pups.png" Width="25%" CssClass="animatedImage"/>
        </div>
    </form>
</body>
</html>
