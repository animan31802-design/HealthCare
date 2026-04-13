<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="CalorieCounterPage.aspx.cs" Inherits="HealthCare.CalorieCounterPage" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Calorie Calculator</title>
    <style>
        body {
            font-family: 'Arial', sans-serif;
            background-color: #f5f5f5;
            color: #333;
            margin: 0;
            padding: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }
        .container {
            background: #ffffff;
            border-radius: 10px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.2);
            padding: 30px;
            width: 100%;
            max-width: 500px;
        }
        h1 {
            font-size: 28px;
            margin-bottom: 20px;
            color: #2196F3; /* Bright Blue */
            text-align: center;
        }
        .form-group {
            margin-bottom: 15px;
        }
        .form-group label {
            display: block;
            font-size: 14px;
            color: #666;
            margin-bottom: 5px;
        }
        .form-group input,
        .form-group select {
            width: 100%;
            padding: 12px;
            border: 1px solid #ddd;
            border-radius: 5px;
            background: #f9f9f9;
            color: #333;
            box-sizing: border-box;
        }
        .form-group input::placeholder {
            color: #aaa;
        }
        .btn {
            display: block;
            width: 100%;
            padding: 15px;
            background-color: #FF5722; /* Vibrant Orange */
            color: #ffffff;
            border: none;
            border-radius: 5px;
            font-size: 18px;
            cursor: pointer;
            margin-top: 20px;
            text-transform: uppercase;
        }
        .btn:hover {
            background-color: #e64a19; /* Darker Orange */
        }
        .result {
            margin-top: 20px;
            font-size: 16px;
            color: #4CAF50; /* Bright Green */
            text-align: center;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <h1>Calorie Calculator</h1>
            <div class="form-group">
                <asp:Label ID="lblAge" runat="server" Text="Age (years):"></asp:Label>
                <asp:TextBox ID="txtAge" runat="server" CssClass="form-control"></asp:TextBox>
            </div>
            <div class="form-group">
                <asp:Label ID="lblGender" runat="server" Text="Gender:"></asp:Label>
                <asp:DropDownList ID="ddlGender" runat="server" CssClass="form-control">
                    <asp:ListItem Value="Male">Male</asp:ListItem>
                    <asp:ListItem Value="Female">Female</asp:ListItem>
                </asp:DropDownList>
            </div>
            <div class="form-group">
                <asp:Label ID="lblWeight" runat="server" Text="Weight (kg):"></asp:Label>
                <asp:TextBox ID="txtWeight" runat="server" CssClass="form-control"></asp:TextBox>
            </div>
            <div class="form-group">
                <asp:Label ID="lblHeight" runat="server" Text="Height (cm):"></asp:Label>
                <asp:TextBox ID="txtHeight" runat="server" CssClass="form-control"></asp:TextBox>
            </div>
            <div class="form-group">
                <asp:Label ID="lblActivityLevel" runat="server" Text="Activity Level:"></asp:Label>
                <asp:DropDownList ID="ddlActivityLevel" runat="server" CssClass="form-control">
                    <asp:ListItem Value="Sedentary">Sedentary (little or no exercise)</asp:ListItem>
                    <asp:ListItem Value="Light">Lightly active (light exercise/sports 1-3 days/week)</asp:ListItem>
                    <asp:ListItem Value="Moderate">Moderately active (moderate exercise/sports 3-5 days/week)</asp:ListItem>
                    <asp:ListItem Value="Active">Very active (hard exercise/sports 6-7 days a week)</asp:ListItem>
                    <asp:ListItem Value="ExtraActive">Extra active (very hard exercise/physical job)</asp:ListItem>
                </asp:DropDownList>
            </div>
            <asp:Button ID="btnCalculate" runat="server" Text="Calculate" OnClick="btnCalculate_Click" CssClass="btn" /><br /><br />
            <center><asp:Label ID="lblResult" runat="server" CssClass="result"></asp:Label></center>
        </div>
    </form>
</body>
</html>