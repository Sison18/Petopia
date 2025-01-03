<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="choosePet.aspx.vb" Inherits="sdfp.choosePet" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
         <link href="choosePet.css" rel="stylesheet" />
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet"/>
     <link href="../img/signin_icon.png" rel="icon" />
     <title>Choose your pet</title>
        <style>
    body {
        background: linear-gradient(to bottom, #f5c8a1, #fdf3e6);
         font-family: 'Poppins', sans-serif;
    }
    body::-webkit-scrollbar,  #shihtzu2::-webkit-scrollbar,  #shihtzu3::-webkit-scrollbar{
         display:none;
     }

    .container {
        width: 19vw;
        border: 1px, solid, #591F09;
        background: #591F09;
        border-radius: 3rem;
        margin: 2rem;
        grid-column:1/5;  
    }

    .choose{
         grid-column:1/5;
         text-align:center;
         font-weight:900;
         font-size:25px;
    }

    .img_paw {
        width: 50px;
        padding-top: 1.5rem;
        padding-bottom: 1rem;
        padding-left: 2rem;
    }

    #l_petopia {
        font-size: 3rem;
        position: relative;
        bottom: 1.1rem;
        left: 1.3rem;
        color: snow;
    }

    .grid-container {
        display: grid;
        grid-template-columns: repeat(4, 1fr);
        gap: 80px;
        padding: 20px;
        margin-left:3rem;
        margin-bottom:6rem;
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
    }

        .pet-grid:hover {
            transform: translateY(-10px) scale(1.05); 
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
        width: 350px;
        height: 300px;
        perspective: 1000px;
    }

    .flipper {
        width: 100%;
        height: 100%;
        position: relative;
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
    #rabbit{
        padding-bottom:2rem;
    } 
    #turtle{
        margin-top:1rem;
    }
    #fish{
         padding-bottom:2rem;
    }
    #ferret{
        padding-bottom:2.5rem;
    }
  
        </style>
    <script>
        function flipImage(event, flipId) {
            event.preventDefault(); 
            const flipper = document.getElementById(flipId);
            flipper.classList.toggle('show-back');
        }
    </script>
