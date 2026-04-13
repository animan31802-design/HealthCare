<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="medicinePage.aspx.cs" Inherits="HealthCare.medicinePage" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style>
        
    </style>
</head>
<body style="background-image:url(Images/b3.jpg); background-size:cover; background-repeat:round;">

    <form id="form1" runat="server">

        <h2 style="text-align: center">Product Card</h2>
        <div>
            <div class="card">
                <asp:Image ID="Image1" runat="server" ImageUrl="~/Images/Simethicone.png" alt="Denim Jeans" Style="width: 100%" />
                <h1>Simethicone
                </h1>
                <p class="price">$19.99</p>
                <p>Simethicone is a medication used in the management and treatment of flatulence. This activity describes the indications, mechanism of action, and contraindications for simethicone as a valuable agent in the control of excess gas production.</p>
                <p>
                    <button>Add to Cart</button>
                </p>
            </div>
            <div class="card">
                <asp:Image ID="Image2" runat="server" ImageUrl="~/Images/L_ornithine.png" alt="Denim Jeans" Style="width: 100%" />
                <h1>L ornithine
                </h1>
                <p class="price">$19.99</p>
                <p>Ornithine is a non-proteinogenic α-amino acid that plays a role in the urea cycle. Ornithine is abnormally accumulated in the body in ornithine transcarbamylase deficiency. The radical is ornithyl.</p>
                <p>
                    <button>Add to Cart</button>
                </p>
            </div>
            <div class="card">
                <asp:Image ID="Image3" runat="server" ImageUrl="~/Images/vitamin_d3.png" alt="Denim Jeans" Style="width: 100%" />
                <h1>Vitamin D3
                </h1>
                <p class="price">$19.99</p>
                <p>Ultra D3 drops help in the absorption and utilization of nutrients. Important for growth and mineralisation of bones and teeth. It helps in building stronger bones and teeth. Promotes overall growth and development. Boosts immunity in infants.</p>
                <p>
                    <button>Add to Cart</button>
                </p>
            </div>
            <div class="card">
                <asp:Image ID="Image4" runat="server" ImageUrl="~/Images/Wysolone.png" alt="Denim Jeans" Style="width: 100%" />
                <h1>Wysolone 10 MG
                </h1>
                <p class="price">$19.99</p>
                <p>It belongs to the class of corticosteroids which are steroids used to treat various allergic conditions and to relieve pain and inflammation in different parts of the body. The tablet works by inhibiting the release of chemicals, which cause allergic and inflammatory conditions.</p>
                <p>
                    <button>Add to Cart</button>
                </p>
            </div>
            <div class="card">
                <asp:Image ID="Image5" runat="server" ImageUrl="~/Images/B_complex.png" alt="Denim Jeans" Style="width: 100%" />
                <h1>B complex
                </h1>
                <p class="price">$19.99</p>
                <p>Vitamin B complex is a group of vitamins that are vital for your health and your development. A healthy, well-rounded diet can usually supply you with all the vitamin B you need, although there are some situations where your doctor may recommend that you take a supplement.</p>
                <p>
                    <button>Add to Cart</button>
                </p>
            </div>
            <div class="card">
                <asp:Image ID="Image6" runat="server" ImageUrl="~/Images/Metaxalone.png" alt="Denim Jeans" Style="width: 100%" />
                <h1>Metaxalone
                </h1>
                <p class="price">$19.99</p>
                <p>Metaxalone, a muscle relaxant, is used with rest, physical therapy, and other measures to relax muscles and relieve pain and discomfort caused by strains, sprains, and other muscle injuries.</p>
                <p>
                    <button>Add to Cart</button>
                </p>
            </div>
        </div>
    </form>

</body>
</html>
