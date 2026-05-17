<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/MasterPage1.master" CodeFile="Cart.aspx.cs" Inherits="AddtoCart_Cart" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
        .auto-style5 {
            font-size: large;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
     <div class="text-right">
        <asp:Button ID="btnBill" runat="server" OnClick="btnCart_Click" Text="Generate bill" BorderStyle="Solid" Font-Bold="True" Font-Names="Arial Black" Height="53px" Width="167px" />
         <br />
    </div>
       <div class="text-center align-content-center">

    <p>
        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CellPadding="3" GridLines="Vertical" Height="589px" Width="1364px" OnRowDeleting="GridView1_RowDeleting" DataSourceID="SqlDataSource1" DataKeyNames="ProductId" BackColor="White" BorderColor="#999999" BorderStyle="Solid" BorderWidth="1px" OnRowCommand="GridView1_RowCommand" ForeColor="Black" OnSelectedIndexChanged="GridView1_SelectedIndexChanged1">
            <AlternatingRowStyle BackColor="#CCCCCC" />
            <Columns>
                
               <asp:BoundField DataField="ProductId" HeaderText="ProductId" ReadOnly="True" SortExpression="ProductId">
                </asp:BoundField>
                <asp:BoundField DataField="SizeDescription" HeaderText="SizeDescription" SortExpression="SizeDescription">
                </asp:BoundField>
                 <asp:BoundField DataField="Quantity" HeaderText="Quantity" SortExpression="Quantity">
                </asp:BoundField>
                <asp:BoundField DataField="NetTTF" HeaderText="NetTTF" SortExpression="NetTTF">
                </asp:BoundField>
                <asp:BoundField DataField="GstTTF" HeaderText="GstTTF" SortExpression="GstTTF">
                </asp:BoundField>
                  <asp:BoundField DataField="Company" HeaderText="Company" SortExpression="Company" />
                <asp:ImageField DataImageUrlField="Image" HeaderText="Image" ControlStyle-Height="100" ControlStyle-Width="100" >
<ControlStyle Height="100px" Width="100px"></ControlStyle>
                </asp:ImageField>
                <asp:ButtonField CommandName="btnDelete" Text="Delete" />
            </Columns>
            <FooterStyle BackColor="#CCCCCC" />
            <HeaderStyle BackColor="Black" Font-Bold="True" ForeColor="White" Height="50px" />
            <PagerStyle BackColor="#999999" ForeColor="Black" HorizontalAlign="Center" />
            <SelectedRowStyle BackColor="#000099" Font-Bold="True" ForeColor="White" />
            <SortedAscendingCellStyle BackColor="#F1F1F1" />
            <SortedAscendingHeaderStyle BackColor="#808080" />
            <SortedDescendingCellStyle BackColor="#CAC9C9" />
            <SortedDescendingHeaderStyle BackColor="#383838" />
        </asp:GridView>
        <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" SelectCommand="SELECT [ProductId], [SizeDescription], [Quantity], [NetTTF], [GstTTF], [Company], [Image] FROM [cart] ORDER BY [ProductId]"></asp:SqlDataSource>
    </p>
   
       </div>
    <div>
           
            <!-- Display total price -->
            <p><strong><span class="auto-style5">Total Price:</span></strong> <asp:Label ID="lblTotalPrice" runat="server"></asp:Label></p>
        </div>
</asp:Content>


