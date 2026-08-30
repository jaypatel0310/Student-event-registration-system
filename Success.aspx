<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="Success.aspx.cs"
    Inherits="DemoWebAndValidationControl.Success" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">

<head runat="server">

    <title>Registration Successful</title>

    <style>

        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
            font-family: Arial, Helvetica, sans-serif;
        }

        body {
            background: #f3f7fb;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .success-card {
            width: 90%;
            max-width: 550px;
            background: white;
            padding: 45px;
            text-align: center;
            border-radius: 18px;
            box-shadow: 0 10px 35px rgba(0,0,0,0.12);
        }

        .success-icon {
            width: 80px;
            height: 80px;
            margin: auto;
            border-radius: 50%;
            background: #e6f8ef;
            color: #19a463;
            font-size: 45px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 25px;
        }

        .success-card h1 {
            color: #008c9e;
            margin-bottom: 15px;
        }

        .success-message {
            color: #555;
            line-height: 1.8;
            font-size: 16px;
        }

        .register-again {
            display: inline-block;
            margin-top: 30px;
            background: #008c9e;
            color: white;
            padding: 12px 25px;
            border-radius: 7px;
            text-decoration: none;
            font-weight: bold;
        }

        .register-again:hover {
            background: #006f7c;
        }

        .footer {
            margin-top: 25px;
            color: #888;
            font-size: 12px;
        }

    </style>

</head>

<body>

<form id="form1" runat="server">

    <div class="success-card">

        <div class="success-icon">
            ✓
        </div>

        <h1>
            Registration Successful!
        </h1>

        <div class="success-message">

            <asp:Literal
                ID="litMessage"
                runat="server">
            </asp:Literal>

        </div>

        <asp:HyperLink
            ID="HyperLink1"
            runat="server"
            NavigateUrl="Registration.aspx"
            Text="Register Another Student"
            CssClass="register-again">
        </asp:HyperLink>

        <div class="footer">

            Marwadi University Student Registration Portal

        </div>

    </div>

</form>

</body>

</html>
