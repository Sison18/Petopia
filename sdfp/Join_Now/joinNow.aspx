<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="joinNow.aspx.vb" Inherits="sdfp.joinNow" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
         <link href="joinNow.css" rel="stylesheet" />
     <link href="../img/signin_icon.png" rel="icon" />
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet"/>
     <title>Sign Up</title>
    <style>
        body {
             background: linear-gradient(to bottom, #fdf3e6, #f5c8a1);
             height: 100vh; 
             margin: 0; 
             font-family: 'Poppins', sans-serif;
            display: flex;
            justify-content: center; 
            align-items: center; 
             overflow:hidden;
        }

        .container {
            width: 19vw;
            border: 1px, solid, #591F09;
            background: #fcbc73;
            border-radius: 3rem;
            margin:0 auto;
        }

        .img_paw {
            width: 80px;
            padding-top: 1.5rem;
            padding-bottom: 1rem;
            padding-left: 2rem;
    
        }

        #l_petopia {
            font-size: 3rem;
            position: relative;
            bottom: 1.5rem;
            left: 1rem;
            color:snow;
        }

        #signUpContainer {
            display: grid;
            grid-template-columns: 1fr,1fr,1fr;
            grid-auto-rows: 1fr,1fr,1fr,1fr,1fr,1fr,1fr,1fr,1fr,1fr,1fr;
            width: auto;
            margin-top: 3rem;
            border: 1px, solid, #fff7f0;
            background: white;
            border-radius: 12px;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.1);
        }
        #fullname {
            grid-column: 1 / 3;
    
        }
            #fullname #firstName {
                width: 180px;
                height: 30px;
                background: #fff9ec;
                border: 1px, solid, #fed59a;  
                border-radius:8px;
                padding-left:0.8rem;
                margin-left:1.3rem;
                outline:none;
            }
            #fullname #lastName {
                width: 180px;
                height: 30px;
                background: #fff9ec;
                border: 1px, solid, #fed59a;
                border-radius:8px;
                padding-left:0.8rem;
                outline:none;
            }
            #header {
                grid-column: 1 / 3;
                text-align: center;
                font-size: 30px;
                color: #f57c4b;
                
            }
        .birthday {
            grid-column: 1 / 3;
            padding-top: 1.5rem;
            padding-bottom: 0.3rem;
            font-size: 0.7rem;
            margin-left:1.3rem;
        }
        #birth {
            grid-column: 1 / 3;
            padding-bottom: 1rem;
             margin-left:1.3rem;

        }
        #address {
            grid-column: 1 / 3;
            height: 40px;
            width:20vw;
            margin-bottom: 1rem;
            background: #fff9ec;
            border: 1px, solid, #fed59a;
            margin-left:1.3rem;
            margin-right:0.8rem;
            border-radius:8px;
            padding-left:0.8rem;
            outline:none;
        }
        .radio-container {
            grid-column: 1 / 3;
            display: flex;
            gap: 10px;
            padding-bottom: 1rem;
            margin:0 auto;
        }
        .radio-item {
            border: 1px, solid, #ffe9c3;
            width: 100%;
            background: #fff9ec;
        }
        #password {
            grid-column: 1 / 3;
            height: 30px;
            margin-bottom: 2rem;
            background: #fff9ec;
            border: 1px, solid, #fed59a;
            margin-left:1.3rem;
            width:20vw;
            border-radius:8px;
            padding-left:0.8rem;
            outline:none;
        }
        #email {
            grid-column: 1 / 3;
            height: 30px;
            margin-bottom: 1rem;
            background: #fff9ec;
            border: 1px, solid, #fed59a;
            margin-left:1.3rem;
            width:20vw;
            border-radius:8px;
            outline:none;
            padding-left:0.8rem;
        }
        #signUp {
            grid-column: 1 / 3;
            width: 20%;
            margin: 0 auto;
            margin-bottom: 1rem;
        }
        .footer {
            grid-column: 1 / 3;
            text-align: center;
            margin-bottom: 0.7rem;
            margin-top: 1.7rem;
            margin-bottom:3rem;
            font-size: 14px;
            color: #333;
        }
            .footer a {
              color: #f57c4b;
              text-decoration: none;
              font-weight: bold;
              transition: color 0.3s;
            }

            .footer a:hover {
              color: #d95f2a;
            }
        #signUpBtn {
            width:100%;
            appearance: none;
            background-color: #FCFCFD;
            border-radius: 4px;
            border-width: 0;
            box-shadow: rgba(45, 35, 66, 0.4) 0 2px 4px,rgba(45, 35, 66, 0.3) 0 7px 13px -3px,#D6D6E7 0 -3px 0 inset;
            box-sizing: border-box;
            color: #36395A;
            cursor: pointer;
            font-family: "JetBrains Mono",monospace;
            height: 45px;
            justify-content: center;
            line-height: 1;
            list-style: none;
            text-decoration: none;
            transition: box-shadow .15s,transform .15s;
            user-select: none;
            -webkit-user-select: none;
            touch-action: manipulation;
            will-change: box-shadow,transform;
            font-size: 18px;
            position:relative;
            left:170px;
            top: 0px;
        }
        #signUpBtn:focus {
            box-shadow: #D6D6E7 0 0 0 1.5px inset, rgba(45, 35, 66, 0.4) 0 2px 4px, rgba(45, 35, 66, 0.3) 0 7px 13px -3px, #D6D6E7 0 -3px 0 inset;
        }
        #signUpBtn:hover {
            box-shadow: rgba(45, 35, 66, 0.4) 0 4px 8px, rgba(45, 35, 66, 0.3) 0 7px 13px -3px, #D6D6E7 0 -3px 0 inset;
            transform: translateY(-2px);
        }
        #signUpBtn:active {
            box-shadow: #D6D6E7 0 3px 7px inset;
            transform: translateY(2px);
        }

        .custom-line {
            border: none;
            border-top: 1px solid white;
            width: 100%;
            grid-column:1/3;
            padding-bottom:2rem;
        }
         .logo {
           position:relative;
           top:3rem;
           left:12rem;
         }

         .logo img {
           height: 80px;
           animation: bounce 1.5s infinite;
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
</head>
<body>
     <form id="form1" runat="server">
    

    <div id="signUpContainer">
        <div class="logo">
          <img src="../img/jumpingCat.png" alt="Logo"/>
        </div>
        <p id="header">Create a new account</p>



        <div id="fullname">
            <asp:TextBox ID="firstName" runat="server" placeholder="First name" CssClass="input-box"></asp:TextBox>
            <asp:TextBox ID="lastName" runat="server" placeholder="Last name" CssClass="input-box"></asp:TextBox>
        </div>

        <label class="birthday">Birthday</label>
        <div id="birth">
            <asp:DropDownList ID="month" runat="server">
                <asp:ListItem Value="Jan">Jan</asp:ListItem>
                <asp:ListItem Value="Feb">Feb</asp:ListItem>
                <asp:ListItem Value="Mar">Mar</asp:ListItem>
                <asp:ListItem Value="Apr">Apr</asp:ListItem>
                <asp:ListItem Value="May">May</asp:ListItem>
                <asp:ListItem Value="Jun">Jun</asp:ListItem>
                <asp:ListItem Value="Jul">Jul</asp:ListItem>
                <asp:ListItem Value="Aug">Aug</asp:ListItem>
                <asp:ListItem Value="Sep">Sep</asp:ListItem>
                <asp:ListItem Value="Oct">Oct</asp:ListItem>
                <asp:ListItem Value="Nov">Nov</asp:ListItem>
                <asp:ListItem Value="Dec">Dec</asp:ListItem>
               
            </asp:DropDownList>
            <asp:DropDownList ID="day" runat="server">
                 <asp:ListItem Value="1">1</asp:ListItem>
                 <asp:ListItem Value="2">2</asp:ListItem>
                 <asp:ListItem Value="3">3</asp:ListItem>
                 <asp:ListItem Value="4">4</asp:ListItem>
                 <asp:ListItem Value="5">5</asp:ListItem>
                 <asp:ListItem Value="6">6</asp:ListItem>
                 <asp:ListItem Value="7">7</asp:ListItem>
                 <asp:ListItem Value="8">8</asp:ListItem>
                 <asp:ListItem Value="9">9</asp:ListItem>
                 <asp:ListItem Value="10">10</asp:ListItem>
                 <asp:ListItem Value="11">11</asp:ListItem>
                 <asp:ListItem Value="12">12</asp:ListItem>
                 <asp:ListItem Value="13">13</asp:ListItem>
                 <asp:ListItem Value="14">14</asp:ListItem>
                 <asp:ListItem Value="15">15</asp:ListItem>
                 <asp:ListItem Value="16">16</asp:ListItem>
                 <asp:ListItem Value="17">17</asp:ListItem>
                 <asp:ListItem Value="18">18</asp:ListItem>
                 <asp:ListItem Value="19">19</asp:ListItem>
                 <asp:ListItem Value="20">20</asp:ListItem>
                 <asp:ListItem Value="21">21</asp:ListItem>
                 <asp:ListItem Value="22">22</asp:ListItem>
                 <asp:ListItem Value="23">23</asp:ListItem>
                 <asp:ListItem Value="24">24</asp:ListItem>
                 <asp:ListItem Value="25">25</asp:ListItem>
                 <asp:ListItem Value="26">26</asp:ListItem>
                 <asp:ListItem Value="27">27</asp:ListItem>
                 <asp:ListItem Value="28">28</asp:ListItem>
                 <asp:ListItem Value="29">29</asp:ListItem>
                 <asp:ListItem Value="30">30</asp:ListItem>
                <asp:ListItem Value="31">31</asp:ListItem>
               
            </asp:DropDownList>
            <asp:DropDownList ID="year" runat="server">
                <asp:ListItem Value="2024">2024</asp:ListItem>
                <asp:ListItem Value="2023">2023</asp:ListItem>
                <asp:ListItem Value="2022">2022</asp:ListItem>
                <asp:ListItem Value="2021">2021</asp:ListItem>
                <asp:ListItem Value="2020">2020</asp:ListItem>
                <asp:ListItem Value="2019">2019</asp:ListItem>
                <asp:ListItem Value="2018">2018</asp:ListItem>
                <asp:ListItem Value="2017">2017</asp:ListItem>
                <asp:ListItem Value="2016">2016</asp:ListItem>
                <asp:ListItem Value="2015">2015</asp:ListItem>
                <asp:ListItem Value="2014">2014</asp:ListItem>
                <asp:ListItem Value="2013">2013</asp:ListItem>
                <asp:ListItem Value="2012">2012</asp:ListItem>
                <asp:ListItem Value="2011">2011</asp:ListItem>
                <asp:ListItem Value="2010">2010</asp:ListItem>
                <asp:ListItem Value="2009">2009</asp:ListItem>
                <asp:ListItem Value="2008">2008</asp:ListItem>
                <asp:ListItem Value="2007">2007</asp:ListItem>
                <asp:ListItem Value="2006">2006</asp:ListItem>
                <asp:ListItem Value="2005">2005</asp:ListItem>
                <asp:ListItem Value="2004">2004</asp:ListItem>
                <asp:ListItem Value="2003">2003</asp:ListItem>
                <asp:ListItem Value="2002">2002</asp:ListItem>
                <asp:ListItem Value="2001">2001</asp:ListItem>
                <asp:ListItem Value="2000">2000</asp:ListItem>
              
            </asp:DropDownList>
        </div>

        <asp:TextBox ID="address" runat="server" placeholder="Address" CssClass="input-box"></asp:TextBox>

      
        <div class="radio-container">
            <asp:RadioButton ID="female" runat="server" GroupName="gender" Text="Female" />
            <asp:RadioButton ID="male" runat="server" GroupName="gender" Text="Male" />
            <asp:RadioButton ID="custom" runat="server" GroupName="gender" Text="Custom" />
        </div>

        <asp:TextBox ID="email" runat="server" placeholder="Email" CssClass="input-box"></asp:TextBox>
        <asp:TextBox ID="password" runat="server" placeholder="Password" CssClass="input-box" TextMode="Password"></asp:TextBox>

        <asp:Button ID="signUpBtn" runat="server" Text="Sign Up" OnClick="SignUpBtn_Click" CssClass="btn" />
        <div class="footer">
          Already have an account? <a href="../logIn.aspx">Sign In</a>
        </div>
    </div>
         <footer>  
            <p>This is where Pets Connect, Explore, and Get what they Need!</p>
         </footer> 
</form>

</body>
</html>
