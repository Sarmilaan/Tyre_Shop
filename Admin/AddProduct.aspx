<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/Admin/AdminMasterPage.master" CodeFile="AddProduct.aspx.cs" Inherits="Admin_AddProduct" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <style type="text/css">
        .auto-style10 {
            width: 451px;
            height: 438px;
        }
        .auto-style17 {
            width: 190px;
            height: 37px;
        }
        .auto-style18 {
            height: 37px;
        }
        .auto-style21 {
            width: 297px;
            height: 48px;
        }
        .auto-style22 {
            height: 31px;
            text-align: center;
        }
        .auto-style23 {
            width: 190px;
            height: 19px;
        }
        .auto-style24 {
            height: 19px;
        }
        .auto-style25 {
            color:black;
        }
        .auto-style26 {
            width: 562px;
            height: 11px;
        }
        .auto-style27 {
            width: 190px;
            height: 50px;
        }
        .auto-style28 {
            height: 50px;
        }
        .auto-style29 {
            width: 190px;
            height: 23px;
        }
        .auto-style30 {
            height: 23px;
        }
        .auto-style31 {
            width: 190px;
            height: 33px;
        }
        .auto-style32 {
            height: 33px;
        }
        .auto-style33 {
            width: 190px;
            height: 4px;
        }
        .auto-style34 {
            height: 4px;
        }
        .auto-style35 {
            width: 190px;
            height: 31px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div class="card">
        <div class="card-body">
        <h3 class="auto-style25"> Add Products</h3>
        
        <table class="auto-style26" border="0" >
            <tr>
                <td class="auto-style24">
             <asp:Label ID="lblErrorMsg" runat="server"></asp:Label>
                </td>
            </tr>
        </table>
        
        <table class="auto-style10" border="0" >
            <tr>
                <td class="auto-style23"><strong>Product Id:</strong></td>
                <td class="auto-style24">
                    <asp:TextBox ID="txtProductId" runat="server" BorderColor="Black" BorderStyle="Solid" BorderWidth="2px" Font-Bold="False" Height="28px" Width="282px" TextMode="Number"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="auto-style27"><strong>Size and Description:</strong></td>
                <td class="auto-style28">
                    <asp:TextBox ID="txtSizeDescription" runat="server" BorderColor="Black" BorderStyle="Solid" BorderWidth="2px" Font-Bold="False" Height="28px" Width="282px"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="auto-style29"><strong>NetTTF:</strong></td>
                <td class="auto-style30">
                    <asp:TextBox ID="txtNetTTF" runat="server" BorderColor="Black" BorderStyle="Solid" BorderWidth="2px" Font-Bold="False" Height="28px" Width="282px" TextMode="Number"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="auto-style17"><strong>GSTNetTTF:</strong></td>
                <td class="auto-style18">
                    <asp:TextBox ID="txtGstTTF" runat="server" BorderColor="Black" BorderStyle="Solid" BorderWidth="2px" Font-Bold="False" Height="28px" Width="281px" TextMode="Number"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="auto-style31"><strong>Vehicle:</strong></td>
                <td class="auto-style32">
                    <asp:TextBox ID="txtVehicle" runat="server" BorderColor="Black" BorderStyle="Solid" BorderWidth="2px" Font-Bold="False" Height="28px" Width="280px"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="auto-style33"><strong>Company:</strong></td>
                <td class="auto-style34">
                    <asp:DropDownList ID="ddlCompany" runat="server" Height="29px" Width="133px" DataSourceID="SqlDataSource1" DataTextField="Apollo" DataValueField="MRF">
                        <asp:ListItem>Select</asp:ListItem>
                        <asp:ListItem>Apollo</asp:ListItem>
                        <asp:ListItem>Mrf</asp:ListItem>
                    </asp:DropDownList>
                    <asp:SqlDataSource ID="SqlDataSource1" runat="server"></asp:SqlDataSource>
                </td>
            </tr>
            <tr>
                <td class="auto-style35"><strong>Image:</strong></td>
                <td class="auto-style22">
                    <asp:FileUpload ID="FileUpload1" runat="server" Height="26px" ToolTip="Select Image File" Width="259px" />

                </td>
            </tr>
        </table>
        <table class="auto-style21">
            <tr>
                <td class="auto-style6">&nbsp;</td>
                <td class="auto-style5">
                    <asp:Button ID="btnAddProduct" runat="server" Height="43px" Text="Add Product" Width="139px" BackColor="#CCFF99" BorderStyle="Solid" BorderWidth="5px" Font-Bold="True" OnClick="btnAddProduct_Click" />
                    <br />
                    <br />
                    <asp:Button ID="btnDelete" runat="server" BackColor="#CCFF99" BorderStyle="Solid" BorderWidth="5px" Font-Bold="True" Height="42px" OnClick="Button1_Click" Text="Delete" Width="135px" />
                </td>
                <td>&nbsp;</td>
            </tr>
        </table>
       </div> </div>
        </asp:Content>


