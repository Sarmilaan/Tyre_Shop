<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/Products/Product.master" CodeFile="Apollo.aspx.cs" Inherits="Categories_Apollo" %>



<asp:Content ID="Content1" ContentPlaceHolderID="head1" Runat="Server">

    <style type="text/css">
        .auto-style9 {
            text-align: center;
            height: 49px;
        }
        .auto-style12 {
            font-weight: bold;
        }
        .auto-style13 {
            font-size: xx-large;
        }
        .auto-style14 {
            height: 49px;
            text-align: center;
            width: 242px;
        }
        .auto-style15 {
            width: 242px;
        }
        .auto-style16 {
            text-align: center;
            width: 242px;
        }
    </style>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" Runat="Server">
    <div class="text-center"><strong><span class="auto-style13">Apollo</span></strong>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
</div>
    <div class="text-center align-content-center" style="height: 100%; margin: 0; display: flex; justify-content: center; align-items: center;">

    <asp:DataList ID="DataList1" runat="server" BackColor="White" BorderColor="#E7E7FF" BorderStyle="None" BorderWidth="1px" CellPadding="3" DataKeyField="productIdApollo" DataSourceID="SqlDataSource1" GridLines="Horizontal" Height="679px" RepeatColumns="3" RepeatDirection="Horizontal" Width="1193px" OnItemCommand="DataList1_ItemCommand">
        <AlternatingItemStyle BackColor="#F7F7F7" HorizontalAlign="Center" />
        <FooterStyle BackColor="#B5C7DE" ForeColor="#4A3C8C" />
        <HeaderStyle BackColor="#4A3C8C" Font-Bold="True" ForeColor="#F7F7F7" />
        <ItemStyle BackColor="#E7E7FF" ForeColor="#4A3C8C" />
        <ItemTemplate>
            <table border="1" class="auto-style12 align-content-center mx-auto" style="margin: 0 auto; text-align: center;">
                <tr>
                    <td class="auto-style15">
                        <asp:HiddenField ID="hdfProductId" runat="server" Value='<%# Eval("productIdApollo") %>' />
                        <asp:HiddenField ID="hdfNetTTF" runat="server" Value='<%# Eval("netTTFApollo") %>' />
                    </td>
                </tr>
                <tr>
                    <td class="auto-style16">
                        <asp:Image ID="Image1" runat="server" ImageUrl='<%# Eval("imageApollo") %>' Height="246px" Width="240px" />
                    </td>
                </tr>
                <tr>
                    <td class="auto-style16">
                        <asp:Label ID="lblSizeDes" runat="server" Text='<%# Eval("sizeanddescriptionApollo") %>'></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style16">Price:<asp:Label ID="lblGstNetTTF" runat="server" Text='<%# Eval("gstnetTTFApollo") %>' Font-Bold="False"></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style16">Vehicle:<asp:Label ID="lblVehicle" runat="server" Text='<%# Eval("vehicleApollo") %>' Font-Bold="False"></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style16">Quantity:<asp:TextBox ID="TextBox1" runat="server" TextMode="Number" Width="58px">1</asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style14">
                        <asp:Button ID="btnAddtoCart" runat="server" CommandName="AddToCart" CommandArgument='<%# Eval("productIdApollo") %>'  OnCommand="cmdAddToCart" BorderStyle="Ridge" Font-Bold="True" Font-Size="Medium" Height="30px" Text="Add To Cart" Width="160px" />
                    </td>
                </tr>
            </table>
            <br />
            <br />
        </ItemTemplate>
        <SelectedItemStyle BackColor="#738A9C" Font-Bold="True" ForeColor="#F7F7F7" />
    </asp:DataList>
    </div>
    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" SelectCommand="SELECT [sizeanddescriptionApollo], [netTTFApollo], [gstnetTTFApollo], [vehicleApollo], [companyApollo], [imageApollo], [productIdApollo] FROM [Apollo] ORDER BY [productIdApollo]" OnSelecting="SqlDataSource1_Selecting"></asp:SqlDataSource>

</asp:Content>

