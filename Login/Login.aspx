<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Login.aspx.cs" Inherits="Login_Login" %>

<!DOCTYPE html>
<script runat="server">

    
</script>


<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Login</title>
    
    <style type="text/css">
        .auto-style18 {
            width: 88%;
        }
        .auto-style20 {
            width: 130px;
            text-align: center;
        }
        .auto-style22 {
            width: 157px;
            text-align: right;
        }
        .auto-style23 {
            height: 50px;
        }
        .auto-style24 {
            height: 50px;
            width: 376px;
            text-align: right;
            font-size: large;
        }
        .auto-style26 {
            width: 76%;
            height: 60px;
        }
        .auto-style27 {
            width: 59%;
            height: 106px;
        }
        .auto-style28 {
            width: 105%;
            height: 83px;
        }
        .auto-style30 {
            width: 486px;
            text-align: center;
        }
        .auto-style31 {
            width: 376px;
            text-align: right;
            font-size: large;
        }
       
        .auto-style32 {
            margin-left: 0px;
        }
        .auto-style33 {
            width: 92px;
        }
        .auto-style35 {
            padding-left: 50px;
            padding-right: 100px;
            margin-left: 450px;
            margin-right:100px;
            margin-top:150px;
            padding-top:20px;
            width: 300px;
            background-color:aliceblue;

        }
        .auto-style36 {
            width: 245px;
        }
        .bgimg{
            background-image:url("../Images/bgimg.png");
            background-size:cover;
            
        }
        .auto-style37 {
            width: 79px;
        }
        .auto-style38 {
            width: 486px;
            text-align: right;
            height: 32px;
        }
        .auto-style39 {
            height: 32px;
        }
        .auto-style40 {
            font-size: medium;
        }
    </style>

</head>
<body style="height: 257px; height: 100%; margin-top: 50px; padding-top=150px;  justify-content: center; align-items: center;" class="bgimg" >

    <form id="form1" runat="server" class="auto-style35" >
        <table class="auto-style18">
            <tr>
                <td class="auto-style36">&nbsp;</td>
                <td class="auto-style22">
                    <strong>Role:</strong></td>
                <td class="auto-style33">
                    <asp:DropDownList ID="ddlRole" runat="server" Height="24px" Width="128px">
                        <asp:ListItem Selected="True">Select</asp:ListItem>
                        <asp:ListItem Value="User">User</asp:ListItem>
                        <asp:ListItem Value="Admin">Admin</asp:ListItem>
                    </asp:DropDownList>
                </td>
                <td>&nbsp;</td>
            </tr>
        </table>
        <asp:Label ID="lblErrorMessage" runat="server"></asp:Label>
        <br />
        <table class="auto-style27">
            <tr>
                <td class="auto-style24"><strong>Registered</strong> <strong>Email</strong>:</td>
                <td class="auto-style23">
                    <asp:TextBox ID="txtEmail" runat="server" Height="25px" Width="239px" CssClass="auto-style32" BorderStyle="Solid" TextMode="Email" ToolTip="Email used during registration"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="auto-style31"><strong>Password</strong>:</td>
                <td>
                    <asp:TextBox ID="txtPassword" runat="server" Height="28px" Width="241px" BorderStyle="Solid" TextMode="Password"></asp:TextBox>
                </td>
            </tr>
        </table>
        <table class="auto-style28">
            <tr>
                <td class="auto-style37">&nbsp;</td>
                <td class="auto-style20">
                    <asp:Button ID="btnLogin" runat="server" BackColor="#CCCCFF" Font-Bold="True" Font-Size="Medium" Text="LOGIN" Width="127px" OnClick="btnLogin_Click" />
                    </td>
                <td>&nbsp;</td>
            </tr>
        </table>
        <table class="auto-style26">
            <tr>
                <td class="auto-style38">
                    <br />
                    <span class="auto-style40">New User?</span><br />
                    <br />
                </td>
                <td class="auto-style39">
                    <asp:LinkButton ID="btnSignLink" runat="server" backcolor="#ccccff"><a href="../Signin/Signin.aspx">SignUp</a></asp:LinkButton>
                   
                </td>
            </tr>
        </table>
        <table>
            <tr><td class="auto-style30">&nbsp;&nbsp;&nbsp; <a href="../Homepage/Homepage.aspx" style="font-size: medium; color: #000000; font-weight: bold"><&lt;Back</a></td></tr></table>
    &nbsp;
    </form>
 </body>
</html>

  
     
    
    
      
