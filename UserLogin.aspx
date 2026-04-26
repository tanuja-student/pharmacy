<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="UserLogin.aspx.cs" Inherits="Pharmacy.Login" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Pharmacy Login System</title>

    <!-- GOOGLE FONT -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">

    <style>
        * {
            font-family: 'Poppins', sans-serif;
        }

        body {
            margin: 0;
            background: linear-gradient(to right, #e3f2fd, #ffffff);
        }

        .container {
            display: flex;
            height: 100vh;
        }

        .left {
            width: 50%;
            background: url('Images/pharmacy.jpg') no-repeat center;
            background-size: cover;
        }

        .right {
            width: 50%;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .box {
            width: 380px;
            padding: 30px;
            background: white;
            border-radius: 12px;
            box-shadow: 0 0 20px rgba(0,0,0,0.2);
        }

        h2 {
            text-align: center;
            color: #2c3e50;
            margin-bottom: 20px;
        }

        .form-group {
            margin-bottom: 12px;
        }

        .label {
            font-size: 13px;
            font-weight: 500;
            display: block;
            margin-bottom: 5px;
        }

        .input {
            width: 100%;
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 6px;
            outline: none;
        }

        .input:focus {
            border-color: #1976d2;
        }
  .btn {
    width: 100%;
    padding: 12px;
    background: linear-gradient(to right, #2196F3, #0d47a1);
    border: none;
    color: white;
    border-radius: 8px;
    font-weight: 600;
    cursor: pointer;
    font-size: 15px;
    margin-top: 10px;
}
       .btn:hover {
    transform: scale(1.02);
    background: linear-gradient(to right, #1e88e5, #1565c0);
}

        .msg {
            margin-top: 12px;
            text-align: center;
            font-size: 13px;
            font-weight: 500;
        }

        .register {
            margin-top: 12px;
            text-align: center;
            font-size: 13px;
        }

        .error {
            color: red;
            font-size: 11px;
        }
    </style>

</head>

<body>

<form runat="server">

<div class="container">

    <div class="left"></div>

    <div class="right">

        <div class="box">

            <h2>Pharmacy Login</h2>

            <!-- USERNAME -->
            <div class="form-group">
                <asp:Label Text="Username" runat="server" CssClass="label"></asp:Label>
                <asp:TextBox ID="txtUsername" runat="server" CssClass="input"></asp:TextBox>
                <asp:RequiredFieldValidator runat="server"
                    ControlToValidate="txtUsername"
                    ErrorMessage="Enter Username"
                    CssClass="error" />
            </div>

            <!-- PASSWORD -->
            <div class="form-group">
                <asp:Label Text="Password" runat="server" CssClass="label"></asp:Label>
                <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="input"></asp:TextBox>
                <asp:RequiredFieldValidator runat="server"
                    ControlToValidate="txtPassword"
                    ErrorMessage="Enter Password"
                    CssClass="error" />
            </div>

            <!-- ROLE -->
            <div class="form-group">
                <asp:Label Text="Select Role" runat="server" CssClass="label"></asp:Label>
                <asp:DropDownList ID="ddlRole" runat="server" CssClass="input"
                    AutoPostBack="true" OnSelectedIndexChanged="ddlRole_SelectedIndexChanged">

                    <asp:ListItem Text="Select Role" Value="" />
                    <asp:ListItem Text="Admin" Value="Admin" />
                    <asp:ListItem Text="User" Value="User" />

                </asp:DropDownList>

                <asp:RequiredFieldValidator runat="server"
                    ControlToValidate="ddlRole"
                    InitialValue=""
                    ErrorMessage="Select Role"
                    CssClass="error" />
            </div>

            <!-- SHOW PASSWORD -->
            <div class="form-group">
                <asp:CheckBox ID="chkShow" runat="server" Text=" Show Password"
                    AutoPostBack="true" OnCheckedChanged="chkShow_CheckedChanged" />
            </div>

            <!-- BUTTON -->
            <asp:Button ID="btnLogin" runat="server" Text="Login" CssClass="btn"
                OnClick="btnLogin_Click" />

            <!-- MESSAGE (CENTERED PROPERLY) -->
            <asp:Label ID="lblMsg" runat="server" CssClass="msg"></asp:Label>

            <!-- REGISTER -->
            <div id="divRegister" runat="server" class="register">
                Don't have an account?
                <a href="Register.aspx">Register</a>
            </div>

        </div>

    </div>

</div>

</form>

</body>
</html>