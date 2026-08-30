<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="Registration.aspx.cs"
    Inherits="DemoWebAndValidationControl.Registration"
    UnobtrusiveValidationMode="None" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">

    <title>Student Event Registration</title>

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
        }

        /* HEADER */

        .header {
            background: linear-gradient(135deg, #0066a1, #00a6a6);
            color: white;
            padding: 20px 8%;
            display: flex;
            align-items: center;
            justify-content: space-between;
            box-shadow: 0 3px 12px rgba(0,0,0,0.15);
        }

        .header-left {
            display: flex;
            align-items: center;
            gap: 20px;
        }

        .logo {
            width: 220px;
            height: auto;
            background: white;
            padding: 8px;
            border-radius: 8px;
        }

        .header-title h1 {
            font-size: 28px;
            margin-bottom: 6px;
        }

        .header-title p {
            font-size: 14px;
            opacity: 0.9;
        }

        /* MAIN CONTAINER */

        .main-container {
            width: 90%;
            max-width: 1100px;
            margin: 40px auto;
        }

        /* CARD */

        .registration-card {
            background: white;
            border-radius: 15px;
            box-shadow: 0 8px 30px rgba(0,0,0,0.10);
            overflow: hidden;
        }

        .card-header {
            background: #ffffff;
            padding: 25px 35px;
            border-bottom: 1px solid #eeeeee;
        }

        .card-header h2 {
            color: #0066a1;
            font-size: 25px;
            margin-bottom: 7px;
        }

        .card-header p {
            color: #777;
            font-size: 14px;
        }

        /* FORM */

        .form-container {
            padding: 35px;
        }

        .form-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 25px;
        }

        .form-group {
            display: flex;
            flex-direction: column;
        }

        .form-group.full {
            grid-column: span 2;
        }

        .form-group label {
            font-weight: bold;
            color: #333;
            margin-bottom: 8px;
            font-size: 14px;
        }

        .input-box,
        .dropdown {
            width: 100%;
            height: 42px;
            padding: 10px 13px;
            border: 1px solid #d5dce3;
            border-radius: 7px;
            outline: none;
            font-size: 14px;
            transition: 0.3s;
        }

        .input-box:focus,
        .dropdown:focus {
            border-color: #008ca8;
            box-shadow: 0 0 0 3px rgba(0,140,168,0.12);
        }

        /* GENDER */

        .gender-box {
            display: flex;
            gap: 25px;
            align-items: center;
            padding-top: 7px;
        }

        .gender-box label {
            font-weight: normal;
            margin-left: 5px;
        }

        /* SKILLS */

        .skills-list {
            width: 100%;
            height: 130px;
            padding: 8px;
            border: 1px solid #d5dce3;
            border-radius: 7px;
            font-size: 14px;
        }

        /* CHECKBOX */

        .declaration {
            background: #f5f9fc;
            padding: 15px;
            border-radius: 8px;
            border-left: 4px solid #00a6a6;
        }

        .declaration label {
            margin-left: 5px;
            font-weight: normal;
        }

        /* VALIDATION */

        .validation {
            color: #d93025;
            font-size: 12px;
            margin-top: 5px;
        }

        /* BUTTONS */

        .button-section {
            margin-top: 30px;
            display: flex;
            gap: 15px;
            border-top: 1px solid #eeeeee;
            padding-top: 25px;
        }

        .submit-btn {
            background: #008c9e;
            color: white;
            border: none;
            padding: 12px 28px;
            border-radius: 7px;
            cursor: pointer;
            font-size: 15px;
            font-weight: bold;
            transition: 0.3s;
        }

        .submit-btn:hover {
            background: #006f7c;
            transform: translateY(-2px);
        }

        .clear-btn {
            background: #eeeeee;
            color: #444;
            border: none;
            padding: 12px 28px;
            border-radius: 7px;
            cursor: pointer;
            font-size: 15px;
            text-decoration: none;
            transition: 0.3s;
        }

        .clear-btn:hover {
            background: #dddddd;
        }

        /* VALIDATION SUMMARY */

        .validation-summary {
            margin-top: 20px;
            padding: 15px;
            background: #fff4f4;
            border-left: 4px solid #d93025;
            color: #d93025;
            border-radius: 5px;
        }

        /* MESSAGE */

        .message {
            margin-top: 20px;
            color: #008000;
            font-size: 15px;
        }

        /* UNIVERSITY LINK */

        .university-link {
            text-align: center;
            margin-top: 25px;
        }

        .university-link a {
            color: #0066a1;
            text-decoration: none;
            font-weight: bold;
        }

        .university-link a:hover {
            text-decoration: underline;
        }

        /* FOOTER */

        .footer {
            text-align: center;
            padding: 25px;
            color: #777;
            font-size: 13px;
        }

        /* MOBILE */

        @media(max-width: 700px) {

            .header {
                padding: 20px;
                flex-direction: column;
                text-align: center;
            }

            .header-left {
                flex-direction: column;
            }

            .logo {
                width: 200px;
            }

            .header-title h1 {
                font-size: 22px;
            }

            .main-container {
                width: 95%;
                margin: 20px auto;
            }

            .form-container {
                padding: 20px;
            }

            .form-grid {
                grid-template-columns: 1fr;
            }

            .form-group.full {
                grid-column: span 1;
            }

            .button-section {
                flex-direction: column;
            }

            .submit-btn,
            .clear-btn {
                width: 100%;
                text-align: center;
            }
        }

    </style>

