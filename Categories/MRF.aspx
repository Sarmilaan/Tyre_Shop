<%@ Page Language="C#" AutoEventWireup="true"MasterPageFile="~/Products/Product.master" CodeFile="MRF.aspx.cs" Inherits="Categories_MRF" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head1" Runat="Server">

    <style type="text/css">
        .auto-style11 {
            font-size: x-large;
        }
        
        .auto-style9 {
            text-align: center;
            height: 49px;
        }
        .auto-style13 {
            width: 1113px;
        }
        .auto-style14 {
            width: 1113px;
            text-align: center;
        }
    </style>
    

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" Runat="Server">
    <div class="text-center"><strong><span class="auto-style11">MRF</span></strong>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
</div>
    <div class="text-center align-content-center" style="height: 100%; margin: 0; display: flex; justify-content: center; align-items: center;">

    <asp:DataList ID="DataList1" runat="server" BackColor="White" BorderColor="#E7E7FF" BorderStyle="None" BorderWidth="1px" CellPadding="3" DataKeyField="productIdMrf" DataSourceID="SqlDataSource1" GridLines="Horizontal" Height="679px" RepeatColumns="3" RepeatDirection="Horizontal" Width="1193px" OnItemCommand="DataList1_ItemCommand">
        <AlternatingItemStyle BackColor="#F7F7F7" HorizontalAlign="Center" />
        <FooterStyle BackColor="#B5C7DE" ForeColor="#4A3C8C" />
        <HeaderStyle BackColor="#4A3C8C" Font-Bold="True" ForeColor="#F7F7F7" />
        <ItemStyle BackColor="#E7E7FF" ForeColor="#4A3C8C" />
        <ItemTemplate>
            <table class="w-100" border="1">
                <tr>
                    <td class="auto-style13">
                        <asp:HiddenField ID="hdfProductId" runat="server" Value='<%# Eval("productIdMrf") %>' />
                        <asp:HiddenField ID="hdfNetTTF" runat="server" Value='<%# Eval("netTTFMrf") %>' />
                    </td>
                </tr>
                <tr>
                    <td class="auto-style13">
                        <asp:Image ID="Image1" runat="server" Height="265px" ImageUrl='<%# Eval("imageMrf") %>' Width="291px" />
                    </td>
                </tr>
                <tr>
                    <td class="auto-style14"><strong>
                        <asp:Label ID="lblSizeDes" runat="server" Text='<%# Eval("sizeanddescriptionMrf") %>'></asp:Label>
                        </strong></td>
                </tr>
                <tr>
                    <td class="auto-style14"><strong>Price:</strong><asp:Label ID="lblGstNetTTF" runat="server" Text='<%# Eval("gstnetTTFMrf") %>'></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style14"><strong>Vehicle:</strong><asp:Label ID="lblVehicle" runat="server" Text='<%# Eval("vehicleMrf") %>'></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style14"><strong>Quantity:</strong><asp:TextBox ID="TextBox1" runat="server" TextMode="Number" Width="40px">1</asp:TextBox>
                    </td>
                </tr>
            </table>
            <asp:Button ID="btnAddToCart" runat="server" CommandName="AddToCart" CommandArgument='<%# Eval("productIdMrf") %>' BorderStyle="Inset" Font-Bold="True" Text="Add To Cart" />
            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
            <br />
            <br />
        </ItemTemplate>
        <SelectedItemStyle BackColor="#738A9C" Font-Bold="True" ForeColor="#F7F7F7" />
    </asp:DataList>
        <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" SelectCommand="SELECT [productIdMrf], [sizeanddescriptionMrf], [netTTFMrf], [gstnetTTFMrf], [vehicleMrf], [companyMrf], [imageMrf] FROM [Mrf] ORDER BY [productIdMrf]"></asp:SqlDataSource>
    </div>
    
</asp:Content>


