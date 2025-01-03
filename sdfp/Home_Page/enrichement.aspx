<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="enrichement.aspx.vb" Inherits="sdfp.enrichement" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <link rel="preconnect" href="https://fonts.googleapis.com"/>
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin=""/>
    <link href="https://fonts.googleapis.com/css2?family=Playpen+Sans:wght@100..800&display=swap" rel="stylesheet"/>
            <link href="../img/signin_icon.png" rel="icon" />
     <title>Enrichment | Petopia</title>
    <style>
        body{
             margin: 0;
             padding: 0;
             box-sizing: border-box;
             background: linear-gradient(to bottom, #ECB176,rgba(254, 180, 123, 0), rgba(254, 180, 123, 0),rgba(254, 180, 123, 0),#f5e5d0);
             height:100vh;
             overflow:hidden;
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

        .grid{
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            padding-top:8rem;
            grid-gap:30px;
            padding-left:2rem;
            padding-right:2rem;
        }
        .grid-title{
           grid-column:2/4;  
           padding-left:5rem;
           padding-top:1rem;
           padding-bottom:2rem;
           margin-left:13rem;
           background-color:#ECB176;
           border-radius:5px;
           width:50%;
           font-weight:900;
           font-size:30px;
           font-family: "Playpen Sans", serif;
        }


        .grid-container {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            grid-gap:30px;
            padding-left:3rem;
            padding-top:3rem;
            padding-right:3rem;
        }

        .pet-grid {
            background-color: #ffdfb6;
            border: none;
            border-radius: 15px;
            padding: 20px;
            text-align: center;
            cursor: pointer;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            transition: transform 0.3s ease, box-shadow 0.3s ease, background-color 0.3s ease;
        }

        .pet-grid p {
            font-weight:600;
            font-style:italic;
            font-size:20px;
            text-align:center;
            font-family: "Playpen Sans", serif;
        }

            .pet-grid:hover {
                box-shadow: 0 8px 12px rgba(0, 0, 0, 0.2);
                background-color: #ffc078; 
            }

                .pet-grid:hover img {
                    transform: rotate(-5deg) scale(1.1); 
                    transition: transform 0.3s ease; 
                }

                .pet-grid:hover span {
                    color: #d9534f; 
                    transition: color 0.3s ease; 
                }

        .flip-container {
            height: 300px;
        }

        .flipper {
            transform-style: preserve-3d;
            transition: transform 0.6s;
        }

            .flipper.show-back {
                transform: rotateY(180deg);
            }

        .front, .back {
            width: 100%;
            height: 100%;
            position: absolute;
            backface-visibility: hidden;
            border-radius: 10px;
        }

        .front {
            z-index: 2;
        }

        .back {
            transform: rotateY(180deg);
            
        }
        
        .font{
             font-weight:300;
             font-size:13px;
             font-family: "Playpen Sans", serif;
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
             function flipImage(event, flipId) {
                 event.preventDefault();
                 const flipper = document.getElementById(flipId);
                 flipper.classList.toggle('show-back');
             }
        </script>
</head>
<body>
    <form id="form1" runat="server">
        
             <div class="header">
                <div class="logo">
                   <asp:ImageButton ImageUrl="../img/signin_icon.png" runat="server" alt="Petopia Logo" class="logo-img" OnClick="Unnamed1_Click"/>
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

        <div class="grid">
            <div class="grid-title">
                <asp:Label runat="server" Text="Make Your Pet Happy"></asp:Label>
                <asp:Image ID="Image2" runat="server" ImageUrl="../img/paw.png" width="40px"/>
            </div>
        </div>

         <div class="grid-container">
           <!-- 1ST -->
          <div class="flip-container">
             <div class="flipper" id="flipper0" oncontextmenu="flipImage(event, 'flipper0')">
                 <!-- Front Image -->
                 <div class="front">
                     <div class="pet-grid" id="dog">
                         <p> Sad or Anxious </p>
                         <asp:Image ID="Dog" runat="server" ImageUrl="../img/28.png" width="350px"/>
                     </div>
                 </div>
                 <!-- Back Image -->
                 <div class="back">
                    <div class="pet-grid">
                        <p> Sad or Anxious </p>
                         <asp:Label ID="lblDog" CssClass="font" runat="server" > Snuffle Mats or Treat Puzzles: Engage their minds and encourage natural sniffing behavior.   <br />  
                                                                     Calming Music or White Noise: Play soft, calming music to soothe anxiety. <br />
                                                                     Cuddling Time: Sit with them, stroke their fur, or wrap them in a warm blanket for comfort.<br />   
                                                                     Scent Games: Hide treats around the house and let them find them using their nose.<br />
                                                                     Chew Toys: Offer toys like Kong or Nylabone stuffed with peanut butter or treats.</asp:Label> <br />    
                     </div>
                 </div>
             </div>
         </div>
                
          <!-- 2ND -->
          <div class="flip-container">
             <div class="flipper" id="flipper1" oncontextmenu="flipImage(event, 'flipper1')">
                 <!-- Front Image -->
                 <div class="front">
                     <div class="pet-grid" id="cat">
                         <p>Dog That Won't Play</p>
                         <asp:Image runat="server" ImageUrl="../img/29.png" width="350px"/>
                     </div>
                 </div>
                 <!-- Back Image -->
                 <div class="back">
                    <div class="pet-grid">
                        <p>Dog That Won't Play</p>
                         <asp:Label ID="lblCat" runat="server"  CssClass="font">Interactive Toys: Toys that move or make noise, like balls that light up or squeaky toys.<br />
                                                                Short Walks in New Areas: A change in scenery can help renew interest in activities.<br />
                                                                Try Gentle Tug-of-War: Some dogs may start engaging when you initiate.<br />
                                                                Bring a Friend: Sometimes meeting another dog or a friendly human can inspire play.<br />
                                                                Low-Pressure Training: Teach new, fun commands like “high five” or “spin.”
</asp:Label>     
                     </div>
                 </div>
             </div>
         </div>

         <!-- 3RD -->
          <div class="flip-container">
             <div class="flipper" id="flipper2" oncontextmenu="flipImage(event, 'flipper2')">
                 <!-- Front Image -->
                 <div class="front">
                     <div class="pet-grid" id="rat">
                         <p>Overactive Dog</p>
                         <asp:Image runat="server" ImageUrl="../img/30.png" width="350px"/>
                     </div>
                 </div>
                 <!-- Back Image -->
                 <div class="back">
                    <div class="pet-grid">
                        <p>Overactive Dog</p>
                         <asp:Label ID="Label2" runat="server"  CssClass="font">Fetch Games: Use a ball launcher to give them more exercise with less effort.<br />
                                                                Agility Courses: Set up a DIY course using household items like chairs, hula hoops, and cones.<br />
                                                                Flirt Pole: long stick with a toy attached that you can move for them to chase.<br />
                                                                Tug-of-War: Great for burning energy while strengthening your bond.<br />
                                                                Swimming: A low-impact exercise that can be great for energetic dogs.</asp:Label>     
                     </div>
                 </div>
             </div>
         </div>

         <!-- 4TH -->
          <div class="flip-container">
             <div class="flipper" id="flipper3" oncontextmenu="flipImage(event, 'flipper3')">
                 <!-- Front Image -->
                 <div class="front">
                     <div class="pet-grid" id="snake">
                         <p>Immobile Dog</p>
                         <asp:Image runat="server" ImageUrl="../img/31.png" width="350px"/>
                     </div>
                 </div>
                 <!-- Back Image -->
                 <div class="back">
                    <div class="pet-grid">
                        <p>Immobile Dog</p>
                         <asp:Label ID="lblSnake" runat="server"  CssClass="font">Lick Mats: Spread soft treats or dog-safe peanut butter for a calming and entertaining activity.<br />   
                                                                Interactive Grooming: Gentle brushing or massage to relax and bond.<br />   
                                                                Stuffed Toys: Plush toys for cuddling or light nibbling.<br />   
                                                                Light Nose Work: Place treats in easy-to-access areas for sniff-and-find games.<br />   
                                                                Audio Stories for Dogs: Play audio stories or videos specifically made for canine listeners.</asp:Label> <br />    
                     </div>
                 </div>
             </div>
         </div>

         <!-- 5TH -->
          <div class="flip-container">
             <div class="flipper" id="flipper4" oncontextmenu="flipImage(event, 'flipper4')">
                 <!-- Front Image -->
                 <div class="front">
                     <div class="pet-grid" id="ferret">
                         <p>Senior Dogs</p>
                         <asp:Image runat="server" ImageUrl="../img/32.png" width="350px"/>
                     </div>
                 </div>
                 <!-- Back Image -->
                 <div class="back">
                    <div class="pet-grid">
                        <p>Senior Dogs</p>
                         <asp:Label ID="lblFerret" runat="server"  CssClass="font">Slow Walks: Short, slow-paced walks in peaceful areas.<br />   
                                                                Soft Chew Toys: Gentle on their teeth and gums.<br />   
                                                                Gentle Brain Games: Easy puzzles or scent-based games.<br />   
                                                                Massage Therapy: Lightly massage to improve circulation and reduce stiffness.<br />   
                                                                Companionship: Spend quiet time sitting together or engaging in light, interactive play.
                                                                </asp:Label> <br />    
                     </div>
                 </div>
             </div>
         </div>

         <!-- 6TH -->
          <div class="flip-container">
             <div class="flipper" id="flipper5" oncontextmenu="flipImage(event, 'flipper5')">
                 <!-- Front Image -->
                 <div class="front">
                     <div class="pet-grid" id="bird">
                         <p>Puppy</p>
                         <asp:Image runat="server" ImageUrl="../img/33.png" width="350px"/>
                     </div>
                 </div>
                 <!-- Back Image -->
                 <div class="back">
                    <div class="pet-grid">
                        <p>Puppy</p>
                         <asp:Label ID="lblBird" runat="server"  CssClass="font">Teething Toys: Soft, chewable toys like teething rings to soothe sore gums.<br />   
                                                                Hide-and-Seek: Let them search for you in the house.<br />   
                                                                Follow the Leader: Encourage them to follow you for treats or praise.<br />   
                                                                Mini Tug Ropes: Safe and durable for puppy teeth.<br />   
                                                                Short, Engaging Play Sessions: Puppies have short attention spans, so keep it brief but fun!</asp:Label> <br />    
                     </div>
                 </div>
             </div>
         </div>

         <!-- 7TH -->
          <div class="flip-container">
             <div class="flipper" id="flipper6" oncontextmenu="flipImage(event, 'flipper6')">
                 <!-- Front Image -->
                 <div class="front">
                     <div class="pet-grid" id="rabbit">
                         <p>Bored Dog Indoor</p>
                         <asp:Image runat="server" ImageUrl="../img/34.png" width="350px"/>
                     </div>
                 </div>
                 <!-- Back Image -->
                 <div class="back">
                    <div class="pet-grid">
                        <p>Bored Dog Indoor</p>
                         <asp:Label ID="lblRabbit" runat="server"  CssClass="font">DIY Tug Toy: Use an old T-shirt or towel to create a simple tug toy.<br />   
                                                                Laser Pointer Play: Let them chase the light across the room.<br />   
                                                                “Which Hand?” Game: Hide a treat in one of your hands and let them guess where it is.<br />   
                                                                Rotating Toy Schedule: Switch out their toys weekly to keep things fresh.<br />   
                                                                Interactive App Games: Some apps are designed for dogs to tap on screens!</asp:Label>  
                     </div>
                 </div>
             </div>
         </div>

         <!-- 8TH -->            
          <div class="flip-container">
             <div class="flipper" id="flipper7" oncontextmenu="flipImage(event, 'flipper7')">
                 <!-- Front Image -->
                 <div class="front">
                     <div class="pet-grid" id="fish">
                         <p>Outdoor Adventures</p>
                         <asp:Image runat="server" ImageUrl="../img/35.png" width="350px"/>
                     </div>
                 </div>
                 <!-- Back Image -->
                 <div class="back">
                    <div class="pet-grid">
                        <p>Outdoor Adventures</p>
                         <asp:Label ID="lblFish" runat="server"  CssClass="font" Text="Frisbee Games: Perfect for dogs that love to run and jump.
                                                                    Hiking: Explore trails and let them experience new sights and smells.
                                                                    Doggy Playdates: Arrange meet-ups with other friendly dogs.
                                                                    Splash Time: Use a kiddie pool for water-loving pups.
                                                                    Hide Treats in the Yard: Let them sniff around for hidden surprises."></asp:Label> <br />    
                     </div>
                 </div>
             </div>
         </div>

    </div>





         <!-- MENU -->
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
                <asp:Button ID="btnEnrichment" runat="server" Text="Enrichment" CssClass="logout-button" />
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