</head>

<body>

<form id="form1" runat="server">

    <!-- HEADER -->

    <div class="header">

        <div class="header-left">

            <asp:Image
                ID="imgLogo"
                runat="server"
                ImageUrl="~/Images/Mu_LOGO.png"
                CssClass="logo" />

            <div class="header-title">

                <h1>Student Event Registration</h1>

                <p>
                    Marwadi University | Student Registration Portal
                </p>

            </div>

        </div>

    </div>


    <!-- MAIN -->

    <div class="main-container">

        <div class="registration-card">

            <!-- CARD HEADER -->

            <div class="card-header">

                <h2>Registration Form</h2>

                <p>
                    Fill in all the required details carefully to register for the event.
                </p>

            </div>


            <!-- FORM -->

            <div class="form-container">

                <div class="form-grid">


                    <!-- NAME -->

                    <div class="form-group">

                        <label>Student Name</label>

                        <asp:TextBox
                            ID="txtName"
                            runat="server"
                            CssClass="input-box">
                        </asp:TextBox>

                        <asp:RequiredFieldValidator
                            ID="rfvName"
                            runat="server"
                            ControlToValidate="txtName"
                            ErrorMessage="Name is required"
                            CssClass="validation"
                            Display="Dynamic">
                        </asp:RequiredFieldValidator>

                    </div>


                    <!-- AGE -->

                    <div class="form-group">

                        <label>Age</label>

                        <asp:TextBox
                            ID="txtAge"
                            runat="server"
                            CssClass="input-box">
                        </asp:TextBox>

                        <asp:RequiredFieldValidator
                            ID="rfvAge"
                            runat="server"
                            ControlToValidate="txtAge"
                            ErrorMessage="Age is required"
                            CssClass="validation"
                            Display="Dynamic">
                        </asp:RequiredFieldValidator>

                        <asp:RangeValidator
                            ID="rvAge"
                            runat="server"
                            ControlToValidate="txtAge"
                            Type="Integer"
                            MinimumValue="18"
                            MaximumValue="30"
                            ErrorMessage="Age must be between 18 and 30"
                            CssClass="validation"
                            Display="Dynamic">
                        </asp:RangeValidator>

                    </div>


                    <!-- EMAIL -->

                    <div class="form-group">

                        <label>Email Address</label>

                        <asp:TextBox
                            ID="txtEmail"
                            runat="server"
                            CssClass="input-box">
                        </asp:TextBox>

                        <asp:RequiredFieldValidator
                            ID="rfvEmail"
                            runat="server"
                            ControlToValidate="txtEmail"
                            ErrorMessage="Email is required"
                            CssClass="validation"
                            Display="Dynamic">
                        </asp:RequiredFieldValidator>

                        <asp:RegularExpressionValidator
                            ID="revEmail"
                            runat="server"
                            ControlToValidate="txtEmail"
                            ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$"
                            ErrorMessage="Enter a valid email address"
                            CssClass="validation"
                            Display="Dynamic">
                        </asp:RegularExpressionValidator>

                    </div>


                    <!-- DEPARTMENT -->

                    <div class="form-group">

                        <label>Department</label>

                        <asp:DropDownList
                            ID="ddlDepartment"
                            runat="server"
                            CssClass="dropdown">

                            <asp:ListItem>Select Department</asp:ListItem>
                            <asp:ListItem>CSE</asp:ListItem>
                            <asp:ListItem>CE</asp:ListItem>
                            <asp:ListItem>ICT</asp:ListItem>

                        </asp:DropDownList>

                    </div>


                    <!-- PASSWORD -->

                    <div class="form-group">

                        <label>Password</label>

                        <asp:TextBox
                            ID="txtPassword"
                            runat="server"
                            TextMode="Password"
                            CssClass="input-box">
                        </asp:TextBox>

                    </div>


                    <!-- CONFIRM PASSWORD -->

                    <div class="form-group">

                        <label>Confirm Password</label>

                        <asp:TextBox
                            ID="txtConfirm"
                            runat="server"
                            TextMode="Password"
                            CssClass="input-box">
                        </asp:TextBox>

                        <asp:CompareValidator
                            ID="cvPassword"
                            runat="server"
                            ControlToValidate="txtConfirm"
                            ControlToCompare="txtPassword"
                            ErrorMessage="Passwords do not match"
                            CssClass="validation"
                            Display="Dynamic">
                        </asp:CompareValidator>

                    </div>


                    <!-- GENDER -->

                    <div class="form-group">

                        <label>Gender</label>

                        <div class="gender-box">

                            <asp:RadioButton
                                ID="rbMale"
                                runat="server"
                                GroupName="Gender"
                                Text="Male" />

                            <asp:RadioButton
                                ID="rbFemale"
                                runat="server"
                                GroupName="Gender"
                                Text="Female" />

                        </div>

                    </div>


                    <!-- SKILLS -->

                    <div class="form-group">

                        <label>Skills</label>

                        <asp:ListBox
                            ID="lstSkills"
                            runat="server"
                            CssClass="skills-list"
                            SelectionMode="Multiple">

                            <asp:ListItem>C#</asp:ListItem>
                            <asp:ListItem>ASP.NET</asp:ListItem>
                            <asp:ListItem>SQL Server</asp:ListItem>
                            <asp:ListItem>JavaScript</asp:ListItem>

                        </asp:ListBox>

                        <asp:CustomValidator
                            ID="cvSkill"
                            runat="server"
                            ErrorMessage="Select at least one skill"
                            OnServerValidate="cvSkill_ServerValidate"
                            CssClass="validation"
                            Display="Dynamic">
                        </asp:CustomValidator>

                    </div>


                    <!-- DECLARATION -->

                    <div class="form-group full">

                        <div class="declaration">

                            <asp:CheckBox
                                ID="chkAccept"
                                runat="server"
                                Text="I agree that the information provided above is correct." />

                        </div>

                    </div>

                </div>


                <!-- BUTTONS -->

                <div class="button-section">

                    <asp:Button
                        ID="btnSubmit"
                        runat="server"
                        Text="Register Now"
                        CssClass="submit-btn"
                        OnClick="btnSubmit_Click" />

                    <asp:LinkButton
                        ID="lnkClear"
                        runat="server"
                        CssClass="clear-btn"
                        OnClick="lnkClear_Click">
                        Clear Form
                    </asp:LinkButton>

                </div>


                <!-- VALIDATION SUMMARY -->

                <asp:ValidationSummary
                    ID="ValidationSummary1"
                    runat="server"
                    HeaderText="Please correct the following errors:"
                    CssClass="validation-summary" />


                <!-- MESSAGE -->

                <asp:PlaceHolder
                    ID="phMessage"
                    runat="server">
                </asp:PlaceHolder>

            </div>

        </div>


        <!-- UNIVERSITY LINK -->

        <div class="university-link">

            <asp:HyperLink
                ID="hlUniversity"
                runat="server"
                NavigateUrl="https://www.marwadiuniversity.ac.in"
                Text="Visit Marwadi University"
                Target="_blank">
            </asp:HyperLink>

        </div>

    </div>


    <!-- FOOTER -->

    <div class="footer">

        © 2026 Marwadi University | Student Event Registration Portal

    </div>

</form>

</body>
</html>
