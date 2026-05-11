<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="PersonalityTestApp.Default" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Personality Test</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { 
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; 
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); 
            min-height: 100vh; 
            display: flex; 
            align-items: center; 
            justify-content: center; 
            color: #333;
            padding: 20px;
        }
        .container { 
            background: white; 
            padding: 40px; 
            border-radius: 20px; 
            box-shadow: 0 20px 40px rgba(0,0,0,0.1); 
            max-width: 1200px; 
            width: 100%; 
            text-align: center; 
        }
        h1 { color: #4a5568; margin-bottom: 10px; font-size: 2.2em; }
        p { color: #718096; font-size: 1.1em; margin-bottom: 30px; }
        
        /* Horizontal Images - Flexbox */
        .images-container {
            display: flex;
            justify-content: center;
            align-items: center;
            flex-wrap: wrap;
            gap: 25px;
            margin-bottom: 30px;
        }
        .image-option { 
            cursor: pointer; 
            border: 4px solid #e2e8f0; 
            border-radius: 15px; 
            padding: 20px; 
            transition: all 0.3s ease; 
            text-align: center;
            flex: 1 1 250px;
            max-width: 280px;
        }
        .image-option:hover { 
            transform: translateY(-8px); 
            border-color: #667eea; 
            box-shadow: 0 15px 30px rgba(102, 126, 234, 0.3); 
        }
        .image-option.selected { 
            border-color: #48bb78 !important; 
            background: linear-gradient(45deg, #48bb78, #38a169); 
            color: white; 
        }
        .image-option input { display: none; }
        img { 
            width: 100%; 
            height: 200px; 
            object-fit: cover; 
            border-radius: 10px; 
            margin-bottom: 12px; 
        }
        .image-label { 
            font-weight: bold; 
            font-size: 1.2em; 
            text-transform: uppercase; 
            letter-spacing: 0.5px; 
        }
        #btnSubmit { 
            background: linear-gradient(45deg, #667eea, #764ba2); 
            color: white; 
            border: none; 
            padding: 15px 35px; 
            font-size: 1.1em; 
            border-radius: 50px; 
            cursor: pointer; 
            transition: all 0.3s; 
            display: none; 
        }
        #btnSubmit.show { display: inline-block; }
        #btnSubmit:hover { transform: scale(1.05); }
        
        @media (max-width: 768px) {
            .images-container { flex-direction: column; }
            .image-option { max-width: 100%; }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <h1>🧠 Personality Test</h1>
            <p>Select <strong>first image</strong> jo nazar aaye:</p>
            
            <div class="images-container">
                <!-- Original Images -->
                <div class="image-option" onclick="selectImage('<%= optMountain.ClientID %>', this)">
                    <asp:RadioButton ID="optMountain" GroupName="Image" runat="server" />
                    <img src="https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=400" alt="Mountain" />
                    <div class="image-label">Mountain</div>
                </div>
                
                <div class="image-option" onclick="selectImage('<%= optForest.ClientID %>', this)">
                    <asp:RadioButton ID="optForest" GroupName="Image" runat="server" />
                    <img src="https://images.unsplash.com/photo-1441974231531-c6227db76b6e?w=400" alt="Forest" />
                    <div class="image-label">Forest</div>
                </div>
                
                <div class="image-option" onclick="selectImage('<%= optOcean.ClientID %>', this)">
                    <asp:RadioButton ID="optOcean" GroupName="Image" runat="server" />
                    <img src="https://images.unsplash.com/photo-1419242902214-272b3f66ee7a?w=400" alt="Ocean" />
                    <div class="image-label">Ocean</div>
                </div>

                <!-- New Images -->
                <div class="image-option" onclick="selectImage('<%= optDesert.ClientID %>', this)">
                    <asp:RadioButton ID="optDesert" GroupName="Image" runat="server" />
                    <img src="https://images.unsplash.com/photo-1509316785289-025f5b846b35?w=400" alt="Desert" />
                    <div class="image-label">Desert</div>
                </div>
                
                <div class="image-option" onclick="selectImage('<%= optCity.ClientID %>', this)">
                    <asp:RadioButton ID="optCity" GroupName="Image" runat="server" />
                    <img src="https://images.unsplash.com/photo-1449824913935-59a10b8d2000?w=400" alt="City" />
                    <div class="image-label">City</div>
                </div>
                
                <div class="image-option" onclick="selectImage('<%= optWaterfall.ClientID %>', this)">
                    <asp:RadioButton ID="optWaterfall" GroupName="Image" runat="server" />
                    <img src="https://images.unsplash.com/photo-1432405972618-c60b0225b8f9?w=400" alt="Waterfall" />
                    <div class="image-label">Waterfall</div>
                </div>
            </div>
            
            <asp:Button ID="btnSubmit" Text="✨ Analyze Personality" OnClick="btnSubmit_Click" runat="server" />
        </div>
    </form>

    <script>
        function selectImage(rbClientID, element) {
            // Clear all selections
            document.querySelectorAll('.image-option').forEach(opt => {
                opt.classList.remove('selected');
            });
            
            // Select clicked one
            element.classList.add('selected');
            
            // Check radio button
            document.getElementById(rbClientID).checked = true;
            
            // Show button
            document.getElementById('<%= btnSubmit.ClientID %>').classList.add('show');
        }
    </script>
</body>
</html>