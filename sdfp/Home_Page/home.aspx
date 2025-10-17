<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="home.aspx.vb" Inherits="sdfp.home" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
         <link rel="preconnect" href="https://fonts.googleapis.com"/>
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin=""/>
        <link href="https://fonts.googleapis.com/css2?family=Inter:ital,opsz,wght@0,14..32,100..900;1,14..32,100..900&display=swap" rel="stylesheet"/>
     <title>Petopia</title>
    <link href="../img/signin_icon.png" rel="icon" />
    <style>
        body{
             margin: 0;
             padding: 0;
             box-sizing: border-box;
             font-family: "Poppins";
             background:#fffaeb;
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
            position: fixed;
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
        #btnAccount{
            border:none;
            cursor:pointer;
            background:#f8f4eb;
            font-weight:1000;
            font-size:18px;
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
             font-family: "Inter", serif;
              font-optical-sizing: auto;
              font-style: normal;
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


         /* Post */
        .chat-box {
            display: flex;
            align-items: center;
            background-color: #ECB176;
            border-radius: 20px;
            padding: 10px;
            width: 550px;
            margin: 20px auto;
        }

        .profile-pic {
            flex-shrink: 0;
            margin-right: 10px;
        }

        .profile-img {
            width: 50px;
            height: 50px;
            border-radius: 50%;
            border: 2px solid #fff;
        }

        .input-area {
            flex-grow: 1;
        }

        .chat-input {
            width: 100%;
            height: 40px;
            border: none;
            border-radius: 10px;
            padding: 10px;
            font-size: 14px;
            background-color: #fff;
            outline: none;
            resize:none;
        }

        .image-upload {
            flex-shrink: 0;
            margin-left: 35px;
            margin-right: 15px;
        }

        .upload-icon {
            width: 30px;
            height: 30px;
            cursor: pointer;
        }

        /* Content */
        .post-card {
            background-color: #ECB176;
            border-radius: 15px;
            padding: 30px;
            width: 500px;
            margin: 20px auto;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }

        .user-info {
            display: flex;
            align-items: center;
            margin-bottom: 15px;
        }

        .user-name {
            font-family: "Inter", serif;
            font-size: 14px;
            font-weight: bold;
            color: #333;
        }

        .image-section {
            text-align: center;
            margin-bottom: 15px;
        }

        .profile-image{
            border-radius:50%;
            margin-right: 10px;
        }

        .post-image {
            width: 100%;
            border-radius: 10px;
        }

        .action-buttons {
            display: flex;
            justify-content: space-around;
            align-items: center;
        }

        .icon-button {
            width: 50px;
            cursor: pointer;
        }

        .newsfeed-container{
            padding-top:6rem;
        }
        .text-post{
            font-family: "Inter", serif;
            font-size: 14px;
        }
        .text-post-container{
            margin-bottom:1rem;
        }



         .comment-container {
             position: fixed;
             top: 20rem;
             right: -550px;
             width: 20%;
             height: 20%;
             background-color: #f8f4eb;
             box-shadow: 2px 0 5px rgba(0, 0, 0, 0.2);
             transition: right 0.3s ease;
             z-index: 1000;
             border-radius:10px;
             transition: background-color 0.5s ease, transform 0.5s ease;
         }

             .comment-container.active {
                 right: 43.7rem;
                 transform: scale(1.2);
             }
        .transparent{
            position: fixed;
            top: 0rem;
            right: -2550px;
            width: 25%;
            height: 45%;
            background-color: rgba(0, 0, 0, 0.5); 
            padding:50rem;
            z-index: 1000;
        }
        .transparent.active {
            right: 4.5rem;
            transform: scale(1.2);
        }


        .close-icon{
            float:right;
            margin:1rem;
        }


         .orange-radio-list input[type="radio"] {
             appearance: none; 
             border: 3px solid #ff7b72;
             border-radius: 50%; 
             outline: none; 
             background-color: transparent; 
             cursor: pointer; 
             width:45px;
             height:45px;
             display: flex;
             justify-content: space-between;
          }
              .orange-radio-list input[type="radio"]:checked {
                 background-color: #ff7b72; 
              }

               /* Hide the actual checkbox */
    #CheckBox1 {
        background-color:#ff7b72;
    }

        .comment-panel{
            background-color: #ffe8d4;
            margin:3rem;
            border-radius:15px;
            height:75%;
            border: 1px solid #e6a678;
            box-shadow: 0px 4px 6px rgba(0, 0, 0, 0.1);
            overflow:scroll;
        }
          .comment-panel::-webkit-scrollbar{
            display:none;
        }
        .comment{
            padding-top:0.5rem;
            padding-left:1rem;
            display:flex;
            
        }
        #comment1, #comment2, #comment3, #comment4, #comment5, #comment6, #comment7, #comment8, #comment9, #comment10, #comment11, #comment12{
           padding:0.3rem;
           font-family: "Inter", serif;
           font-weight:300;
           font-size:10px;
           display:flex;
           flex-direction:row;
            width:auto;
        }
        .profile-comment{
            padding-right:5px;
        }
        #textbox{
            width:99%;
        }
        .comment-bottom{
            display:flex;
        }
        #textbox:focus{
            outline:none;
        }
    </style>
         <script>
             // MENU //
                 function toggleMenu() {
                     const menu = document.getElementById('sideMenu');
                     menu.classList.toggle('active');
                 }
             // Close //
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
             // NOTIFICATION //
             function notification() {
                 const menu = document.getElementById('Label1');
                 menu.classList.toggle('active');
             };
             // COMMENT //
             function toggleMenu2() {
                 const menu = document.getElementById('commentcontainer');
                 const menu2 = document.getElementById('commentcontainer2');
                 menu.classList.toggle('active');
                 menu2.classList.toggle('active');
             }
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
                 <asp:ImageButton ID="btnCloseIcon" runat="server" ImageUrl="../img/close.png" OnClientClick="toggleMenu(); return false;" Width="30px" />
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
        
            <div class="transparent" id="commentcontainer">
                <div class="comment-container" id="commentcontainer2" >
                    <asp:ImageButton ID="ImageButton33" runat="server" ImageUrl="../img/close.png" class="close-icon" OnClientClick="toggleMenu2(); return false;" Width="20px" />
                    <div class="comment-panel">
                        <div class="comment">
                            <asp:Image ID="Image28" CssClass="profile-comment" runat="server" src="../img/pup2.png"  width="25px"/>
                            <asp:TextBox ID="comment1" runat="server" Text="Impressive!" Enabled="false" ></asp:TextBox>
                        </div>
                        <div class="comment">
                            <asp:Image ID="Image29" CssClass="profile-comment" runat="server" src="../img/jumpingcat.png"  width="25px"/>
                            <asp:TextBox ID="comment2" runat="server" Text="Nice pic!" Enabled="false" ></asp:TextBox>
                        </div>
                        <div class="comment">
                            <asp:Image ID="Image30" CssClass="profile-comment" runat="server" src="../img/lizard.png"  width="25px"/>
                            <asp:TextBox ID="comment3" runat="server" Text="I love it" Enabled="false" ></asp:TextBox>
                        </div>
                        <div class="comment">
                            <asp:Image ID="Image31" CssClass="profile-comment" runat="server" src="../img/insect.png"  width="25px"/>
                            <asp:TextBox ID="comment4" runat="server" Text="woahhhhhhhhhhhhhhhhhh" Enabled="false" ></asp:TextBox>
                        </div>
                        <div class="comment">
                            <asp:Image ID="Image32" CssClass="profile-comment" runat="server" src="../img/rat.png"  width="25px"/>
                            <asp:TextBox ID="comment5" runat="server" Text="HAHAHAHAHAHAHHA daym" Enabled="false" ></asp:TextBox>
                        </div>
                        <div class="comment">
                            <asp:Image ID="Image33" CssClass="profile-comment" runat="server" src="../img/pup3.png"  width="25px"/>
                            <asp:TextBox ID="comment6" runat="server" Text="amazing!" Enabled="false" ></asp:TextBox>
                        </div>
                        <div class="comment">
                            <asp:Image ID="Image34" CssClass="profile-comment" runat="server" src="../img/snake.png"  width="25px"/>
                            <asp:TextBox ID="comment7" runat="server" Text="Lezggoooooo" Enabled="false"></asp:TextBox>
                        </div>
                        <div class="comment">
                            <asp:Image ID="Image35" CssClass="profile-comment" runat="server" src="../img/c3.png"  width="25px"/>
                            <asp:TextBox ID="comment8" runat="server" Text="wohoooo nice" Enabled="false" ></asp:TextBox>
                        </div>
                        <div class="comment">
                            <asp:Image ID="Image36" CssClass="profile-comment" runat="server" src="../img/c1.png"  width="25px"/>
                            <asp:TextBox ID="comment9" runat="server" Text="HAHAHAHAHAHAHHA" Enabled="false" ></asp:TextBox>
                        </div>
                        <div class="comment">
                            <asp:Image ID="Image37" CssClass="profile-comment" runat="server" src="../img/c2.png"  width="25px"/>
                            <asp:TextBox ID="comment10" runat="server" Text="shshshshshss" Enabled="false" ></asp:TextBox>
                        </div>
                        <div class="comment">
                            <asp:Image ID="Image38" CssClass="profile-comment" runat="server" src="../img/cpup.png"  width="25px"/>
                            <asp:TextBox ID="comment11" runat="server" Text="Pretty" Enabled="false" ></asp:TextBox>
                        </div>
                        <div class="comment">
                            <asp:Image ID="Image39" CssClass="profile-comment" runat="server" src="../img/jumpingcat.png"  width="25px"/>
                            <asp:TextBox ID="comment12" runat="server" Text="eyyyy" Enabled="false" ></asp:TextBox>
                        </div>
                    </div>
                    <div class="comment-bottom">
                        <asp:TextBox ID="textbox" runat="server" TextMode="MultiLine"></asp:TextBox>
                         <asp:Button ID="Button1" runat="server" Text="➤" />
                    </div>
                </div>
            </div>


        <div class="newsfeed-container">
        <!-- POST -->
         <asp:Panel ID="ChatBoxPanel" runat="server" CssClass="chat-box">
             <div class="profile-pic">
                 <asp:Image ID="ProfileImage" runat="server" ImageUrl="../img/pup2.png" CssClass="profile-img" />
             </div>

             <div class="input-area">
                 <asp:TextBox ID="ChatInput" runat="server" CssClass="chat-input" TextMode="MultiLine"></asp:TextBox>
             </div>

             <div class="image-upload">
                 <asp:ImageButton ID="UploadButton" runat="server" ImageUrl="../img/submitimages.png" CssClass="upload-icon" />
             </div>
         </asp:Panel>

        <!-- CONTENT -->
            <!-- 1 -->
            <asp:Panel ID="Panel11" runat="server" CssClass="post-card">
                 <div class="user-info">
                     <asp:Image ID="Image22" runat="server" ImageUrl="../img/corgi.png" CssClass="profile-image" width="40px"/>
                     <span class="user-name">Noodle Von Woof</span>
                 </div>

  
                 <div class="text-post-container">
                     <asp:Label ID="Label3" runat="server" Text="Sat in the sunbeam for 2 hours today. Productivity at its peak. ☀️🐾 #CatLife #Goals"></asp:Label>
                 </div>

                <div class="action-buttons">
                    <asp:RadioButtonList ID="rblCondition" runat="server" RepeatDirection="Horizontal" AutoPostBack="false" ClientIDMode="Static" CssClass="orange-radio-list">
                        <asp:ListItem class="label" />    
                    </asp:RadioButtonList>
                    <asp:ImageButton ID="ImageButton22" runat="server" ImageUrl="../img/commentbtn.png" CssClass="icon-button" OnClientClick="toggleMenu2(); return false;"/>
                </div>
             </asp:Panel>
        
         <!-- 2 -->
        <asp:Panel ID="PostPanel" runat="server" CssClass="post-card">
            <div class="user-info">
                <asp:Image ID="Image2" runat="server" ImageUrl="../img/c1.png" CssClass="profile-image" width="40px"/>
                <span class="user-name">Kitty Kitty</span> 
            </div>

            <div class="image-section">
                <asp:Image ID="PostImage" runat="server" ImageUrl="../img/catselfie.jpg" CssClass="post-image" />
            </div>

            <div class="action-buttons">
                <asp:RadioButtonList ID="RadioButtonList1" runat="server" RepeatDirection="Horizontal" AutoPostBack="false" ClientIDMode="Static" CssClass="orange-radio-list">
                    <asp:ListItem class="label" />    
                </asp:RadioButtonList>
                <asp:ImageButton ID="CommentButton" runat="server" ImageUrl="../img/commentbtn.png" CssClass="icon-button" OnClientClick="toggleMenu2(); return false;"/>
            </div>
        </asp:Panel>


             <!-- 3 -->
            <asp:Panel ID="Panel1" runat="server" CssClass="post-card">
                <div class="user-info">
                    <asp:Image ID="Image3" runat="server" ImageUrl="../img/pup3.png" CssClass="profile-image" width="40px"/>
                    <span class="user-name">Rastaman</span>
                </div>

                <div class="image-section">
                    <asp:Image ID="Image4" runat="server" ImageUrl="../img/ratselfie.jpg" CssClass="post-image" />
                </div>

                <div class="action-buttons">
                     <asp:RadioButtonList ID="RadioButtonList2" runat="server" RepeatDirection="Horizontal" AutoPostBack="false" ClientIDMode="Static" CssClass="orange-radio-list">
                         <asp:ListItem class="label" />    
                     </asp:RadioButtonList>
                    <asp:ImageButton ID="ImageButton2" runat="server" ImageUrl="../img/commentbtn.png" CssClass="icon-button" OnClientClick="toggleMenu2(); return false;"/>
                </div>
            </asp:Panel>

            <!-- 4 -->
            <asp:Panel ID="Panel12" runat="server" CssClass="post-card">
                 <div class="user-info">
                     <asp:Image ID="Image23" runat="server" ImageUrl="../img/golden.png" CssClass="profile-image" width="40px"/>
                     <span class="user-name">Hunter Kingsley</span>
                 </div>

  
                 <div class="text-post-container">
                     <asp:Label ID="Label4" runat="server" Text="They left the house and said ‘be good.’ Excuse me, I am good—just a little mischievous. 😼 #PetLogic"></asp:Label>
                 </div>

                <div class="action-buttons">
                    <asp:RadioButtonList ID="RadioButtonList3" runat="server" RepeatDirection="Horizontal" AutoPostBack="false" ClientIDMode="Static" CssClass="orange-radio-list">
     <asp:ListItem class="label" />    
 </asp:RadioButtonList>
                    <asp:ImageButton ID="ImageButton24" runat="server" ImageUrl="../img/commentbtn.png" CssClass="icon-button" OnClientClick="toggleMenu2(); return false;"/>
                </div>
             </asp:Panel>

            <!-- 5 -->
            <asp:Panel ID="Panel13" runat="server" CssClass="post-card">
                 <div class="user-info">
                     <asp:Image ID="Image24" runat="server" ImageUrl="../img/cutechow.png" CssClass="profile-image" width="40px"/>
                     <span class="user-name">Ziggy McZoom</span>
                 </div>

  
                 <div class="text-post-container">
                     <asp:Label ID="Label5" runat="server" Text="Ran in a circle for no reason. Humans are so easy to entertain. 🐕😂 #SimpleJoys"></asp:Label>
                 </div>

                <div class="action-buttons">
                     <asp:RadioButtonList ID="RadioButtonList4" runat="server" RepeatDirection="Horizontal" AutoPostBack="false" ClientIDMode="Static" CssClass="orange-radio-list">
     <asp:ListItem class="label" />    
 </asp:RadioButtonList>
                    <asp:ImageButton ID="ImageButton26" runat="server" ImageUrl="../img/commentbtn.png" CssClass="icon-button" OnClientClick="toggleMenu2(); return false;"/>
                </div>
             </asp:Panel>


            <!-- 6 -->
           <asp:Panel ID="Panel2" runat="server" CssClass="post-card">
                <div class="user-info">
                    <asp:Image ID="Image5" runat="server" ImageUrl="../img/c2.png" CssClass="profile-image" width="40px"/>
                    <span class="user-name">Catty Perry</span>
                </div>

                <div class="image-section">
                    <asp:Image ID="Image6" runat="server" ImageUrl="../img/catselfie2.jpg" CssClass="post-image" />
                </div>

                <div class="action-buttons">
                     <asp:RadioButtonList ID="RadioButtonList5" runat="server" RepeatDirection="Horizontal" AutoPostBack="false" ClientIDMode="Static" CssClass="orange-radio-list">
     <asp:ListItem class="label" />    
 </asp:RadioButtonList>
                    <asp:ImageButton ID="ImageButton4" runat="server" ImageUrl="../img/commentbtn.png" CssClass="icon-button" OnClientClick="toggleMenu2(); return false;"/>
                </div>
            </asp:Panel>

            <!-- 7 -->
            <asp:Panel ID="Panel3" runat="server" CssClass="post-card">
                 <div class="user-info">
                     <asp:Image ID="Image7" runat="server" ImageUrl="../img/cpup.png" CssClass="profile-image" width="40px"/>
                     <span class="user-name">Browny James </span>
                 </div>

                 <div class="image-section">
                     <asp:Image ID="Image8" runat="server" ImageUrl="../img/dogselfie2.jpg" CssClass="post-image" />
                 </div>

                 <div class="action-buttons">
                     <asp:RadioButtonList ID="RadioButtonList6" runat="server" RepeatDirection="Horizontal" AutoPostBack="false" ClientIDMode="Static" CssClass="orange-radio-list">
     <asp:ListItem class="label" />    
 </asp:RadioButtonList> 
                     <asp:ImageButton ID="ImageButton6" runat="server" ImageUrl="../img/commentbtn.png" CssClass="icon-button" OnClientClick="toggleMenu2(); return false;"/>
                 </div>
             </asp:Panel>

                <!-- 8 -->
                <asp:Panel ID="Panel4" runat="server" CssClass="post-card">
                     <div class="user-info">
                         <asp:Image ID="Image9" runat="server" ImageUrl="../img/ferret.png" CssClass="profile-image" width="40px"/>
                         <span class="user-name">Ferretos keyo</span>
                     </div>

                     <div class="image-section">
                         <asp:Image ID="Image10" runat="server" ImageUrl="../img/ferretselfie.jpg" CssClass="post-image" />
                     </div>

                     <div class="action-buttons">
                          <asp:RadioButtonList ID="RadioButtonList8" runat="server" RepeatDirection="Horizontal" AutoPostBack="false" ClientIDMode="Static" CssClass="orange-radio-list">
     <asp:ListItem class="label" />    
 </asp:RadioButtonList>
                         <asp:ImageButton ID="ImageButton8" runat="server" ImageUrl="../img/commentbtn.png" CssClass="icon-button" OnClientClick="toggleMenu2(); return false;"/>
                     </div>
                 </asp:Panel>

            <!-- 9 -->
            <asp:Panel ID="Panel14" runat="server" CssClass="post-card">
                 <div class="user-info">
                     <asp:Image ID="Image25" runat="server" ImageUrl="../img/lizard.png" CssClass="profile-image" width="40px"/>
                     <span class="user-name">Thor Ironpaw</span>
                 </div>

  
                 <div class="text-post-container">
                     <asp:Label ID="Label6" runat="server" Text="Ran in a circle for no reason. Humans are so easy to entertain. 🐕😂 #SimpleJoys"></asp:Label>
                 </div>

                <div class="action-buttons">
                    <asp:RadioButtonList ID="RadioButtonList9" runat="server" RepeatDirection="Horizontal" AutoPostBack="false" ClientIDMode="Static" CssClass="orange-radio-list">
     <asp:ListItem class="label" />    
 </asp:RadioButtonList>
                    <asp:ImageButton ID="ImageButton28" runat="server" ImageUrl="../img/commentbtn.png" CssClass="icon-button" OnClientClick="toggleMenu2(); return false;"/>
                </div>
             </asp:Panel>


            <!-- 10 -->
            <asp:Panel ID="Panel5" runat="server" CssClass="post-card">
                 <div class="user-info">
                     <asp:Image ID="Image11" runat="server" ImageUrl="../img/bird.png" CssClass="profile-image" width="40px"/>
                     <span class="user-name">Jun Jun</span>
                 </div>

                 <div class="image-section">
                     <asp:Image ID="Image12" runat="server" ImageUrl="../img/birdselfie.jpg" CssClass="post-image" />
                 </div>

                 <div class="action-buttons">
                      <asp:RadioButtonList ID="RadioButtonList10" runat="server" RepeatDirection="Horizontal" AutoPostBack="false" ClientIDMode="Static" CssClass="orange-radio-list">
     <asp:ListItem class="label" />    
 </asp:RadioButtonList>
                     <asp:ImageButton ID="ImageButton10" runat="server" ImageUrl="../img/commentbtn.png" CssClass="icon-button" OnClientClick="toggleMenu2(); return false;"/>
                 </div>
             </asp:Panel>

            <!-- 11 -->
            <asp:Panel ID="Panel6" runat="server" CssClass="post-card">
                 <div class="user-info">
                     <asp:Image ID="Image13" runat="server" ImageUrl="../img/fish.png" CssClass="profile-image" width="40px"/>
                     <span class="user-name">Sharky Tank</span>
                 </div>

                 <div class="image-section">
                     <asp:Image ID="Image14" runat="server" ImageUrl="../img/fishselfie.jpg" CssClass="post-image" />
                 </div>

                 <div class="action-buttons">
                      <asp:RadioButtonList ID="RadioButtonList16" runat="server" RepeatDirection="Horizontal" AutoPostBack="false" ClientIDMode="Static" CssClass="orange-radio-list">
     <asp:ListItem class="label" />    
 </asp:RadioButtonList>
                     <asp:ImageButton ID="ImageButton12" runat="server" ImageUrl="../img/commentbtn.png" CssClass="icon-button" OnClientClick="toggleMenu2(); return false;"/>
                 </div>
             </asp:Panel>

            <!-- 12 -->
            <asp:Panel ID="Panel15" runat="server" CssClass="post-card">
                 <div class="user-info">
                     <asp:Image ID="Image26" runat="server" ImageUrl="../img/turtle.png" CssClass="profile-image" width="40px"/>
                     <span class="user-name">Charlie Wiggleton</span>
                 </div>

  
                 <div class="text-post-container">
                     <asp:Label ID="Label7" runat="server" Text="Ran in a circle for no reason. Humans are so easy to entertain. 🐕😂 #SimpleJoys"></asp:Label>
                 </div>

                <div class="action-buttons">
                     <asp:RadioButtonList ID="RadioButtonList15" runat="server" RepeatDirection="Horizontal" AutoPostBack="false" ClientIDMode="Static" CssClass="orange-radio-list">
     <asp:ListItem class="label" />    
 </asp:RadioButtonList>
                    <asp:ImageButton ID="ImageButton30" runat="server" ImageUrl="../img/commentbtn.png" CssClass="icon-button" OnClientClick="toggleMenu2(); return false;"/>
                </div>
             </asp:Panel>


            <!-- 13 -->
            <asp:Panel ID="Panel7" runat="server" CssClass="post-card">
                 <div class="user-info">
                     <asp:Image ID="Image15" runat="server" ImageUrl="../img/rabbit.png" CssClass="profile-image" width="40px"/>
                     <span class="user-name">Rugby Bunny</span>
                 </div>

                 <div class="image-section">
                     <asp:Image ID="Image16" runat="server" ImageUrl="../img/rabbitselfie.jpg" CssClass="post-image" />
                 </div>

                 <div class="action-buttons">
                     <asp:RadioButtonList ID="RadioButtonList14" runat="server" RepeatDirection="Horizontal" AutoPostBack="false" ClientIDMode="Static" CssClass="orange-radio-list">
     <asp:ListItem class="label" />    
 </asp:RadioButtonList>
                     <asp:ImageButton ID="ImageButton14" runat="server" ImageUrl="../img/commentbtn.png" CssClass="icon-button" OnClientClick="toggleMenu2(); return false;"/>
                 </div>
             </asp:Panel>

            <!-- 14 -->
            <asp:Panel ID="Panel8" runat="server" CssClass="post-card">
                 <div class="user-info">
                     <asp:Image ID="Image17" runat="server" ImageUrl="../img/snake.png" CssClass="profile-image" width="40px"/>
                     <span class="user-name">Snakey Mayn</span>
                 </div>

                 <div class="image-section">
                     <asp:Image ID="Image18" runat="server" ImageUrl="../img/snakeselfie.jpg" CssClass="post-image" />
                 </div>

                 <div class="action-buttons">
                      <asp:RadioButtonList ID="RadioButtonList13" runat="server" RepeatDirection="Horizontal" AutoPostBack="false" ClientIDMode="Static" CssClass="orange-radio-list">
     <asp:ListItem class="label" />    
 </asp:RadioButtonList>
                     <asp:ImageButton ID="ImageButton16" runat="server" ImageUrl="../img/commentbtn.png" CssClass="icon-button" OnClientClick="toggleMenu2(); return false;"/>
                 </div>
             </asp:Panel>

            <!-- 15 -->
            <asp:Panel ID="Panel16" runat="server" CssClass="post-card">
                 <div class="user-info">
                     <asp:Image ID="Image27" runat="server" ImageUrl="../img/dog.png" CssClass="profile-image" width="40px"/>
                     <span class="user-name">Dogodog</span>
                 </div>

  
                 <div class="text-post-container">
                     <asp:Label ID="Label8" runat="server" Text="Just barked at the mailman like it’s my full-time job. 🐾 No days off. #DogLife #HardworkingPup" CssClass="text-post"></asp:Label>
                 </div>

                <div class="action-buttons">
                     <asp:RadioButtonList ID="RadioButtonList12" runat="server" RepeatDirection="Horizontal" AutoPostBack="false" ClientIDMode="Static" CssClass="orange-radio-list">
     <asp:ListItem class="label" />    
 </asp:RadioButtonList>
                    <asp:ImageButton ID="ImageButton32" runat="server" ImageUrl="../img/commentbtn.png" CssClass="icon-button" OnClientClick="toggleMenu2(); return false;"/>
                </div>
             </asp:Panel>


            <!-- 16 -->
            <asp:Panel ID="Panel9" runat="server" CssClass="post-card">
                 <div class="user-info">
                     <asp:Image ID="Image19" runat="server" ImageUrl="../img/corgi.png" CssClass="profile-image" width="40px"/>
                     <span class="user-name">Daisy Pawsworth</span>
                 </div>

                 <div class="image-section">
                     <asp:Image ID="Image20" runat="server" ImageUrl="../img/dogselfie.jpg" CssClass="post-image" />
                 </div>

                 <div class="action-buttons">
                      <asp:RadioButtonList ID="RadioButtonList11" runat="server" RepeatDirection="Horizontal" AutoPostBack="false" ClientIDMode="Static" CssClass="orange-radio-list">
     <asp:ListItem class="label" />    
 </asp:RadioButtonList>
                     <asp:ImageButton ID="ImageButton18" runat="server" ImageUrl="../img/commentbtn.png" CssClass="icon-button" OnClientClick="toggleMenu2(); return false;"/>
                 </div>
             </asp:Panel>

            <!-- 17 -->
            <asp:Panel ID="Panel10" runat="server" CssClass="post-card">
                 <div class="user-info">
                     <asp:Image ID="Image21" runat="server" ImageUrl="../img/corgi.png" CssClass="profile-image" width="40px"/>
                     <span class="user-name">Max Barkington</span>
                 </div>

  
                 <div class="text-post-container">
                     <asp:Label ID="Label2" runat="server" Text="Just barked at the mailman like it’s my full-time job. 🐾 No days off. #DogLife #HardworkingPup" CssClass="text-post"></asp:Label>
                 </div>

                <div class="action-buttons">
                    <asp:RadioButtonList ID="RadioButtonList7" runat="server" RepeatDirection="Horizontal" AutoPostBack="false" ClientIDMode="Static" CssClass="orange-radio-list">
     <asp:ListItem class="label" />    
 </asp:RadioButtonList>
                    <asp:ImageButton ID="ImageButton20" runat="server" ImageUrl="../img/commentbtn.png" CssClass="icon-button" OnClientClick="toggleMenu2(); return false;"/>
                </div>
             </asp:Panel>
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

    </form>
</body>
</html>
