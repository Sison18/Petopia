<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="health.aspx.vb" Inherits="sdfp.WebForm1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <link rel="preconnect" href="https://fonts.googleapis.com"/>
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin=""/>
<link href="https://fonts.googleapis.com/css2?family=Montserrat:ital,wght@0,100..900;1,100..900&display=swap" rel="stylesheet"/>
             <link href="../img/signin_icon.png" rel="icon" />
     <title>Shihtzu | Petopia</title>
    <style>
        body{
             margin: 0;
             padding: 0;
             box-sizing: border-box;
             font-family: "Poppins";     
             background: linear-gradient(90deg, #FFFBEB, #ffe9c3, #FFFBEB, #ffe9c3);
             background-size: 300% 300%;
             animation: waveGradient 5s ease infinite;
             overflow:hidden;   
             height:100vh;
        }
            @keyframes waveGradient {
                0% { background-position: 0% 50%; }
                50% { background-position: 100% 50%; }
                100% { background-position: 0% 50%; }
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
            Width:60px;
            margin-right:2rem;
            filter: saturate(120%);
            cursor:default;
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
            position: relative;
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


        /*  CONTENT  */
           .container {
               position:absolute;
               top:20rem;
               left:10rem; 
            }

            .title {
                background-color: #fcbc73;
                color: #000;
                padding: 20px;
                font-size: 34px;
                font-weight: bold;
                border-radius: 8px;
                margin-bottom: 20px;
                text-align:center;
                 font-family: "Montserrat", serif;
            }

            .grid {
                display: grid;
                grid-template-columns: repeat(3, 1fr);
                gap: 20px;
                justify-items: center;
            }

            .grid-item {
            background-color: #fddab0;
            border-radius: 8px;
            padding: 20px;
            width: 200px;
            text-align: center;
            display: flex;
            flex-direction: column;
            align-items: center;   
            transition: background-color 0.3s ease, transform 0.3s ease, box-shadow 0.3s ease;
            }

            .grid-item:hover {
                background-color: #E9C8A3; 
                transform: scale(1.05); 
                box-shadow: 0 8px 15px rgba(0, 0, 0, 0.2); 
            }

            .grid-item img {
                width: 100px;
                height: auto;
                margin-bottom: 10px;
            }

            .grid-item h3 {
                font-size: 16px;
                text-transform: uppercase;
                margin-top: 10px;
                font-family: "Montserrat", serif;
                font-weight:500;
            }
            .content{
                 position: fixed;
                 top: 12rem;
                 right: 10rem;
                 width: 30vw;
                 height: 70%;
                 background-color: #fff9ec;
                 box-shadow: 2px 0 5px rgba(0, 0, 0, 0.2);
                
            }
         /*  CONTENT  */

            .content-container {
                position: fixed;
                top: 12rem;
                right: -40rem;
                width: 30vw;
                height: 70%;
                background-color: #fff9ec;
                box-shadow: 2px 0 5px rgba(0, 0, 0, 0.2);
                transition: right 0.3s ease;
                transition: background-color 0.5s ease, transform 0.5s ease;
            }

                .content-container.active {
                    right: 10rem;
                    transform: scale(1.2);
                }
            .overweight{
                margin-top:2rem;
                margin-left:1rem;
                margin-right:1rem;
                margin-bottom:3rem;
                background-color: #fed59a;
                border-radius: 8px;
                padding: 20px;
                font-family: "Montserrat", serif;
                overflow:scroll;
                height:60vh;
            }
             .overweight::-webkit-scrollbar{
                display:none;
            }

            .underweight{
                margin-top:2rem;
                margin-left:1rem;
                margin-right:1rem;
                background-color: #fed59a;
                border-radius: 8px;
                padding: 20px;
               
            }
            .span{
                text-decoration:underline;
                font-weight:bold;
            }
            h1{
                text-decoration:underline;
                text-align: center;
                background-color: #ECB176;
                border-radius: 8px;
                margin-top:0;
                padding:1rem;
            }
            h2{
                font-size:20px;
                margin-bottom:0.1rem;
                margin-top:1.5rem;
               
            }
            .fonts{
                font-size:13px;
            }
            .overweight-panel1{
                 background-color: #ECB176;
                 border-radius: 8px;
                 padding: 15px;
                 margin-bottom:1rem;
                 padding-bottom:2rem;
                 
            }
            #shihtzu1{
                overflow:scroll;
            }
            #shihtzu2{
                 overflow:scroll;
            }
            #shihtzu3{
                overflow:scroll;
            }
            #shihtzu1::-webkit-scrollbar,  #shihtzu2::-webkit-scrollbar,  #shihtzu3::-webkit-scrollbar{
                display:none;
            }
            #ddlPages{
                margin-top:10rem;
            }
            .dropdown-container{
                margin-left:10rem;
                padding-top:7rem;
            }
            /* Label styling */
            .dropdown-label {
                font-size: 18px;
                font-weight: bold;
                margin-right: 10px;
            }

            /* Dropdown styling */
            .styled-dropdown {
                width: 220px;
                padding: 8px;
                font-size: 16px;
                border: 2px solid #cccccc;
                border-radius: 5px;
                background-color: #ffffff;
                cursor: pointer;
                transition: all 0.3s ease;
            }

            /* Dropdown hover and focus */
            .styled-dropdown:hover {
                border-color: #ff9900;
                background-color: #fffcf5;
            }

            .styled-dropdown:focus {
                outline: none;
                border-color: white;
                box-shadow: 0 0 5px rgba(255, 102, 0, 0.5);
            }
            .picture{
                width:40%;
                margin-left:11rem;
                margin-bottom:1rem;
                border-radius:5%;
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
                        event.preventDefault(); 
                        document.forms[0].submit(); 
                    }
                });
             });
             // CONTENT //
             function toggleMenuContent(selectedId) {
                 const ids = ['shihtzu1', 'shihtzu2', 'shihtzu3'];
                 ids.forEach(id => {
                     const menu = document.getElementById(id);
                     if (id === selectedId) {
                         menu.classList.add('active'); 
                     } else {
                         menu.classList.remove('active'); 
                     }
                 });
             }
             function overweight() {
                 toggleMenuContent('shihtzu1');
             }

             function normal() {
                 toggleMenuContent('shihtzu2');
             }

             function underweight() {
                 toggleMenuContent('shihtzu3');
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

        <!-- DRODOWN LIST -->
        <div class="dropdown-container">
            <asp:DropDownList ID="ddlPages" CssClass="styled-dropdown" runat="server" AutoPostBack="True" OnSelectedIndexChanged="ddlPages_SelectedIndexChanged">
                <asp:ListItem Text="-- Select a Breed --" Value="" />
                <asp:ListItem Text="Husky" Value="husky.aspx" />
                <asp:ListItem Text="Golden Retriever" Value="goldenretriever.aspx" />
            </asp:DropDownList>
        </div>

        <!-- CONTENT -->
        <div class="container">
            <div class="title">Dietary Plan for Your Pet</div>
            <div class="grid">
                <div class="grid-item">
                    <asp:ImageButton ID="imgOverweight" runat="server" ImageUrl="../img/shihtzu1.png" OnClientClick="overweight(); return false;" Width="300px"/>
                    <h3>Overweight</h3>
                </div>
                <div class="grid-item">
                    <asp:ImageButton ID="imgNormal" runat="server" ImageUrl="../img/shihtzu2.png" OnClientClick="normal(); return false;" Width="300px"/>
                    <h3>Normal</h3>
                </div>
                <div class="grid-item">
                    <asp:ImageButton ID="imgUnderweight" runat="server" ImageUrl="../img/shihtzu3.png" OnClientClick="underweight(); return false;" Width="300px"/>
                    <h3>Underweight</h3>
                </div>
            </div>
        </div>

        <div class="content">
            <div>

            </div>
            <div class="overweight">
                <asp:Label runat="server">The <span class="span">Shih Tzu</span> is a small, friendly, and affectionate dog breed known for its long, luxurious coat and charming personality.  <br />
<span class="span">Origin</span>: The Shih Tzu originates from Tibet and was further developed in China. It was traditionally a companion dog for Chinese royalty. <br />
<span class="span">Size</span>: Shih Tzus are small dogs, typically weighing between 9–16 pounds (4–7 kg) and standing about 8–11 inches (20–28 cm) tall at the shoulder. <br />
<span class="span">Lifespan</span>: They have a life expectancy of 10–16 years with proper care.  <br />
<span class="span">Coat</span>: They have a double coat that can grow long and flowing, requiring regular grooming to prevent tangles. Their fur can come in a wide variety of colors and patterns. <br />
<span class="span">Face</span>: Shih Tzus have a distinct, short muzzle and a flat face (brachycephalic), with large, dark, and round eyes. <br />
<span class="span">Tail</span>: Their tail is usually plumed and carried curled over their back. <br />
<span class="span">Personality</span>: Shih Tzus are friendly, outgoing, and affectionate. They are known for their love of companionship and thrive in families. <br />
<span class="span">Adaptability</span>: They are excellent indoor dogs and adapt well to apartments or smaller homes. <br />
<span class="span">Behavior</span>: They are typically good with children and other pets. While playful, they are not overly energetic and enjoy lounging as much as playtime. <br />
<span class="span">Grooming</span>: Their coat requires regular grooming, brushing, and occasional professional trims. Many owners opt for a "puppy cut" to simplify maintenance. <br />
<span class="span">Exercise</span>: Shih Tzus don't need extensive exercise—short daily walks and some playtime are enough. <br />
<span class="span">Health</span>: As a brachycephalic breed, they are prone to breathing difficulties in hot or humid weather. Regular vet check-ups can help manage common health issues like dental problems, ear infections, or skin allergies. <br />  <br />
The name "Shih Tzu" means "Lion Dog" in Mandarin.
Despite their regal history, they are humble, loyal, and love being part of a family.
They are often referred to as "lap dogs" due to their affectionate and cuddly nature.</asp:Label>
            </div>
           
             
        </div>

         <!-- SHITZUI 1 -->
        <div id="shihtzu1" class="content-container">
            <h1>OVERWEIGHT</h1>
            
            <img src="../img/os.png" alt="Petopia Logo" class="picture"/>
            <div class="overweight-panel1">
                
                <h2>Treat Alternatives (Use Sparingly)</h2>
                <asp:Label runat="server" CssClass="fonts">● Small slices of fresh vegetables (carrots, cucumbers, zucchini). <br />
                                                           ● Freeze-dried single-ingredient protein treats (e.g., chicken or fish). <br />
                                                           ● Avoid fatty or sugary treats.
                </asp:Label>
            </div>

            <div class="overweight-panel1">
                <h2>Feeding Tips</h2>
                <asp:Label runat="server" CssClass="fonts"> ● Accurate Measuring: Use a kitchen scale or measuring cup to avoid overfeeding. <br />
                                                            ● Avoid Human Foods: Especially fatty or sugary items. <br />
                                                            ● Hydration: Always ensure access to fresh water. <br />
                                                            ● Eliminate Table Scraps: These can quickly add unnecessary calories.
                </asp:Label>
            </div>

            <div class="overweight-panel1">
                <h2>Exercise Recommendations</h2>
                <asp:Label runat="server" CssClass="fonts"> ● Daily Walks: Short, consistent walks 1-2 times per day (10–20 minutes). <br />
                                                            ● Indoor Play: Gentle games of fetch or tug-of-war to keep activity levels up.
                </asp:Label>
            </div>

            <div class="overweight-panel1">
                <h2>Morning Meal</h2>
                <asp:Label runat="server" CssClass="fonts"> ● Choose a vet-recommended brand like Hill’s Science Diet Light, Royal Canin Weight Control, or Purina Pro Plan Weight Management. <br />
                                                            ● Feed the prescribed amount based on your dog's ideal weight (not current weight). <br />
                                                            ● Add a few steamed green beans or carrots for fiber and crunch.
                </asp:Label>
            </div>

            <div class="overweight-panel1">
                <h2>Afternoon Snack (Optional)</h2>
                <asp:Label runat="server" CssClass="fonts"> ● 1-2 small, low-calorie treats (e.g., Blue Buffalo Health Bars, Zuke’s Mini Naturals, or a piece of plain, cooked chicken breast). <br />
                                                            ● Alternatively, raw baby carrots or a small slice of apple (no seeds).
                </asp:Label>
            </div>

            <div class="overweight-panel1">
                <h2>Evening Meal</h2>
                <asp:Label runat="server" CssClass="fonts"> ● Same brand and portion as morning meal. <br />
                                                            ● Mix in a small amount of plain, steamed vegetables like zucchini or broccoli (avoid onions, garlic, or seasoned veggies).
                </asp:Label>
            </div>
        </div>

        <!-- SHITZUI 2 -->
       <div id="shihtzu2" class="content-container">
           <h1>NORMAL WEIGHT</h1>
           <img src="../img/ns.png" alt="Petopia Logo" class="picture"/>
            <div class="overweight-panel1">   
                <h2>Nutritional Components:</h2>
                <asp:Label runat="server" CssClass="fonts">● High-Quality Protein: Ensure the diet includes quality animal-based proteins such as chicken, beef, turkey, lamb, or fish to support muscle maintenance and overall health.  <br />
                                                           ● Healthy Fats: Incorporate sources of healthy fats like fish oil or flaxseed to promote a shiny coat and healthy skin. <br />
                                                           ● Carbohydrates: Include easily digestible carbohydrates such as sweet potatoes or brown rice for energy. <br />
                                                           ● Fruits and Vegetables: Add a variety of fruits and vegetables to provide essential vitamins and minerals.

                </asp:Label>
            </div>

            <div class="overweight-panel1">
                <h2>Feeding Schedule:</h2>
                <asp:Label runat="server" CssClass="fonts"> ● Frequency: Feed your adult Shih Tzu 2 to 3 times per day to maintain consistent energy levels and support their metabolism.  <br />
                                                            ● Portion Size: The daily serving size typically ranges from 3/4 to 1 1/4 cups of food per 10 pounds of body weight, divided into the appropriate number of meals. Adjust portions based on your dog's activity level, age, and specific health needs.
                </asp:Label>
            </div>

            <div class="overweight-panel1">
                <h2>Monitoring Weight and Health:</h2>
                <asp:Label runat="server" CssClass="fonts"> ● Regular Weigh-Ins: Monitor your Shih Tzu's weight regularly to ensure they remain within the healthy range of 9 to 16 pounds (4 to 7 kg).  <br />
                                                            ● Body Condition Score (BCS): Assess your dog's body condition by feeling for ribs and observing their waistline. A veterinarian can assist in determining the ideal BCS for your pet.
                </asp:Label>
            </div>

            <div class="overweight-panel1">
                <h2>Treats and Snacks:</h2>
                <asp:Label runat="server" CssClass="fonts"> ● Healthy Options: Offer healthy treats like small pieces of fruits or vegetables, ensuring they are safe for canine consumption.  <br />
                                                            ● Moderation: Limit treats to no more than 10% of the daily caloric intake to prevent weight gain.
                </asp:Label>
            </div>

            <div class="overweight-panel1">
                <h2>Special Considerations:</h2>
                <asp:Label runat="server" CssClass="fonts"> ● Food Allergies: Be aware of potential food allergies or sensitivities. Common allergens include certain proteins or grains. If you notice signs like itching, digestive issues, or ear infections, consult your veterinarian. <br />
                                                            ● Avoid Harmful Foods: Ensure your Shih Tzu does not consume toxic foods such as chocolate, grapes, raisins, onions, or garlic.
                </asp:Label>
            </div>

            <div class="overweight-panel1">
                <h2>Choosing the Right Food:</h2>
                <asp:Label runat="server" CssClass="fonts">● Commercial Diets: Opt for reputable brands that offer formulas specifically designed for small breeds, ensuring they meet the nutritional requirements of your Shih Tzu. <br />
                                                           ● Homemade Diets: If preparing homemade meals, consult with a veterinarian or a canine nutritionist to ensure the diet is balanced and meets all of your dog's nutritional needs.
                </asp:Label>
            </div>
        </div>

        <!-- SHITZUI 3 -->
        <div id="shihtzu3" class="content-container">
            <h1>UNDERWEIGHT</h1>
            <img src="../img/us.png" alt="Petopia Logo" class="picture"/>
             <div class="overweight-panel1">                
                 <h2>Daily Schedule</h2>
                 <asp:Label runat="server" CssClass="fonts">● Morning Meal: 1/4 cup high-calorie small-breed dry food + 1 tbsp shredded chicken + 1 tsp fish oil.<br />
                                                            ● Midday Meal: 1/4 cup wet food (high-calorie formula) mixed with 1 tbsp cooked rice.<br />
                                                            ● Evening Meal: 1/4 cup dry food + 1 tbsp boiled sweet potato + 1 tsp coconut oil.<br />
                                                            ● Snack (Midday or Evening): 1 tbsp cottage cheese or a small treat.
                 </asp:Label>
             </div>

             <div class="overweight-panel1">
                 <h2>Main Meals</h2>
                 <asp:Label runat="server" CssClass="fonts">● High-Quality Commercial Dog Food: Choose a high-calorie, premium-quality dog food specifically formulated for small breeds.<br />
                                                            ● Look for options with at least 18% fat and 22-25% protein (AAFCO standards).
                 </asp:Label>
             </div>

             <div class="overweight-panel1">
                 <h2>Supplements (Vet-Approved)</h2>
                 <asp:Label runat="server" CssClass="fonts"> ● Weight Gain Supplements: Products like Nutri-Cal or vet-recommended calorie boosters.<br />
                                                             ● Probiotics: Support digestive health to improve nutrient absorption.
                                                             ● Multivitamins:  If recommended by the vet.
                 </asp:Label>
             </div>

             <div class="overweight-panel1">
                 <h2>Additions for Calorie Boost</h2>
                 <asp:Label runat="server" CssClass="fonts"> ● Protein Sources:Boiled, shredded chicken breast (without skin or seasoning). Hard-boiled eggs (no seasoning).<br />
                                                             ● Healthy Fats: Add a teaspoon of olive oil or coconut oil to meals for a calorie boost.<br />
                                                             ● Carbohydrates: Plain, cooked white or brown rice. Boiled sweet potatoes or pumpkin (fiber-rich and easy to digest).
                 </asp:Label>
             </div>

             <div class="overweight-panel1">
                 <h2> Snacks & Treats</h2>
                 <asp:Label runat="server" CssClass="fonts">● Healthy Treat Options: Freeze-dried liver treats. Small pieces of cooked chicken or turkey. Dog-safe peanut butter (unsalted, no xylitol). Baby carrots or apple slices (remove seeds/core).
                 </asp:Label>
             </div>

             <div class="overweight-panel1">
                 <h2>Monitoring Progress</h2>
                 <asp:Label runat="server" CssClass="fonts">● Weight Check: Weigh your dog weekly to monitor progress.<br />
                                                            ● Adjust Portions: Modify meal sizes if the weight gain is too fast or too slow.<br />
                                                            ● Activity Levels: Avoid overexertion to conserve energy for growth.
                 </asp:Label>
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
