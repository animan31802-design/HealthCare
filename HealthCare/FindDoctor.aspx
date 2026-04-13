<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="FindDoctor.aspx.cs" Inherits="HealthCare.FindDoctor" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Find a Doctor</title>
    <style>
        .container {
            max-width: 1200px;
            margin: 0 auto;
        }
        .card {
            border: 1px solid #ddd;
            border-radius: 5px;
            padding: 15px;
            margin: 10px 0;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            transition: transform 0.3s ease-in-out;
        }
        .card:hover {
            transform: scale(1.05);
        }
        #map {
            height: 500px;
            width: 100%;
        }
    </style>
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.6.0/jquery.min.js"></script>
    <script src="https://maps.googleapis.com/maps/api/js?key=YOUR_API_KEY"></script> <!-- Replace with your Google Maps API key -->
    <script>
        $(document).ready(function () {
            function initMap() {
                var map = new google.maps.Map(document.getElementById('map'), {
                    zoom: 12,
                    center: { lat: -34.397, lng: 150.644 }
                });

                // Placeholder for doctor locations
                var doctors = [
                    { lat: -34.397, lng: 150.644, name: 'Dr. A', rating: 4.5 },
                    { lat: -34.407, lng: 150.654, name: 'Dr. B', rating: 3.5 }
                ];

                doctors.forEach(function (doctor) {
                    var marker = new google.maps.Marker({
                        position: { lat: doctor.lat, lng: doctor.lng },
                        map: map,
                        title: doctor.name
                    });

                    var infowindow = new google.maps.InfoWindow({
                        content: `<div><strong>${doctor.name}</strong><br>Rating: ${doctor.rating} stars</div>`
                    });

                    marker.addListener('click', function () {
                        infowindow.open(map, marker);
                    });
                });
            }

            initMap();
        });
    </script>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <h2>Find a Doctor</h2>
            <div class="card">
                <label>Specialty:</label>
                <asp:DropDownList ID="ddlSpecialty" runat="server">
                    <asp:ListItem Value="">--Select--</asp:ListItem>
                    <asp:ListItem Value="Cardiologist">Cardiologist</asp:ListItem>
                    <asp:ListItem Value="Dentist">Dentist</asp:ListItem>
                    <asp:ListItem Value="Neurologist">Neurologist</asp:ListItem>
                </asp:DropDownList>
                <br />
                <label>Rating:</label>
                <asp:DropDownList ID="ddlRating" runat="server">
                    <asp:ListItem Value="">--Select--</asp:ListItem>
                    <asp:ListItem Value="4">4 stars & above</asp:ListItem>
                    <asp:ListItem Value="3">3 stars & above</asp:ListItem>
                </asp:DropDownList>
                <br />
                <asp:Button ID="btnSearch" runat="server" Text="Search" OnClick="btnSearch_Click" />
            </div>
            <div id="map"></div>
        </div>
    </form>
</body>
</html>