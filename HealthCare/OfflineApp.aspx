<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="OfflineApp.aspx.cs" Inherits="HealthCare.OfflineApp" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Select Specialist</title>
    <link rel="stylesheet" href="https://unpkg.com/leaflet/dist/leaflet.css" />
    <script src="https://unpkg.com/leaflet/dist/leaflet.js"></script>
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script type="text/javascript">
        var map;

        function initializeMap() {
            map = L.map('map').setView([12.974204, 77.590139], 10); // Updated default view to Chennai

            L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {
                maxZoom: 19,
                attribution: '© OpenStreetMap contributors'
            }).addTo(map);
        }

        function loadSpecialistsMarkers(specialists) {
            // Clear existing markers
            map.eachLayer(function (layer) {
                if (layer instanceof L.Marker) {
                    map.removeLayer(layer);
                }
            });

            specialists.forEach(function (spec) {
                L.marker([spec.Latitude, spec.Longitude]).addTo(map)
                    .bindPopup(spec.Name);
            });
        }

        $(document).ready(function () {
            initializeMap();

            $('#specialization').change(function () {
                // Load specialists based on selected specialization
                var specializationId = $(this).val();
                if (specializationId) {
                    $('#specialist').empty();
                    var filteredSpecialists = specialistsData.filter(function (spec) {
                        return spec.SpecializationId === specializationId;
                    });
                    filteredSpecialists.forEach(function (spec) {
                        $('#specialist').append('<option value="' + spec.Id + '">' + spec.Name + '</option>');
                    });
                }
            });

            $('#findSpecialists').click(function () {
                // Show map and list specialists nearby
                var specializationId = $('#specialization').val();
                if (specializationId) {
                    var filteredSpecialists = specialistsData.filter(function (spec) {
                        return spec.SpecializationId === specializationId;
                    });
                    loadSpecialistsMarkers(filteredSpecialists);
                }
            });

            $('#appointmentForm').submit(function (event) {
                event.preventDefault();
                // Simulate form submission
                alert('Appointment scheduled successfully!');
            });
        });
    </script>

    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            color: #333;
            margin: 0;
            padding: 0;
        }

        form {
            background: #fff;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
            max-width: 600px;
            margin: 20px auto;
            padding: 20px;
            box-sizing: border-box;
        }

        h1 {
            color: #007BFF;
            text-align: center;
            margin-bottom: 20px;
        }

        label {
            display: block;
            margin: 10px 0 5px;
            color: #555;
        }

        .form-group {
            margin-bottom: 15px;
        }

        select, input[type="date"], input[type="time"], button, input[type="submit"] {
            padding: 10px;
            border-radius: 4px;
            border: 1px solid #ddd;
            font-size: 16px;
            width: 100%;
        }

        button, input[type="submit"] {
            background-color: #007BFF;
            color: white;
            border: none;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }

            button:hover, input[type="submit"]:hover {
                background-color: #0056b3;
            }

        #map {
            height: 400px;
            margin-top: 20px;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }
    </style>
</head>
<body>
    <form id="appointmentForm" runat="server">
        <h1>Select Specialist</h1>
        <div class="form-group">
            <label for="specialization">Choose Specialization:</label>
            <asp:DropDownList ID="specialization" runat="server"></asp:DropDownList>
        </div>
        <div class="form-group">
            <button type="button" id="findSpecialists">Find Nearby Specialists</button>
        </div>
        <div class="form-group">
            <label for="specialist">Choose Specialist:</label>
            <asp:DropDownList ID="specialist" runat="server"></asp:DropDownList>
        </div>
        <div class="form-group">
            <label for="appointmentDateTB">Appointment Date:</label>
            <asp:TextBox ID="appointmentDateTB" runat="server" TextMode="Date"></asp:TextBox>
        </div>
        <div class="form-group">
            <label for="appointmentTimeTB">Appointment Time:</label>
            <asp:TextBox ID="appointmentTimeTB" runat="server" TextMode="Time"></asp:TextBox>
        </div>
        <div class="form-group">
            <input type="submit" value="Schedule Appointment" />
        </div>
    </form>
    <div id="map"></div>
</body>
</html>
