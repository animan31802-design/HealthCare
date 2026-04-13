<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="consultancyMode.aspx.cs" Inherits="HealthCare.consultancyMode" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Card View</title>
    <style>
        body {
            background: #f0f2f5;
            font-family: Arial, sans-serif;
            text-align: center;
            justify-content:center;
        }
        .card-container {
            display: flex;
            justify-content: space-around;
            margin-top: 150px;
            padding: 30px;
        }
        .card {
            width: 350px;
            height: 350px;
            text-align: center;
            border: none;
            border-radius: 12px;
            overflow: hidden;
            cursor: pointer;
            transition: transform 0.3s, box-shadow 0.3s;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
            background: linear-gradient(135deg, #ff9a9e, #fad0c4);
            color: #fff;
            position: relative;            
        }
        .card img {
            width: 100%;
            height: 60%;
            object-fit: cover;
            border-bottom: 4px solid #fff;
        }
        .card-description {
            padding: 10px;
            background: rgba(0, 0, 0, 0.4);
            position: absolute;
            bottom: 0;
            width: 100%;
            color: #fff;
        }
        .card:hover {
            transform: translateY(-10px);
            box-shadow: 0 8px 16px rgba(0, 0, 0, 0.3);
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="card-container">
            <asp:ImageButton ID="ImageButton1" runat="server" ImageUrl="~/Images/Online.png" PostBackUrl="OnlineApp.aspx" CssClass="card" />
            <asp:ImageButton ID="ImageButton3" runat="server" ImageUrl="~/Images/Offline.png" PostBackUrl="OfflineApp.aspx" CssClass="card" />
        </div>
    </form>
</body>
</html>