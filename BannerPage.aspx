<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="BannerPage.aspx.cs" Inherits="HajjApp.BannerPage" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Rotating Banner with Input</title>
    <style>
        .bannerImage {
             width: 80%;              /* Reduce from 100% to 80% */
            height: 350px;           /* Reduce height */
            object-fit: cover;
            padding: 10px;           /* Add padding around the image */
            border-radius: 10px;     /* Optional: rounded corners */
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.15); /* Optional: light shadow */
            background-color: #f5faff; /* Optional: light background if images are transparent */
        }
        .inputGroup {
            margin: 10px;
        }
        .paddedGrid {
            margin-top: 20px;
            padding: 10px;
            border-radius: 12px;
            border: 1px solid #ccc;
            background-color: #ADD8E6;
            display: inline-block;
            width: 80%; 
        }
        .paddedGrid table {
            width: 100% !important;
            table-layout: fixed; /* forces columns to divide equally */
        }
        .inputContainer {
            display: flex;
            justify-content: center;
            flex-wrap: wrap;
            gap: 10px;
            margin-bottom: 20px;
        }
        .myGrid {
            border: 5px solid 	 #D3D3D3;
            background-color: #e6f7ff;
            margin: 20px auto;
            padding: 10px;
        }
        .myGrid table {
            width: 80% !important;
            table-layout: fixed;
           padding: 10px;
        }
        .styledInput {
            width: 40px;
            padding: 6px;
            border-radius: 6px;
            border: 1px solid #ccc;
            background-color: #e6f7ff;
            transition: all 0.2s ease;
            text-align: center;
        }
        .styledInput:hover {
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.2);
            transform: translateY(-2px);
        }
        .header-container {
            display: flex;
            align-items: center;
            background-color: #007BFF;
            color: white;
            padding: 15px 20px;
            border-radius: 10px;
            margin: 20px auto;
            width: 90%;
            box-shadow: 0 2px 8px rgba(0,0,0,0.2);
        }

        .logo {
            height: 60px;
            width: auto;
            margin-right: 20px;
        }

        .header-title {
            font-size: 28px;
            font-weight: bold;
            margin: 0;
        }
        #btnSubmit {
        transition: all 0.3s ease;
        transform: scale(1.5);
        }
    
        #btnSubmit:hover {
            transform: scale(1.6);
            cursor: pointer;
        }
        .modal {
            display: none; 
            position: fixed;
            z-index: 1000;
            left: 0;
            top: 0;
            width: 100%;
            height: 100%;
            overflow: auto;
            background-color: rgba(0,0,0,0.4);
            text-align: center;
        }

        .modal-content {
            background-color: #fefefe;
            margin: 15% auto;
            padding: 20px;
            border-radius: 10px;
            border: 1px solid #888;
            width: 40%;
            box-shadow: 0 5px 15px rgba(0,0,0,0.3);
        }
        .spinner {
        margin: 20px auto;
        width: 60px;
        height: 60px;
        border: 6px solid #f3f3f3;
        border-top: 6px solid #3498db;
        border-radius: 50%;
        animation: spin 1s linear infinite;
        }

        @keyframes spin {
            0% { transform: rotate(0deg); }
            100% { transform: rotate(360deg); }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="header-container">
            <img src="Images/logo.jpg" alt="Logo" class="logo" />
            <h1 class="header-title">NRTC Hajj Application Scheme</h1>
        </div>
        <!-- Required for Timer and Validators to function -->
        <asp:ScriptManager ID="ScriptManager1" runat="server" />

        <div style="text-align: center;">
        <img id="bannerImage" src="Images/banner1.jpg" class="bannerImage" />


    <script type="text/javascript">
        var images = [
            'Images/newbanner1.jpg',
            'Images/newbanner2.jpg',
            'Images/newbanner3.jpg',
            'Images/newbanner4.jpg'
        ];

        var currentIndex = 0;

        function changeBanner() {
            currentIndex = (currentIndex + 1) % images.length;
            document.getElementById('bannerImage').src = images[currentIndex];
        }

        setInterval(changeBanner, 3000); // every 3 seconds
    </script>
</div>

        <hr />
        <!-- Input Section -->
        <div style="text-align: center;">
            <asp:Label runat="server" Text="Enter numbers between 1 and 9:" Font-Bold="true" /><br /><br />

            <%-- Repeat for each TextBox --%>
            <div class="inputContainer">
            <div>
                <asp:TextBox ID="TextBox1" runat="server" CssClass="styledInput" />
                <asp:RangeValidator ID="RangeValidator1" runat="server" ControlToValidate="TextBox1"
                    MinimumValue="1" MaximumValue="9" Type="Integer" ErrorMessage="1-9 only" ForeColor="Red" Display="Dynamic" />
                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="TextBox1"
                    ErrorMessage="Required" ForeColor="Red" Display="Dynamic" />
            </div>

            <div>
                <asp:TextBox ID="TextBox2" runat="server" CssClass="styledInput" />
                <asp:RangeValidator ID="RangeValidator2" runat="server" ControlToValidate="TextBox2"
                    MinimumValue="1" MaximumValue="9" Type="Integer" ErrorMessage="1-9 only" ForeColor="Red" Display="Dynamic" />
                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="TextBox2"
                    ErrorMessage="Required" ForeColor="Red" Display="Dynamic" />
            </div>

            <div>
                <asp:TextBox ID="TextBox3" runat="server" CssClass="styledInput" />
                <asp:RangeValidator ID="RangeValidator3" runat="server" ControlToValidate="TextBox3"
                    MinimumValue="1" MaximumValue="9" Type="Integer" ErrorMessage="1-9 only" ForeColor="Red" Display="Dynamic" />
                <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="TextBox3"
                    ErrorMessage="Required" ForeColor="Red" Display="Dynamic" />
            </div>

            <div>
                <asp:TextBox ID="TextBox4" runat="server" CssClass="styledInput" />
                <asp:RangeValidator ID="RangeValidator4" runat="server" ControlToValidate="TextBox4"
                    MinimumValue="1" MaximumValue="9" Type="Integer" ErrorMessage="1-9 only" ForeColor="Red" Display="Dynamic" />
                <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="TextBox4"
                    ErrorMessage="Required" ForeColor="Red" Display="Dynamic" />
            </div>

            <div>
                <asp:TextBox ID="TextBox5" runat="server" CssClass="styledInput" />
                <asp:RangeValidator ID="RangeValidator5" runat="server" ControlToValidate="TextBox5"
                    MinimumValue="1" MaximumValue="9" Type="Integer" ErrorMessage="1-9 only" ForeColor="Red" Display="Dynamic" />
                <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ControlToValidate="TextBox5"
                    ErrorMessage="Required" ForeColor="Red" Display="Dynamic" />
            </div>

            <div>
                <asp:TextBox ID="TextBox6" runat="server" CssClass="styledInput" />
                <asp:RangeValidator ID="RangeValidator6" runat="server" ControlToValidate="TextBox6"
                    MinimumValue="1" MaximumValue="9" Type="Integer" ErrorMessage="1-9 only" ForeColor="Red" Display="Dynamic" />
                <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" ControlToValidate="TextBox6"
                    ErrorMessage="Required" ForeColor="Red" Display="Dynamic" />
            </div>
        </div>
            <asp:Button ID="btnSubmit" runat="server" Text="Submit" OnClientClick="return showPopupAndSubmit();" OnClick="btnSubmit_Click" />
            <br /><br />

            <asp:ValidationSummary ID="ValidationSummary1" runat="server" ForeColor="Red" />
            <asp:Label ID="lblResult" runat="server" ForeColor="Green" />
            <div id="popupModal" class="modal">
                <div class="modal-content">
                    <h3 id="popupText">Selecting lucky employee...</h3>
                    <div class="spinner"></div>
                </div>
            </div>
            <div style="text-align:center;">
            <asp:GridView ID="GridView2" runat="server" 
                AutoGenerateColumns="false" 
                Width="75%" 
                CssClass="myGrid">

                <Columns>
                    <asp:BoundField DataField="ID" HeaderText="ID">
                        <ItemStyle Width="15%" />
                    </asp:BoundField>

                    <asp:BoundField DataField="Name" HeaderText="Name">
                        <ItemStyle Width="30%" />
                    </asp:BoundField>

                    <asp:BoundField DataField="Department" HeaderText="Department">
                        <ItemStyle Width="30%" />
                    </asp:BoundField>
                </Columns>
            </asp:GridView>

            </div>
        </div>
    </form>
    <script type="text/javascript">
        function showPopupAndSubmit() {
            // Show the modal
            document.getElementById('popupModal').style.display = 'block';
            document.getElementById('popupText').innerText = "Drawing lucky employee...";

            // Wait for 3 seconds
            setTimeout(function () {
                __doPostBack('btnSubmit', '');
            }, 3000);

            return false; // prevent immediate postback
        }
    </script>
</body>
</html>
