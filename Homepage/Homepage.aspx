<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/MasterPage1.master" CodeFile="Homepage.aspx.cs" Inherits="Homepage" %>


<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
        .auto-style7 {
            width: 1306px;
            text-align: center;
            height: 419px;
        }
        .auto-style8 {
            height: 419px;
            width: 1550px;
            text-align: center;
        }
        .auto-style9 {
            text-align: center;
            width: 1550px;
        }
        .auto-style10 {
            height: 419px;
            width: 1205px;
            text-align: center;
        }
        .auto-style11 {
            text-align: center;
            width: 1205px;
        font-size: x-large;
    }
        .auto-style12 {
            width: 1345px;
            height: 551px;
        }
    .auto-style13 {
        font-size: medium;
    }
    .auto-style14 {
        font-size: large;
    }
    .auto-style15 {
        font-size: x-large;
    }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="container mt-5" >
    <div class="jumbotron">
        <h1 class="display-4">Welcome to Sharmila Enterprises</h1>
        <p class="lead">You Can Find Tyre Of Your Choice!</p>
        <hr />
        <p>Feel free to explore and find more Tyres of your Choice.</p>
        </div>
    <div>
       <h4>Here you can buy any type of car,tractor,truck,etc tyres of best companies such as MRF and APOLLO.</h4>
    </div>
</div>
    <div class="align-content-center" >
        <table class="auto-style12" style="margin: 0 auto; text-align: center;">
            <tr>
                <td class="auto-style8">
                    <asp:ImageButton ID="ImageButton2" runat="server" Height="356px" ImageUrl="~/Images/SlideImages/XT7-Apollo.png" Width="251px" />
                </td>
                <td class="auto-style10">
                    <asp:ImageButton ID="ImageButton5" runat="server" Height="402px" ImageUrl="~/Images/SlideImages/ApolloAmarGold.png" Width="413px" />
                </td>
                <td class="auto-style7">
                    <asp:ImageButton ID="ImageButton6" runat="server" Height="371px" ImageUrl="~/Images/SlideImages/XTGold.png" Width="281px" CssClass="auto-style13" />
                </td>
            </tr>
            <tr>
                <td class="auto-style9"><strong><span class="auto-style15">APOLLO 8.25-20</span><span class="auto-style14"><br class="auto-style15" />
                    </span><span class="auto-style15">16PR XT7</span><span class="auto-style14"><br />
                    </span></strong></td>
                <td class="auto-style11"><strong><span class="auto-style15">APOLLO 8.25-20<br />
                    16PR AMAR GOLD<br />
                    </span></strong></td>
                <td class="text-center"><strong><span class="auto-style15">APOLLO 10.00-20</span><br class="auto-style15"  />
                    <span class="auto-style15">&nbsp;16PR XMR<br />
                    </span></strong></td>
            </tr>
        </table>
        <br />
        </div>
</asp:Content>




