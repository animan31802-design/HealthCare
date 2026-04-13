<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="labTestsPage.aspx.cs" Inherits="HealthCare.labTestsPage" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style>
        .card {
            box-shadow: 0 4px 8px 0 rgba(0, 0, 0, 0.2);
            max-width: 300px;
            margin: auto;
            text-align: center;
            font-family: arial;
            background-color: darkorange;
        }

        .price {
            color: grey;
            font-size: 22px;
        }

        .card button {
            border: none;
            outline: 0;
            padding: 12px;
            color: whitesmoke;
            background-color: #000;
            text-align: center;
            cursor: pointer;
            width: 100%;
            font-size: 18px;
        }

            .card button:hover {
                opacity: 0.7;
            }
    </style>
</head>
<body style="background-image:url(Images/b3.jpg); background-size:cover; background-repeat:round;">

    <form id="form1" runat="server">

        <h2 style="text-align: center">Product Card</h2>
        <div>
            <div class="card">
                <asp:Image ID="Image1" runat="server" ImageUrl="~/Images/blood_test.png" alt="Denim Jeans" Style="width: 100%" />
                <h1>Blood test
                </h1>
                <p class="price">$19.99</p>
                <p>A blood test is a laboratory analysis performed on a blood sample that is usually extracted from a vein in the arm using a hypodermic needle, or via fingerprick.</p>
                <p>
                    <button>Add to Cart</button>
                </p>
            </div>
            <div class="card">
                <asp:Image ID="Image2" runat="server" ImageUrl="~/Images/Biopsy.png" alt="Denim Jeans" Style="width: 100%" />
                <h1>Biopsy
                </h1>
                <p class="price">$19.99</p>
                <p>A biopsy is a medical test commonly performed by a surgeon, an interventional radiologist, or an interventional cardiologist. The process involves the extraction of sample cells or tissues for examination to determine the presence or extent of a disease.</p>
                <p>
                    <button>Add to Cart</button>
                </p>
            </div>
            <div class="card">
                <asp:Image ID="Image3" runat="server" ImageUrl="~/Images/CT_scan.png" alt="Denim Jeans" Style="width: 100%" />
                <h1>CT scan
                </h1>
                <p class="price">$19.99</p>
                <p>A computed tomography scan is a medical imaging technique used to obtain detailed internal images of the body. The personnel that perform CT scans are called radiographers or radiology technologists.</p>
                <p>
                    <button>Add to Cart</button>
                </p>
            </div>
            <div class="card">
                <asp:Image ID="Image4" runat="server" ImageUrl="~/Images/Endoscopy.png" alt="Denim Jeans" Style="width: 100%" />
                <h1>Endoscopy
                </h1>
                <p class="price">$19.99</p>
                <p>An endoscopy is a procedure used in medicine to look inside the body. The endoscopy procedure uses an endoscope to examine the interior of a hollow organ or cavity of the body.</p>
                <p>
                    <button>Add to Cart</button>
                </p>
            </div>
            <div class="card">
                <asp:Image ID="Image5" runat="server" ImageUrl="~/Images/Blood_culture.png" alt="Denim Jeans" Style="width: 100%" />
                <h1>Blood culture
                </h1>
                <p class="price">$19.99</p>
                <p>A blood culture is a medical laboratory test used to detect bacteria or fungi in a person's blood. Under normal conditions, the blood does not contain microorganisms: their presence can indicate a bloodstream infection such as bacteremia or fungemia, which in severe cases may result in sepsis.</p>
                <p>
                    <button>Add to Cart</button>
                </p>
            </div>
            <div class="card">
                <asp:Image ID="Image6" runat="server" ImageUrl="~/Images/urinalysis.png" alt="Denim Jeans" Style="width: 100%" />
                <h1>Urinalysis
                </h1>
                <p class="price">$19.99</p>
                <p>Urinalysis, a portmanteau of the words urine and analysis, is a panel of medical tests that includes physical examination of the urine, chemical evaluation using urine test strips, and microscopic examination.</p>
                <p>
                    <button>Add to Cart</button>
                </p>
            </div>
        </div>
    </form>

</body>
</html>
