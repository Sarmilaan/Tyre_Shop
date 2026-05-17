<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/Admin/AdminMasterPage.master" CodeFile="ProductDisp.aspx.cs" Inherits="Admin_ProductDisp" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">

    <title>Products</title>

    <style type="text/css">
        .auto-style7 {
            font-size: large;
        }
    </style>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    
    <div>
       <div class="card">
        <div class="card-body">
            <h3 class="card-title">&nbsp;Apollo Products</h3>
            <%--  Add more columns as needed --%>
            <asp:GridView ID="gvProducts" runat="server" AutoGenerateColumns="False" CssClass="table table-striped" BackColor="White" BorderColor="#999999" BorderStyle="Solid" BorderWidth="1px" CellPadding="3" DataKeyNames="productIdApollo" DataSourceID="SqlDataSource1" ForeColor="Black" GridLines="Vertical" Height="203px" Width="648px">
                <AlternatingRowStyle BackColor="#CCCCCC" />
                <Columns>
                    <%--  Add more columns as needed --%>
                    <asp:BoundField DataField="productIdApollo" HeaderText="productIdApollo" SortExpression="productIdApollo" ReadOnly="True" />
                    <asp:BoundField DataField="sizeanddescriptionApollo" HeaderText="sizeanddescriptionApollo" SortExpression="sizeanddescriptionApollo" />
                    <asp:BoundField DataField="netTTFApollo" HeaderText="netTTFApollo" SortExpression="netTTFApollo" />
                    <asp:BoundField DataField="gstnetTTFApollo" HeaderText="gstnetTTFApollo" SortExpression="gstnetTTFApollo" />
                    <asp:BoundField DataField="vehicleApollo" HeaderText="vehicleApollo" SortExpression="vehicleApollo" />
                    <asp:BoundField DataField="companyApollo" HeaderText="companyApollo" SortExpression="companyApollo" />
                    <asp:BoundField DataField="imageApollo" HeaderText="imageApollo" SortExpression="imageApollo" />
                </Columns>
                <FooterStyle BackColor="#CCCCCC" />
                <HeaderStyle BackColor="Black" Font-Bold="True" ForeColor="White" />
                <PagerStyle BackColor="#999999" ForeColor="Black" HorizontalAlign="Center" />
                <SelectedRowStyle BackColor="#000099" Font-Bold="True" ForeColor="White" />
                <SortedAscendingCellStyle BackColor="#F1F1F1" />
                <SortedAscendingHeaderStyle BackColor="#808080" />
                <SortedDescendingCellStyle BackColor="#CAC9C9" />
                <SortedDescendingHeaderStyle BackColor="#383838" />
            </asp:GridView>
            <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" SelectCommand="SELECT [productIdApollo], [sizeanddescriptionApollo], [netTTFApollo], [gstnetTTFApollo], [vehicleApollo], [companyApollo], [imageApollo] FROM [Apollo] ORDER BY [productIdApollo]"></asp:SqlDataSource>
            <br />
            <hr />
            <br />
            <strong><span class="auto-style7">MRF Products</span><br /><br />
            </strong>
            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" BackColor="White" BorderColor="#999999" BorderStyle="Solid" BorderWidth="1px" CellPadding="3" DataKeyNames="productIdMrf" DataSourceID="SqlDataSource2" ForeColor="Black" GridLines="Vertical" Height="201px" Width="1008px">
                <AlternatingRowStyle BackColor="#CCCCCC" />
                <Columns>
                    <asp:BoundField DataField="productIdMrf" HeaderText="productIdMrf" ReadOnly="True" SortExpression="productIdMrf" />
                    <asp:BoundField DataField="sizeanddescriptionMrf" HeaderText="sizeanddescriptionMrf" SortExpression="sizeanddescriptionMrf" />
                    <asp:BoundField DataField="netTTFMrf" HeaderText="netTTFMrf" SortExpression="netTTFMrf" />
                    <asp:BoundField DataField="gstnetTTFMrf" HeaderText="gstnetTTFMrf" SortExpression="gstnetTTFMrf" />
                    <asp:BoundField DataField="vehicleMrf" HeaderText="vehicleMrf" SortExpression="vehicleMrf" />
                    <asp:BoundField DataField="companyMrf" HeaderText="companyMrf" SortExpression="companyMrf" />
                    <asp:BoundField DataField="imageMrf" HeaderText="imageMrf" SortExpression="imageMrf" />
                </Columns>
                <FooterStyle BackColor="#CCCCCC" />
                <HeaderStyle BackColor="Black" Font-Bold="True" ForeColor="White" />
                <PagerStyle BackColor="#999999" ForeColor="Black" HorizontalAlign="Center" />
                <SelectedRowStyle BackColor="#000099" Font-Bold="True" ForeColor="White" />
                <SortedAscendingCellStyle BackColor="#F1F1F1" />
                <SortedAscendingHeaderStyle BackColor="#808080" />
                <SortedDescendingCellStyle BackColor="#CAC9C9" />
                <SortedDescendingHeaderStyle BackColor="#383838" />
            </asp:GridView>
            <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" SelectCommand="SELECT [productIdMrf], [sizeanddescriptionMrf], [netTTFMrf], [gstnetTTFMrf], [vehicleMrf], [companyMrf], [imageMrf] FROM [Mrf] ORDER BY [productIdMrf]"></asp:SqlDataSource>
            <br />
        </div>
    </div>
    </div>
    
</asp:Content>




