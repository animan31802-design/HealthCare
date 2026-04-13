<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="DietChatPage2.aspx.cs" Inherits="HealthCare.DietChatPage2" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Image Gallery</title>
    <style>
        body, html {
            height: 100%;
            margin: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            background-color: #f4f4f4;
        }
        .card-container {
            display: flex;
            flex-wrap: wrap;
            gap: 16px;
        }
        .card {
            border: 1px solid #ccc;
            border-radius: 8px;
            overflow: hidden;
            width: 200px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            transition: transform 0.2s;
        }
        .card:hover {
            transform: scale(1.05);
        }
        .card img {
            width: 100%;
            height: auto;
            cursor: pointer;
        }
        .card-body {
            padding: 16px;
        }
        .card-title {
            font-size: 1.25em;
            margin: 0;
        }

        /* Modal styles */
        .modal {
            display: none;
            position: fixed;
            z-index: 1000;
            left: 0;
            top: 0;
            width: 100%;
            height: 100%;
            overflow: auto;
            background-color: rgba(0, 0, 0, 0.8);
            justify-content: center;
            align-items: center;
        }
        .modal-content {
            max-width: 80%;
            margin: auto;
        }
        .close {
            position: absolute;
            top: 10px;
            right: 25px;
            color: white;
            font-size: 35px;
            font-weight: bold;
            cursor: pointer;
        }
        .close:hover,
        .close:focus {
            color: #bbb;
            text-decoration: none;
            cursor: pointer;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="card-container" id="cardContainer">
            <!-- Cards will be dynamically added here -->
        </div>

        <!-- Modal -->
        <div id="myModal" class="modal">
            <span class="close">&times;</span>
            <img class="modal-content" id="img01">
        </div>
    </form>

    <script>
        document.addEventListener("DOMContentLoaded", function () {
            var imageUrls = <%= GetImageUrlsJson() %>;

            var cardContainer = document.getElementById("cardContainer");

            imageUrls.forEach(function (url) {
                var cardHtml = `
                    <div class='card'>
                        <img src='${url}' alt='Image'>
                        <div class='card-body'>
                            <h5 class='card-title'>Image Title</h5>
                        </div>
                    </div>`;
                cardContainer.innerHTML += cardHtml;
            });

            // Get the modal
            var modal = document.getElementById("myModal");

            // Get the image and insert it inside the modal
            var modalImg = document.getElementById("img01");

            // Get all images inside cards
            var images = document.querySelectorAll(".card img");
            images.forEach(function (image) {
                image.addEventListener("click", function () {
                    modal.style.display = "flex";
                    modalImg.src = this.src;
                });
            });

            // Get the <span> element that closes the modal
            var span = document.getElementsByClassName("close")[0];

            // When the user clicks on <span> (x), close the modal
            span.onclick = function () {
                modal.style.display = "none";
            }
        });
    </script>
</body>
</html>