<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="vaccination.aspx.vb" Inherits="sdfp.vaccination" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <link rel="preconnect" href="https://fonts.googleapis.com"/>
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin=""/>
    <link href="https://fonts.googleapis.com/css2?family=Prompt:ital,wght@0,100;0,200;0,300;0,400;0,500;0,600;0,700;0,800;0,900;1,100;1,200;1,300;1,400;1,500;1,600;1,700;1,800;1,900&display=swap" rel="stylesheet"/>
    <title>Vaccine Registration | Petopia</title>
    <link href="../img/signin_icon.png" rel="icon" />
    <style>
        body{
             margin: 0;
             padding: 0;
             box-sizing: border-box;
             font-family: "Poppins";
             background: radial-gradient(circle, white,#fed59a);
             height:100vh;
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
        .header {
            height: auto;
            position: fixed;
            width: 100%;
            display: flex;
            align-items: center;
            justify-content: space-between;
            background-color: #ECB176;
            z-index: 1;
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

         /* VACCINATION */
            .checkbox-list {
                background-color: #ecb176; 
                padding-top:3rem;
                padding-bottom:2rem;
                width: 900px;
                height:350px;
                border-radius: 8px;
                font-family: Arial, sans-serif;
                grid-column:1/5;
                margin:0 auto;
            }

            .checkbox-item {
                margin-left:15rem;
                margin-top:1rem;
                font-size: 30px;
            }

            .checkbox-item input[type="checkbox"] {
                margin-right: 10px;
            }

            .checkbox-item label {
                color: #000; 
                font-family: "Prompt", serif;
                font-weight: 300;
            }
            .rounded-label {
                background-color: #cc6a44;
                color: white; 
                display: inline-block;
                padding: 20px 200px;
                font-size: 40px;
                border-radius: 25px;
                margin-bottom:1rem;
                margin-top:3rem;
                cursor: default; 
                font-family: "Prompt", serif;
                 font-weight: 500;

            }
            .content-container{
                display: grid;
                grid-template-columns: repeat(4, 1fr);
                padding-top:8rem;
            }
            .griditem1{
                grid-column:1/5;
                margin:0 auto;
            }
        /* VACCINATION */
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
        
        <div class="menu-container" id="sideMenu">
             <div class="menu-header">
                 <asp:ImageButton ID="btnCloseIcon" runat="server" ImageUrl="../img/close.png" class="close-icon" OnClientClick="toggleMenu(); return false;" Width="30px" />
                 <asp:Image ID="Image1" runat="server" src="../img/pup2.png"/>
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
        
         <!-- VACCINATION CONTENT -->
        <div class="content-container">
             <div  class="griditem1">
                <asp:Label ID="lblVaccinated" runat="server" Text="IS YOUR PET VACCINATED?" CssClass="rounded-label"></asp:Label>
            </div>

             <div class="checkbox-list">
                 <div class="checkbox-item">
                     <asp:CheckBox ID="chkRabies" runat="server" Text="Rabies" Enabled="False"  />
                 </div>
                 <div class="checkbox-item">
                     <asp:CheckBox ID="chkDA2PP" runat="server" Text="DA2PP" Enabled="False" />
                 </div>
                 <div class="checkbox-item">
                     <asp:CheckBox ID="chkBordetella" runat="server" Text="Bordetella bronchiseptica" Enabled="False" />
                 </div>
                 <div class="checkbox-item">
                     <asp:CheckBox ID="chkLeptospirosis" runat="server" Text="Leptospirosis" Enabled="False"  />
                 </div>
                 <div class="checkbox-item">
                     <asp:CheckBox ID="chkLymeDisease" runat="server" Text="Lyme Disease" Enabled="False" />
                 </div>
             </div>
        </div>
        <!-- VACCINATION CONTENT -->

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
        </div>
        
        <!-- LOGOUT -->
        <div id="logoutConfirmation" class="confirmation-dialog">
            <div class="dialog-content">
                <p>Are you sure you want to log out?</p>
                <hr class="custom-line" />
                <button type="button" class="cancel-button" onclick="hideLogoutConfirmation()">Cancel</button>
                <asp:Button ID="btnConfirmLogout" runat="server" Text="Yes" CssClass="confirm-button" OnClick="btnLogout_Click" />
            </div>
            
        </div>

    </form>
</body>
</html>
