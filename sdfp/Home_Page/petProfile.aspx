<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="petProfile.aspx.vb" Inherits="sdfp.petProfile" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <link rel="preconnect" href="https://fonts.googleapis.com"/>
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin=""/>
    <link href="https://fonts.googleapis.com/css2?family=Open+Sans:ital,wght@0,300..800;1,300..800&display=swap" rel="stylesheet"/>
    <title>Pet Profile | Petopia</title>
    <link href="../img/signin_icon.png" rel="icon" />
    <style>
        body{
             margin: 0;
             padding: 0;
             box-sizing: border-box;
             background:#fffaeb;
             overflow:hidden;
        }

        .header {
            height: auto;
            position: fixed;
            width: 100%;
            display: flex;
            align-items: center;
            justify-content: space-between;
            background-color: #ECB176;
            z-index: 1;
            border-bottom: 0.5px solid #F3F4F6;
        }
        
        .logo{
            margin:1rem;
            display: flex;
            align-items: center;
            justify-content: flex-start;
        }
            .logo-img{
                width:20%;
            }
        .icons{
            padding-right:5rem;
        }
        #btnSearch{
            Width:30px;
        }
            #btnSearch:hover{
                opacity:50%;  
            }
        #btnHeart{
            Width:45px;
            margin-right:2rem;
            transition: transform 0.3s ease, box-shadow 0.3s ease, background-color 0.3s ease;
        }
            #btnHeart:hover{
                 filter: brightness(190%) contrast(110%) saturate(50%);
                transform: translateY(-10px) scale(1.05); 
            }
        #btnNotif{
            Width:40px;
            margin-right:2rem;
            transition: transform 0.3s ease, box-shadow 0.3s ease, background-color 0.3s ease;
        }
            #btnNotif:hover{
                 filter: brightness(950%) contrast(110%) saturate(50%); 
                transform: translateY(-10px) scale(1.05); 
            }
        #btnMap{
            Width:37px;
            margin-right:2rem;
            transition: transform 0.3s ease, box-shadow 0.3s ease, background-color 0.3s ease;
        }
            #btnMap:hover{
                 filter: brightness(950%) contrast(110%) saturate(50%);
                transform: translateY(-10px) scale(1.05); 
            }

        #btnMenuIcon:hover{
             opacity:50%;
        }

         .menu-container {
             position: fixed;
             top: 0;
             right: -250px;
             width: 250px;
             height: 30%;
             background-color: #f8f4eb;
             box-shadow: 2px 0 5px rgba(0, 0, 0, 0.2);
             transition: right 0.3s ease;
             z-index: 1000;
             border-radius:10px;
         }
         #profilePicture {
            height: 17%;
            width: 17%;
            border-radius: 50%;
            border: 3px solid #fff;
        }
         #btnAccount{
            border:none;
            cursor:pointer;
            background:#f8f4eb;
            font-weight:1000;
            font-size:18px;
            color:#ECB176;
        }
             .menu-container.active {
                 right: 0;
             }

         .menu-header {
             padding: 20px;
             font-size: 20px;
             font-weight: bold;
             display: flex;
             align-items: center;
         }

         .menu-header img {
             width: 30px;
             height: 30px;
             margin-right: 5px;
         }

         .menu-item {
             padding: 15px 20px;
             font-size: 16px;
             border-bottom: 1px solid #e0e0e0;
             display:flex;
             align-items:center;
         }
         #btnCloseIcon{
             position:relative;
             left:-10px;
             cursor: pointer;
             border: none;
             background: none;
             outline: none;
         }
             #btnCloseIcon:hover {
                opacity:60%;
            }
        .map-panel {
            position: absolute;
            top:0;
            padding-left: 259px;
            padding-right: 261px;
            padding-top: 120px;
            padding-bottom: 121px;
            background-color: rgba(0, 0, 0, 0.5); 
            width: fit-content;
            display: inline-block;
            z-index:1;
           
        }
         .close-button {
            position: absolute;
            top: 135px;
            right: 285px;
            background: red;
            color: white;
            border: none;
            border-radius: 50%;
            width: 25px;
            height: 25px;
            font-size: 16px;
            text-align: center;
            cursor: pointer;
            line-height: 25px;
            z-index:2;
        }

        .close-button:hover {
            background: darkred;
        }
        #btnLogout, #btnEnrichment, #btnVR{
            border:none;
            cursor:pointer;
            background:#f8f4eb;
            padding-right:10rem;
            padding-left:1rem;
        }

            #btnLogout:hover, #btnEnrichment:hover, #btnVR:hover{
                color:#ECB176;
            }
        .logout-img, .vaccine-img, .enrichement-img {
            width:7%;   
        }

       .confirmation-dialog {
            display: none; 
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background-color: rgba(255, 255, 255, 0.5);
            z-index: 9999;
            justify-content: center;
            align-items: center;
        }

        /* Dialog content styles */
        .dialog-content {
            background-color: #f8f4eb;
            padding: 20px;
            border-radius: 10px;
            text-align: center;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
        }

        .confirm-button {
            background-color: #faa04b; 
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 5px;
            cursor: pointer;
            margin-right: 10px;
            font-size: 16px;
        }

            .confirm-button:hover {
                background-color: #fcbc73;
            }

        .cancel-button {
            color: black;
            border: none;
            background: #f8f4eb;
            padding: 10px 20px;
            border-radius: 5px;
            cursor: pointer;
            font-size: 16px;
        }

            .cancel-button:hover {
                background-color: rgba(174, 174, 174, 0.54);
            }
       .custom-line {
            border: none;
            border-top: 1px solid #9CA3AF;
            width: 100%;
            margin-top:1rem;
        }
        /* SEARCH */
        .search-container {
            display: flex;
            align-items: center;
            background-color: #fff9ec;
            border-radius: 20px;
            padding: 5px 15px;
            max-width: 400px;
            margin-left: 2rem;
        }

        /* Search icon */
        .search-icon {
            color: #bbb;
            font-size: 16px;
            opacity:40%;
        }

        /* Search input */
        .search-input {
            flex: 1;
            background-color: transparent;
            border: none;
            outline: none;
            color: #6B7280;
            font-size: 14px;
            padding-left:0.5rem;
        }

        /* Placeholder styling */
        .search-input::placeholder {
            color: #9CA3AF;
        }

        .container{
            display: grid;
            grid-template-columns: repeat(4, 1fr);  
        }

        .sidebar {
            background-color: #ecb176;
            width: 19vw;
            height:100vh;
            display:flex;
            flex-direction:column;
            
        }

        .sidebar a {
            text-decoration: none;
            color: black;
            font-size: 20px;
            font-weight: bold;
            padding: 10px 20px;
            display: flex;
            align-items: center;
            margin: 10px 0;
        }
        #pinformation{
            margin-top:8rem;
        }

        .sidebar a img {
            height:50px;
            margin-right: 15px;
        }

        .sidebar a:hover {
            background-color: #e76f51;
            color: white;
            border-radius: 5px;
        }

        #petProfile{
            background-color:#e76f51;
            color: white;
             border-radius: 5px;
        }
        #profilePicture {
            height: 17%;
            width: 17%;
            border-radius: 50%;
            border: 3px solid #fff;
        }


         .info-container {
             background-color: #ecb176;
             padding: 30px;
             border-radius: 10px;
             display: flex;
             height:50vh;
             width:60vw;
             position:absolute;
             top:15rem;
             left:30rem;
         }

         .info-container img {
             height: 100px;
             width: 100px;
             border-radius: 50%;
             border: 3px solid #fff;margin-left:2rem;
         }

         .edit-button {
            position:absolute;
             background-color: #e76f51;
             color: white;
             padding: 10px 20px;
             border: none;
             border-radius: 5px;
             font-size: 16px;
             cursor: pointer;
             top:50rem;
             left:90rem;
         }

         .edit-button:hover {
             background-color: #d45d41;
         }
         .info-text{
             background-color:white;
             border-radius:10px;
             margin-bottom:1rem;
             padding:1rem;
             margin-right:6rem;
             width:40vw;
             padding-left:2rem;
               font-family: "Open Sans", serif;

         }
         .bold{
            font-size: 18px;
            font-weight:700;
          
        }

         /* NOTIFICATION */
            .notif-container {
                position: fixed;
                top: 7rem;
                right: -350px;    
                height: 30%;
                width: 300px;
                background-color: #ffe8d4;
                border: 1px solid #e6a678;
                border-radius: 10px;
                padding: 10px;
                box-shadow: 0px 4px 6px rgba(0, 0, 0, 0.1);
                transition: right 0.3s ease;
                transition: background-color 0.5s ease, transform 0.5s ease;
                overflow:scroll;
                scroll-behavior:smooth;
            }

                .notif-container.active {
                    right: 5rem;
     
                }

             .notif-container::-webkit-scrollbar{
                display:none;
            }
             .notification-header {
                 font-size: 18px;
                 font-weight: bold;
                 margin-bottom: 10px;
             }
             .notification {
                 display: flex;
                 justify-content: space-between;
                 align-items: center;
                 background-color: #fff7f0;
                 border: 1px solid #e6a678;
                 border-radius: 5px;
                 padding: 8px;
                 margin-bottom: 10px;
                 cursor: pointer;
             }
             .notification:hover {
                 background-color: #ffe3c6;
             }
             .notification-time {
                 font-size: 12px;
                 color: #b57c4d;
             }
             .sidebar-link p {
                 font-family: "Open Sans", serif;
                 font-weight:700;
            }
    </style>
         <script>
             // NOTIFICATION //
             function notification() {
                 const menu = document.getElementById('Label1');
                 menu.classList.toggle('active');
             };
             // MENU //
                 function toggleMenu() {
                     const menu = document.getElementById('sideMenu');
                     menu.classList.toggle('active');
                 }
             // COMMENT //
                 function closeMapPanel() {
                     var mapContainer = document.getElementById('<%= mapContainer.ClientID %>');
                     mapContainer.style.display = 'none';
                 }
             // LOGOUT 
                 // Function to show the confirmation dialog
             function showLogoutConfirmation() {
                 document.getElementById("logoutConfirmation").style.display = "flex";
             }

                 // Function to hide the confirmation dialog
                 function hideLogoutConfirmation() {
                     document.getElementById("logoutConfirmation").style.display = "none";
                 }
             // SEARCH
             document.addEventListener('DOMContentLoaded', function () {
                const searchInput = document.getElementById('<%= txtSearch.ClientID %>');
                searchInput.addEventListener('keydown', function (event) {
                    if (event.key === 'Enter') {
                        event.preventDefault(); // Prevent form submission
                        document.forms[0].submit(); // Submit the form
                    }
                });
            });
        </script>
