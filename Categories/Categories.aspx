<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/MasterPage1.master" CodeFile="Categories.aspx.cs" Inherits="Categories_Categories" %>


<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">

    <style type="text/css">
        .auto-style16 {
            width: 94%;
            height: 100%;
        }
        .auto-style17 {
            height: 562px;
            text-align: left;
        }
        .auto-style18 {
            height: 562px;
            text-align: right;
            width: 514px;
        }
        .auto-style19 {
            width: 351px;
        }
    </style>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
     <div style="text-align:center;">
               <h1>Categories</h1><hr/>
               <h4>Choose Tyre Company</h4><hr />
           </div>
            <div style="background-image: none; margin:0; justify-content: center; align-items: center;" >
                <table class="auto-style16" style="margin: 0; justify-content: center; align-items: center; " >
                    <tr>
                        <td class="auto-style18">
                            <a href="Apollo.aspx">
                            <asp:ImageButton ID="ImageButton1" runat="server"  Height="321px" ImageUrl="~/Images/CategoryIcon/apollotyreslogo.png" Width="372px" PostBackUrl="~/Categories/Apollo.aspx" /></a>
                        </td>
                        <td class="auto-style19"></td>
                        <td class="auto-style17">
                            <a href="MRF.aspx">
                            <asp:ImageButton ID="ImageButton2" runat="server" Height="321px" ImageUrl="~/Images/CategoryIcon/MRFTyreslogo.png" Width="372px" PostBackUrl="~/Categories/MRF.aspx" /></a>
                        </td>
                    </tr>
                </table>
                
            </div>
</asp:Content>

