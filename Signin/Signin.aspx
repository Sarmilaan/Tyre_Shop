<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Signin.aspx.cs" Inherits="Login" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Signin</title>
    <style>
       
        .pad{
            padding-left: 200px;
            padding-right: 200px;
            margin-left: 300px;
            margin-right:68px;
            margin-top:100px;
            padding-top:20px;
            padding-bottom:10px;
            width: 300px;
        }
       
        .auto-style3 {
            width: 100%;
            height: 319px;
        }
        .auto-style4 {
            width: 581px;
        }
        .auto-style5 {
            width: 218px;
        }
        .auto-style6 {
            width: 208px;
            text-align: right;
        }
        .auto-style7 {
            width: 100%;
            margin-top: 0px;
        }
        .auto-style9 {
            width: 589px;
            text-align: right;
        }
        .auto-style10 {
            width: 124px;
        }
        .auto-style12 {
            width: 208px;
            text-align: right;
            font-size: large;
        }
        .no-resize{resize:none}
        .auto-style13 {
            margin-left: 48px;
        }
        .auto-style14 {
            width: 581px;
            height: 48px;
        }
        .auto-style15 {
            width: 208px;
            text-align: right;
            font-size: large;
            height: 48px;
        }
        .auto-style16 {
            width: 218px;
            height: 48px;
        }
        .auto-style17 {
            height: 48px;
        }
        .auto-style18 {
            border-style: solid;
            border-color: inherit;
            border-width: medium;
            margin-left: 400px;
            margin-right: 68px;
            margin-top: 77px;
            width: 338px;
            height: 459px;
            background-color:aliceblue;
            padding-left:100px;
            padding-right:150px;
            padding-top: 10px;
            padding-bottom: 10px;
        }
            .bgimg{
            background-image:url("../Images/bgimg.png");
            background-size:cover;
        }
        .auto-style19 {
            width: 469%;
        }
        .auto-style20 {
            width: 581px;
            height: 23px;
        }
        .auto-style21 {
            width: 208px;
            text-align: right;
            font-size: large;
            height: 23px;
        }
        .auto-style22 {
            width: 218px;
            height: 23px;
        }
        .auto-style23 {
            height: 23px;
        }
        .auto-style24 {
            width: 574px;
        }
        </style>
</head>
<body class="bgimg" style="height: 100%; margin: 0;  justify-content: center; align-items: center;">
  
    <form id="form1" runat="server" class="auto-style18">
        <table class="auto-style3">
            <tr>
                <td class="auto-style4">&nbsp;</td>
                <td class="auto-style12"><strong>Name:</strong></td>
                <td class="auto-style5">
                    <asp:TextBox ID="txtName" runat="server" BorderColor="Black" BorderStyle="Solid" Height="27px" Width="209px"></asp:TextBox>
                </td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td class="auto-style4">&nbsp;</td>
                <td class="auto-style12"><strong>Address:</strong></td>
                <td class="auto-style5">
                    <asp:TextBox ID="txtAddress" runat="server" BorderColor="Black" BorderStyle="Solid" EnableTheming="True" Height="27px" CssClass="no-resize" Width="209px"></asp:TextBox>
                </td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td class="auto-style4">&nbsp;</td>
                <td class="auto-style12"><strong>Pincode:</strong></td>
                <td class="auto-style5">
                    <asp:TextBox ID="txtPincode" runat="server" BorderColor="Black" BorderStyle="Solid" Height="27px" TextMode="Number" Width="209px"></asp:TextBox>
                </td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td class="auto-style4">&nbsp;</td>
                <td class="auto-style12"><strong>Mobile No.:</strong></td>
                <td class="auto-style5">
                    <asp:TextBox ID="txtMobNum" runat="server" BorderColor="Black" BorderStyle="Solid" Height="27px" TextMode="Number" Width="209px"></asp:TextBox>
                </td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td class="auto-style20"></td>
                <td class="auto-style21"><strong>Email:</strong></td>
                <td class="auto-style22">
                    <asp:TextBox ID="txtEmail" runat="server" BorderColor="Black" BorderStyle="Solid" Height="27px" TextMode="Email" Width="209px"></asp:TextBox>
                </td>
                <td class="auto-style23"></td>
            </tr>
            <tr>
                <td class="auto-style14"></td>
                <td class="auto-style15"><strong>Adhaar No.:</strong></td>
                <td class="auto-style16">
                    <asp:TextBox ID="txtAdhaar" runat="server" BorderColor="Black" BorderStyle="Solid" Height="27px" TextMode="Number" Width="209px"></asp:TextBox>
                </td>
                <td class="auto-style17"></td>
            </tr>
            <tr>
                <td class="auto-style4">&nbsp;</td>
                <td class="auto-style6"><strong>GST:</strong></td>
                <td class="auto-style5">
                    <asp:TextBox ID="txtGst" runat="server" BorderColor="Black" BorderStyle="Solid" Height="27px" TextMode="Number" Width="209px"></asp:TextBox>
                </td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td class="auto-style4">&nbsp;</td>
                <td class="auto-style6"><strong>Password:</strong></td>
                <td class="auto-style5">
                    <asp:TextBox ID="txtPassword" runat="server" BorderColor="Black" BorderStyle="Solid" Height="27px" Width="209px" TextMode="Password"></asp:TextBox>
                </td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td class="auto-style4">&nbsp;</td>
                <td class="auto-style6"><strong>Confirm Password:</strong></td>
                <td class="auto-style5">
                    <asp:TextBox ID="txtConfrimPassword" runat="server" BorderColor="Black" BorderStyle="Solid" Height="27px" Width="209px" TextMode="Password"></asp:TextBox>
                </td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td class="auto-style4">
                    <table class="auto-style19">
                        <tr>
                            <td>&nbsp;</td>
                            <td class="auto-style24">
                                <asp:Label ID="lblError" runat="server" Font-Bold="True" Font-Size="Smaller"></asp:Label>
                                <asp:HiddenField ID="HiddenField1" runat="server" />
&nbsp;</td>
                        </tr>
                    </table>
                </td>
            </tr>
        </table>
        <table class="auto-style7">
            <tr>
                <td class="auto-style9" style="font-size: medium">
                    <asp:Button ID="btnSignin" runat="server" BackColor="#CCCCFF" BorderStyle="Solid" Font-Bold="True" Font-Size="Medium" Height="36px" Text="Sign In" Width="168px" CssClass="auto-style13" OnClick="btnSignin_Click" />
                    <br />
                    <br />
                    <a href="../Login/Login.aspx" style="font-size: medium; font-weight: bold; color: #000000"><&lt;Back</a>&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                </td>
                <td class="auto-style10">
                    &nbsp;</td>
                <td>&nbsp;</td>
            </tr>
        </table>
    </form>
  
</body>
</html>