</head>
<body>
    <form id="form1" runat="server">       
             <div class="header">
                <div class="logo">
                    <asp:ImageButton ImageUrl="../img/signin_icon.png" runat="server" alt="Petopia Logo" class="logo-img" OnClick="btnHome_Click" />
                    <div class="search-container">
                        <!-- Search Icon -->
                        <img src="../img/search.png" alt="Petopia Logo" id="btnSearch" class="search-icon"/>

                        <!-- Search Input -->
                        <asp:TextBox ID="txtSearch" runat="server" CssClass="search-input" Placeholder="Search"></asp:TextBox>
                    </div>
                </div>
                <div class="icons">
                    <asp:ImageButton ID="btnHeart" runat="server" ImageUrl="../img/heart.png" />
                   <asp:ImageButton ID="btnNotif" runat="server" ImageUrl="../img/notif.png" OnClientClick="notification(); return false;"/>          
                    <asp:ImageButton ID="btnMap" runat="server" ImageUrl="../img/map.png" OnClick="btnShowMap_Click" />
                    <asp:ImageButton ID="btnMenuIcon" runat="server" ImageUrl="../img/menu.png" OnClientClick="toggleMenu(); return false;" Width="50px"/>
           
                </div>
            </div>
        
       
            <!-- Sidebar -->
            <div class="sidebar">
                <asp:HyperLink NavigateUrl="account.aspx" runat="server" CssClass="sidebar-link" id="pinformation">
                     <img src="../img/personalinformation.png" alt="Personal Information" />
                     <p>Personal Information</p>
                 </asp:HyperLink>
                 <asp:HyperLink NavigateUrl="petProfile.aspx" runat="server" CssClass="sidebar-link">
                     <img src="../img/petprofile.png" alt="Pet Profile" />
                     <p>Pet Profile</p>
                 </asp:HyperLink>
                 <asp:HyperLink NavigateUrl="accountSecurity.aspx" runat="server" CssClass="sidebar-link">
                     <img src="../img/accountsecurity.png" alt="Account Security" />
                     <p>Account Security</p>
                 </asp:HyperLink>
            </div>

             <!-- Main Content -->
            <div class="main-content">
                <div class="info-container">
                    <div>
                        <div class="info-text" id="lblName">
                            <asp:Label class="bold" runat="server" Text="Name:" /> <asp:Label ID="lblInformation" CssClass="value" runat="server" Text="Kitty Perry"></asp:Label><asp:TextBox ID="txtInformation" CssClass="value" runat="server" Visible="False"></asp:TextBox> <br />
                        </div>
                        <div class="info-text">
                            <asp:Label class="bold" runat="server" Text="Species: "/> <asp:Label ID="lblInformation2" CssClass="value" runat="server" Text="Cat"></asp:Label><asp:TextBox ID="txtInformation2" CssClass="value" runat="server" Visible="False"></asp:TextBox> <br />
                        </div>
                         <div class="info-text">
                            <asp:Label class="bold" runat="server" Text="Breed: " /> <asp:Label ID="lblInformation3" CssClass="value" runat="server" Text="Persian Cat"></asp:Label><asp:TextBox ID="txtInformation3" CssClass="value" runat="server" Visible="False"></asp:TextBox> <br />
                        </div>
                         <div class="info-text">
                            <asp:Label class="bold" runat="server" Text="Age: " /> <asp:Label ID="lblInformation4" CssClass="value" runat="server" Text="5"></asp:Label><asp:TextBox ID="txtInformation4" CssClass="value" runat="server" Visible="False"></asp:TextBox> <br />
                        </div>
                         <div class="info-text">
                            <asp:Label class="bold" runat="server" Text="Gender: " /> <asp:Label ID="lblInformation5" CssClass="value" runat="server" Text="Male"></asp:Label><asp:TextBox ID="txtInformation5" CssClass="value" runat="server" Visible="False"></asp:TextBox> <br />
                        </div>
                         <div class="info-text">
                            <asp:Label class="bold" runat="server" Text="Distinct Feature: " /> <asp:Label ID="lblInformation6" CssClass="value" runat="server" Text="Retractable claws"></asp:Label><asp:TextBox ID="txtInformation6" CssClass="value" runat="server" Visible="False"></asp:TextBox><br />
                        </div>
                         <div class="info-text">
                            <asp:Label class="bold" runat="server" Text="Weight: " /> <asp:Label ID="lblInformation7" CssClass="value" runat="server" Text="50Kg"></asp:Label><asp:TextBox ID="txtInformation7" CssClass="value" runat="server" Visible="False"></asp:TextBox><br />
                        </div>
                    </div>
                    <div class="imgProfile">
                        <asp:Image ID="ImageControl" runat="server" ImageUrl="../img/pup2.png"/>
                    </div>
                </div>
                <asp:Button ID="btnEditInformation" runat="server" Text="Edit Information" CssClass="edit-button" OnClick="btnEditInformation_Click" />
            </div>
                
       

        <!-- SIDE MENU -->
        <div class="menu-container" id="sideMenu">
             <div class="menu-header">
                 <asp:ImageButton ID="btnCloseIcon" runat="server" ImageUrl="../img/close.png" class="close-icon" OnClientClick="toggleMenu(); return false;" Width="30px" />
                 <asp:Image ID="profilePicture" runat="server" src="../img/pup2.png"/>
                 <asp:Button ID="btnAccount" runat="server" Text="Account" />
             </div>
             <div class="menu-item">
                 <img src="../img/vaccine.png" alt="Petopia Logo" class="vaccine-img"/>
                  <asp:Button ID="btnVR" runat="server" Text="Vaccine Registration" CssClass="logout-button" />
             </div>
             <div class="menu-item">
                 <img src="../img/enrichment.png" alt="Petopia Logo" class="enrichement-img"/>
                <asp:Button ID="btnEnrichment" runat="server" Text="Enrichment" CssClass="logout-button"/>
             </div>
             <div class="menu-item">
                 <img src="../img/logout.png" alt="Petopia Logo" class="logout-img"/>
                 <asp:Button ID="btnLogout" runat="server" Text="Log Out" CssClass="logout-button" OnClientClick="showLogoutConfirmation(); return false;" />
             </div>
         </div>
        
         <!-- NOTIFICATION -->
          <div class="notif-container" id="Label1">
              <div class="notification-header">Notifications</div>
              <asp:Repeater ID="rptNotifications" runat="server">
                  <ItemTemplate>
                      <div class="notification">
                          <span><%# Eval("Message") %></span>
                          <span class="notification-time"><%# Eval("Time") %></span>
                      </div>
                  </ItemTemplate>
              </asp:Repeater>
          </div>

         <!-- MAP -->
        <div>
            <asp:Panel 
                ID="mapContainer" 
                runat="server" 
                CssClass="map-panel" 
                Visible="False"> 
            </asp:Panel>
            <br />
        </div>

    </form>
</body>
</html>
