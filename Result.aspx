<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Result.aspx.cs" Inherits="PersonalityTestApp.Result" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Personality Result</title>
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
        }
        .container { 
            background: white; 
            padding: 50px; 
            border-radius: 20px; 
            box-shadow: 0 20px 40px rgba(0,0,0,0.1); 
            max-width: 600px; 
            text-align: center; 
        }
        h1 { color: #4a5568; margin-bottom: 20px; font-size: 2.2em; }
        .result-text { 
            font-size: 1.5em; 
            line-height: 1.6; 
            background: linear-gradient(45deg, #48bb78, #38a169); 
            color: white; 
            padding: 30px; 
            border-radius: 15px; 
            margin: 30px 0; 
            display: block;
        }
        .retry-btn { 
            background: linear-gradient(45deg, #ed8936, #dd6b20); 
            color: white; 
            border: none; 
            padding: 15px 40px; 
            font-size: 1.1em; 
            border-radius: 50px; 
            cursor: pointer; 
            text-decoration: none; 
            display: inline-block; 
            transition: transform 0.3s; 
            margin-top: 20px;
        }
        .retry-btn:hover { transform: scale(1.05); }
        
        /* Fix for any overflow text */
        .result-text br {
            display: none;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <h1>🎉 Your Personality Revealed!</h1>
            <asp:Label ID="lblResult" runat="server" CssClass="result-text"></asp:Label>
            <a href="Default.aspx" class="retry-btn">🔄 Take Test Again</a>
        </div>
    </form>
</body>
</html>