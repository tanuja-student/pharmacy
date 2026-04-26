<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="pharmacy2.Register" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Register</title>

    <!-- Google Font -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">

    <style>
        body {
            margin: 0;
            font-family: 'Poppins', sans-serif;
            background: url('Images/background.jpg') no-repeat center center fixed;
            background-size: cover;
        }

      body::before {
    content: "";
    position: fixed;
    inset: 0;
    background: rgba(0,0,0,0.55);
    z-index: -1;
}
        .box {
            width: 420px;
            margin: 40px auto;
            padding: 30px;
            background: rgba(255,255,255,0.95);
            border-radius: 16px;
            box-shadow: 0px 10px 30px rgba(0,0,0,0.3);
        }

        h2 {
            text-align: center;
            margin-bottom: 20px;
            color: #222;
        }

        .form-group {
            margin-bottom: 12px;
        }

        label {
            display: block;
            margin-bottom: 5px;
            font-weight: 500;
            color: #333;
        }

        .input {
            width: 100%;
            padding: 10px;
            border-radius: 8px;
            border: 1px solid #ccc;
            font-size: 14px;
            outline: none;
        }

        .input:focus {
            border-color: #4CAF50;
            box-shadow: 0 0 5px rgba(76,175,80,0.3);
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
            color: red;
            font-size: 12px;
        }

        a {
            display: block;
            text-align: center;
            margin-top: 10px;
            color: #333;
            text-decoration: none;
        }

        a:hover {
            color: #4CAF50;
        }
    </style>
</head>

<body>
<form id="form1" runat="server">

<div class="box">

    <h2>Create Account</h2>

    <!-- Full Name -->
    <div class="form-group">
        <label>Full Name</label>
        <asp:TextBox ID="txtName" runat="server" CssClass="input" />
        <asp:RequiredFieldValidator ControlToValidate="txtName" runat="server" ErrorMessage="*" CssClass="msg" />
    </div>

    <!-- Username -->
    <div class="form-group">
        <label>Username</label>
        <asp:TextBox ID="txtUsername" runat="server" CssClass="input" />
        <asp:RequiredFieldValidator ControlToValidate="txtUsername" runat="server" ErrorMessage="*" CssClass="msg" />
    </div>

    <!-- Email -->
    <div class="form-group">
        <label>Email</label>
        <asp:TextBox ID="txtEmail" runat="server" CssClass="input" />
        <asp:RequiredFieldValidator ControlToValidate="txtEmail" runat="server" ErrorMessage="*" CssClass="msg" />
    </div>

    <!-- Mobile -->
    <div class="form-group">
        <label>Mobile Number</label>
        <asp:TextBox ID="txtMobile" runat="server" CssClass="input" />
        <asp:RegularExpressionValidator ControlToValidate="txtMobile" runat="server"
            ErrorMessage="Invalid Mobile"
            ValidationExpression="^[0-9]{10}$"
            CssClass="msg" />
    </div>

    <!-- Address -->
    <div class="form-group">
        <label>Address</label>
        <asp:TextBox ID="txtAddress" runat="server" CssClass="input" TextMode="MultiLine" Rows="3" />
        <asp:RequiredFieldValidator ControlToValidate="txtAddress" runat="server" ErrorMessage="*" CssClass="msg" />
    </div>

    <!-- Gender -->
    <div class="form-group">
        <label>Gender</label>
        <asp:DropDownList ID="ddlGender" runat="server" CssClass="input">
            <asp:ListItem Text="Select Gender" Value="" />
            <asp:ListItem Text="Male" Value="Male" />
            <asp:ListItem Text="Female" Value="Female" />
        </asp:DropDownList>
        <asp:RequiredFieldValidator ControlToValidate="ddlGender" runat="server"
            InitialValue=""
            ErrorMessage="*" CssClass="msg" />
    </div>

    <!-- Password -->
    <div class="form-group">
        <label>Password</label>
        <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="input" />
        <asp:RegularExpressionValidator ControlToValidate="txtPassword" runat="server"
            ErrorMessage="Weak Password"
            ValidationExpression="^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&]).{8,}$"
            CssClass="msg" />
    </div>

    <asp:Button ID="btnRegister" runat="server" Text="Register"
        CssClass="btn" OnClick="btnRegister_Click" />

    <asp:Label ID="lblMsg" runat="server"></asp:Label>

    <a href="UserLogin.aspx">Already have an account? Login</a>

</div>

</form>
</body>
</html>