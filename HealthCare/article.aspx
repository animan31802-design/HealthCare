<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="article.aspx.cs" Inherits="HealthCare.article" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Card View Example</title>
    <link href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css" rel="stylesheet" />
    <style>
        body {
            background-color: #f8f9fa; /* Light background color */
            justify-content: center;
            display: flex;
            justify-content: center;
            height: 100vh;
            margin: 0;
        }

        .card {
            background-color: #ffffff; /* White background for the card */
            border: 1px solid #dee2e6; /* Light gray border */
            border-radius: 10px; /* Rounded corners */
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1); /* Subtle shadow */
            margin: 10px; /* Space between cards */
        }

        .card-title {
            color: #007bff; /* Primary blue color for title */
        }

        .card-text {
            color: #6c757d; /* Secondary gray color for text */
        }

        .btn-primary {
            background-color: #007bff; /* Primary blue color for button */
            border-color: #007bff; /* Border color for button */
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <div class="row justify-content-center">
                <asp:Repeater ID="MessagesRepeater" runat="server">
                    <ItemTemplate>
                        <div class="col-md-4">
                            <div class="card">
                                <div class="card-body">
                                    <h5 class="card-title">Card Title <%# Container.ItemIndex + 1 %></h5>
                                    <p class="card-text">
                                        <asp:Label ID="MessageLabel" runat="server" Text='<%# Eval("Message") %>'></asp:Label>
                                    </p>
                                </div>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </div>
    </form>
</body>
</html>
