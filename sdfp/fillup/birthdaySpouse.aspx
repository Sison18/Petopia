<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="birthdaySpouse.aspx.vb" Inherits="sdfp.birthdaySpouse" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
        <link rel="preconnect" href="https://fonts.googleapis.com"/>
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin=""/>
<link href="https://fonts.googleapis.com/css2?family=Coiny&display=swap" rel="stylesheet"/>
            <link href="../img/signin_icon.png" rel="icon" />
        <title>Fill up - birthday & spouse</title>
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
        .custom-checkbox {
            display: inline-block;
            position: relative;
            margin: 10px;
            cursor: pointer;
        }

        .container{
            width: 35vw;
            margin-top: 3rem;
            border: 1px, solid, #fff7f0;
            padding-bottom:4rem;
            background: #ffdfb6;
            margin:0 auto;
            display:flex;
            align-items:center;
            justify-content:center;
            flex-direction:column;      
        }    



         .birthday {
            font-family: "Coiny", serif;
            font-weight: 400;
             font-size: 60px;
             color: #f8ba75; 
             text-shadow: 
                 -2px -2px 0 #73372d, 
                 2px -2px 0 #73372d,
                 -2px 2px 0 #73372d,
                 2px 2px 0 #73372d;
         }

        .date {
            display:flex;
            
            gap: 10px;
            
            
        }

        .custom-dropdown {
            width: 120px;
            height: 40px;
            padding: 5px 10px;
            font-size: 16px;
            font-family: 'Arial', sans-serif;
            background-color: #fff9ec;
            border: 2px solid #ffdfb6; 
            border-radius: 8px;
            box-shadow: 0px 4px 6px rgba(0, 0, 0, 0.1);
            cursor: pointer;
            position: relative;
            text-align: center;
        }

        .custom-dropdown:hover {
            background-color: #ffa657; 
            border-color: #f47c2b; 
        }

        .custom-dropdown:focus {
            outline: none;
            box-shadow: 0px 0px 5px 2px rgba(244, 124, 43, 0.5);
        }

        .custom-dropdown::after {
            content: '\25BC'; 
            font-size: 12px;
            color: #f47c2b;
            position: absolute;
            right: 10px;
            top: 50%;
            transform: translateY(-50%);
            pointer-events: none;
        }

        .custom-dropdown option {
            background: #fff7f0;
            color: #333;
            padding: 5px;
            font-size: 16px;
        }

        .ifYes{
            font-family:Arial;
            font-weight:500;
            font-size:25px;
        }
            
         #btnNext {  
           width:8%;
           position:absolute;
           right:8rem;
           bottom:4rem; 
         }
            #btnNext:hover{
                opacity:60%;
            }
         .custom-line {
            border: none;
            border-top: 1px solid white;          
            width: 100%; 
            margin-top:5rem;
         }

        #rblCondition input[type="radio"] {
            appearance: none; 
            border: 5px solid orange;
            border-radius: 50%; 
            width: 50px; 
            height: 50px; 
            outline: none; 
            background-color: transparent; 
            cursor: pointer; 
         }
             #rblCondition input[type="radio"]:checked {
                background-color: orange; 
             }
        #imgPage{
           margin-top:2rem;
           margin-left:50rem;
           width:20vw;
           padding-bottom:100px;
        }
         .custom-dropdown::-webkit-scrollbar,  #shihtzu2::-webkit-scrollbar,  #shihtzu3::-webkit-scrollbar{
             display:none;
         }
    </style>
    <script type="text/javascript">
        function toggleSpecifiedTextbox() {
            var yesOption = document.getElementById('<%= rblCondition.ClientID %>_0');
            var specifiedTextbox = document.getElementById('<%= DropDownList1.ClientID %>');
            var specifiedTextbox2 = document.getElementById('<%= DropDownList2.ClientID %>');
            var specifiedTextbox3 = document.getElementById('<%= DropDownList3.ClientID %>');


            if (yesOption.checked) {

                specifiedTextbox.style.display = "block";
                specifiedTextbox2.style.display = "block";
                specifiedTextbox3.style.display = "block";

                

            } else {
                specifiedTextbox.style.display = "none";
                specifiedTextbox2.style.display = "none";
                specifiedTextbox3.style.display = "none";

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
            <p class="birthday">Birthday</p>
            <div class="date2">
                <asp:DropDownList ID="month" runat="server" CssClass="custom-dropdown">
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
                <asp:DropDownList ID="day" runat="server" CssClass="custom-dropdown">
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
                <asp:DropDownList ID="year" runat="server" CssClass="custom-dropdown">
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

            <hr style="border: 1px solid white;margin-top:4rem; width:100%;" />

            <p class="birthday">Spayed/Neutered</p>
     
            <asp:RadioButtonList ID="rblCondition" runat="server" RepeatDirection="Horizontal" AutoPostBack="false" ClientIDMode="Static" onchange="toggleSpecifiedTextbox()" CssClass="orange-radio-list">
                <asp:ListItem CssClass="custom-checkbox" id="Yes" Text="Yes" Value="Yes" />
                <asp:ListItem CssClass="custom-checkbox" ID="No" Text="No" Value="No" />
            </asp:RadioButtonList>
            <p class="ifYes">If yes, Spayed/Neutered</p>
            <div class="date">
                 <asp:DropDownList  runat="server" CssClass="custom-dropdown" id="DropDownList1">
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
                 <asp:DropDownList ID="DropDownList2" runat="server" CssClass="custom-dropdown">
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
                 <asp:DropDownList ID="DropDownList3" runat="server" CssClass="custom-dropdown">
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
        </div>
        <asp:Image ID="imgPage" runat="server" ImageUrl="../img/page6.png"/>       
         <asp:ImageButton ID="btnNext" runat="server" ImageUrl="../img/nextbutton.png"/>

    </form>
</body>
</html>