</head>
<body>
    <form id="form1" runat="server">
        <div class="grid-container">
            <div class="container">
                <img src="../img/signin_icon.png" alt="Alternate Text" class="img_paw"/>
                <asp:Label ID="l_petopia" runat="server" Text="Petopia"></asp:Label> 
            </div>
            
            <p class="choose">Choose your pet</p>

             <!-- DOG -->
             <div class="flip-container">
                <div class="flipper" id="flipper0" oncontextmenu="flipImage(event, 'flipper0')">
                    <!-- Front Image -->
                    <div class="front">
                        <div class="pet-grid" id="dog">
                            <p>DOG</p>
                            <asp:ImageButton ID="btnDog" runat="server" ImageUrl="../img/dog.png" />
                        </div>
                    </div>
                    <!-- Back Image -->
                    <div class="back">
                       <div class="pet-grid">
                            <asp:Label ID="lblDog" runat="server" Text="A dog is a domesticated mammal from the species Canis lupus familiaris. Known as man's best friend, dogs have been bred for thousands of years for various purposes, such as companionship, hunting, herding, guarding, and more."></asp:Label> <br />    
                        </div>
                    </div>
                </div>
            </div>

             <!-- CAT -->
             <div class="flip-container">
                <div class="flipper" id="flipper1" oncontextmenu="flipImage(event, 'flipper1')">
                    <!-- Front Image -->
                    <div class="front">
                        <div class="pet-grid" id="cat">
                            <p>CAT</p>
                            <asp:ImageButton ID="btnCat" runat="server" ImageUrl="../img/cat.png" />
                        </div>
                    </div>
                    <!-- Back Image -->
                    <div class="back">
                       <div class="pet-grid">
                            <asp:Label ID="lblCat" runat="server" Text="A cat is a small, typically furry, carnivorous mammal belonging to the species Felis catus. Cats are domesticated animals and one of the most popular pets worldwide."></asp:Label> <br />    
                        </div>
                    </div>
                </div>
            </div>

            <!-- RAT -->
             <div class="flip-container">
                <div class="flipper" id="flipper2" oncontextmenu="flipImage(event, 'flipper2')">
                    <!-- Front Image -->
                    <div class="front">
                        <div class="pet-grid" id="rat">
                            <p>RAT</p>
                            <asp:ImageButton ID="btnRat" runat="server" ImageUrl="../img/rat.png" />
                        </div>
                    </div>
                    <!-- Back Image -->
                    <div class="back">
                       <div class="pet-grid">
                            <asp:Label ID="Label2" runat="server" Text="A rat is a medium-sized rodent belonging to the genus Rattus. Rats are known for their adaptability and are found all over the world, thriving in various environments. They are closely related to mice, though generally larger."></asp:Label> <br />    
                        </div>
                    </div>
                </div>
            </div>

            <!-- SNAKE -->
             <div class="flip-container">
                <div class="flipper" id="flipper3" oncontextmenu="flipImage(event, 'flipper3')">
                    <!-- Front Image -->
                    <div class="front">
                        <div class="pet-grid" id="snake">
                            <p>SNAKE</p>
                            <asp:ImageButton ID="btnSnake" runat="server" ImageUrl="../img/snake.png" />
                        </div>
                    </div>
                    <!-- Back Image -->
                    <div class="back">
                       <div class="pet-grid">
                            <asp:Label ID="lblSnake" runat="server" Text="A snake is a legless, elongated reptile belonging to the suborder Serpentes. Snakes are found on every continent except Antarctica and are highly diverse, with over 3,000 known species."></asp:Label> <br />    
                        </div>
                    </div>
                </div>
            </div>

            <!-- FERRET -->
             <div class="flip-container">
                <div class="flipper" id="flipper4" oncontextmenu="flipImage(event, 'flipper4')">
                    <!-- Front Image -->
                    <div class="front">
                        <div class="pet-grid" id="ferret">
                            <p>FERRET</p>
                            <asp:ImageButton ID="btnFerret" runat="server" ImageUrl="../img/ferret.png" />
                        </div>
                    </div>
                    <!-- Back Image -->
                    <div class="back">
                       <div class="pet-grid">
                            <asp:Label ID="lblFerret" runat="server" Text="A ferret is a small, domesticated mammal belonging to the species Mustela putorius furo. Ferrets are members of the mustelid family, which includes weasels, otters, and badgers. They are known for their playful, curious, and mischievous nature. ."></asp:Label> <br />    
                        </div>
                    </div>
                </div>
            </div>

            <!-- BIRD -->
             <div class="flip-container">
                <div class="flipper" id="flipper5" oncontextmenu="flipImage(event, 'flipper5')">
                    <!-- Front Image -->
                    <div class="front">
                        <div class="pet-grid" id="bird">
                            <p>BIRD</p>
                            <asp:ImageButton ID="btnBird" runat="server" ImageUrl="../img/bird.png" />
                        </div>
                    </div>
                    <!-- Back Image -->
                    <div class="back">
                       <div class="pet-grid">
                            <asp:Label ID="lblBird" runat="server" Text="A bird is a warm-blooded, egg-laying vertebrate animal that is characterized by feathers, a beak (or bill), and the ability to fly in most species. Birds belong to the class Aves, and there are about 10,000 species of birds worldwide. "></asp:Label> <br />    
                        </div>
                    </div>
                </div>
            </div>

            <!-- RABBIT -->
             <div class="flip-container">
                <div class="flipper" id="flipper6" oncontextmenu="flipImage(event, 'flipper6')">
                    <!-- Front Image -->
                    <div class="front">
                        <div class="pet-grid" id="rabbit">
                            <p>RABBIT</p>
                            <asp:ImageButton ID="btnRabbit" runat="server" ImageUrl="../img/rabbit.png" />
                        </div>
                    </div>
                    <!-- Back Image -->
                    <div class="back">
                       <div class="pet-grid">
                            <asp:Label ID="lblRabbit" runat="server" Text="A rabbit is a small, herbivorous mammal belonging to the family Leporidae and the genus Oryctolagus (the most common species, Oryctolagus cuniculus). They are known for their long ears, large hind legs, and fluffy tails, and are often kept as pets, farm animals, or in the wild."></asp:Label> <br />    
                        </div>
                    </div>
                </div>
            </div>

            <!-- FISH -->            
             <div class="flip-container">
                <div class="flipper" id="flipper7" oncontextmenu="flipImage(event, 'flipper7')">
                    <!-- Front Image -->
                    <div class="front">
                        <div class="pet-grid" id="fish">
                            <p>FISH</p>
                            <asp:ImageButton ID="btnFish" runat="server" ImageUrl="../img/fish.png" />
                        </div>
                    </div>
                    <!-- Back Image -->
                    <div class="back">
                       <div class="pet-grid">
                            <asp:Label ID="lblFish" runat="server" Text="A fish is a cold-blooded, aquatic vertebrate animal that is typically characterized by having gills, scales, and fins. Fish are part of the biological group Pisces and are found in nearly all aquatic environments, including oceans, rivers, lakes, and ponds."></asp:Label> <br />    
                        </div>
                    </div>
                </div>
            </div>
           
             <!-- TURTLE -->            
             <div class="flip-container">
                <div class="flipper" id="flipper10" oncontextmenu="flipImage(event, 'flipper10')">
                    <!-- Front Image -->
                    <div class="front">
                        <div class="pet-grid" id="turtle">
                            <p>TURTLE</p>
                            <asp:ImageButton ID="ImageButton3" runat="server" ImageUrl="../img/turtle.png" />
                        </div>
                    </div>
                    <!-- Back Image -->
                    <div class="back">
                       <div class="pet-grid">
                            <asp:Label ID="lblTurtle" runat="server" Text="Pet turtles are quiet and relatively undemanding, which makes them an appealing option as a companion. They aren't particularly interactive or cuddly creatures, they can carry diseases, and with their famously long lifespans, they may even outlive you. "></asp:Label> <br />    
                        </div>
                    </div>
                </div>
            </div>

           
            
        </div>
        
    </form>
</body>
</html>
