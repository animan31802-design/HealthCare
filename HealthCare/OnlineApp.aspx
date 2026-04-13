<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="OnlineApp.aspx.cs" Inherits="HealthCare.OnlineApp" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Book Appointment</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            margin: 0;
            padding: 0;
        }
        .container {
            width: 50%;
            margin: 50px auto;
            padding: 20px;
            background-color: #fff;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
        }
        h2 {
            color: #333;
            text-align: center;
            margin-bottom: 20px;
        }
        .form-group {
            margin-bottom: 15px;
        }
        .form-group label {
            display: block;
            margin-bottom: 5px;
            font-weight: bold;
        }
        .form-group select,
        .form-group input {
            width: 100%;
            padding: 10px;
            border-radius: 4px;
            border: 1px solid #ddd;
            font-size: 16px;
        }
        .form-group select {
            background-color: #fafafa;
        }
        .form-group input[type="date"],
        .form-group input[type="time"] {
            background-color: #e0f7fa;
        }
        .form-group button {
            width: 100%;
            padding: 10px;
            border: none;
            border-radius: 4px;
            background-color: #007bff;
            color: #fff;
            font-size: 16px;
            cursor: pointer;
            transition: background-color 0.3s;
        }
        .form-group button:hover {
            background-color: #0056b3;
        }
        .form-group button:disabled {
            background-color: #6c757d;
            cursor: not-allowed;
        }
    </style>
    <script>
        $(document).ready(function () {
            
            $('#appointmentForm').submit(function (event) {
                event.preventDefault();
                // Simulate form submission
                alert('Appointment scheduled successfully!');
            });
        });
    </script>
</head>
<body>
    <form id="appointmentForm" runat="server">
        <div class="container">
            <h2>Book Your Appointment</h2>
            
            <!-- Specialization Selection -->
            <div class="form-group">
                <label for="ddlSpecialization">Specialization:</label>
                <asp:DropDownList ID="ddlSpecialization" runat="server" AutoPostBack="True" OnSelectedIndexChanged="ddlSpecialization_SelectedIndexChanged">
                    <asp:ListItem Text="--Select Specialization--" Value="" />
                    <asp:ListItem Text="Cardiologist" Value="Cardiologist" />
                    <asp:ListItem Text="Dermatologist" Value="Dermatologist" />
                    <asp:ListItem Text="Pediatrician" Value="Pediatrician" />
                </asp:DropDownList>
            </div>

            <!-- Specialist Selection -->
            <div class="form-group">
                <label for="ddlSpecialist">Specialist:</label>
                <asp:DropDownList ID="ddlSpecialist" runat="server" Enabled="false">
                    <asp:ListItem Text="--Select Specialist--" Value="" />
                </asp:DropDownList>
            </div>

            <!-- Appointment Date and Time -->
            <div class="form-group">
                <label for="txtDate">Appointment Date:</label>
                <asp:TextBox ID="txtDate" runat="server" TextMode="Date" Enabled="false" />
            </div>

            <div class="form-group">
                <label for="txtTime">Appointment Time:</label>
                <asp:TextBox ID="txtTime" runat="server" TextMode="Time" Enabled="false" />
            </div>

            <div class="form-group">
                <asp:Button ID="btnSubmit" runat="server" Text="Submit" OnClick="btnSubmit_Click" Enabled="false" />
            </div>
        </div>
    </form>
</body>
</html>
