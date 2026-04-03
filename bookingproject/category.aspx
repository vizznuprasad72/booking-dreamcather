<%@ Page Title="" Language="C#" MasterPageFile="~/admin.Master" AutoEventWireup="true" CodeBehind="category.aspx.cs" Inherits="bookingproject.category" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style1 {
            width: 100%;
        }
        .auto-style2 {
            width: 506px;
        }
        .auto-style3 {
            width: 506px;
            height: 26px;
        }
        .auto-style4 {
            height: 26px;
        }
        .auto-style5 {
            width: 506px;
            height: 29px;
        }
        .auto-style6 {
            height: 29px;
        }
        .auto-style7 {
            width: 506px;
            height: 35px;
        }
        .auto-style8 {
            height: 35px;
        }
        .validation-error {
            color: red;
            font-size: 12px;
            margin-top: 2px;
        }
        .auto-style9 {
            width: 506px;
            height: 138px;
        }
        .auto-style10 {
            height: 138px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <form id="form1" runat="server" onsubmit="return validateForm();">
        <table class="auto-style1">
            <tr>
                <td class="auto-style2">&nbsp;</td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td class="auto-style9"></td>
                <td class="auto-style10"></td>
            </tr>
            <tr>
                <td class="auto-style7">cname</td>
                <td class="auto-style8">
                    <asp:TextBox ID="txtcname" runat="server" ValidationGroup="a1"></asp:TextBox>
                    <div id="cnameError" class="validation-error">
                        <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ControlToValidate="txtcname" ErrorMessage="enter alphabets only" ValidationExpression="[A-Za-z\s]"></asp:RegularExpressionValidator>
                    </div>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtcname" ErrorMessage="category name required" ValidationGroup="a1"></asp:RequiredFieldValidator>
                </td>
            </tr>
            <tr>
                <td class="auto-style2">&nbsp;</td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td class="auto-style5">cimage</td>
                <td class="auto-style6">
                    <asp:FileUpload ID="FileUpload1" runat="server" />
                    &nbsp;<asp:Image ID="Image3" runat="server" Width="109px" />
                    
                </td>
            </tr>
            <tr>
                <td class="auto-style2">&nbsp;</td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td class="auto-style3">&nbsp;</td>
                <td class="auto-style4">&nbsp;</td>
            </tr>
            <tr>
                <td class="auto-style2">
                    <asp:Button ID="btninsert" runat="server" OnClick="btn_insert_Click" Text="insert" ValidationGroup="a1" />
                    <asp:Repeater ID="Repeater1" runat="server" OnItemCommand="Repeater1_ItemCommand">
                        <HeaderTemplate>
                            <table border="1" id="example" class="table table-striped table-fixed table-dark">
                                <thead>
                                    <tr>
                                        <th>Category Name</th>
                                        <th>Image</th>
                                        <th>Action</th>
                                        <th>Action</th>
                                    </tr>
                                </thead>
                                <tbody>
                        </HeaderTemplate>
                        <ItemTemplate>
                            <tr>
                                <td><%# Eval("cname") %></td>
                                <td>
                                    <asp:Image ID="Image2" runat="server" Height="70px" ImageUrl='<%# "data:image/png;base64," + Convert.ToBase64String((byte[])Eval("cimage"), 0, ((byte[])Eval("cimage")).Length) %>' Width="124px" />
                                </td>
                                <td>
                                    <asp:Button ID="btn_edit" OnClick="btn_edit_Click" CommandName='<%# Eval("cid") %>' runat="server" Text="Edit" />
                                </td>
                                <td>
                                    <asp:Button ID="btn_delete" OnClick="btn_delete_Click" CommandName='<%# Eval("cid") %>' runat="server" Text="Delete" />
                                </td>
                            </tr>
                        </ItemTemplate>
                        <FooterTemplate>
                                </tbody>
                            </table>
                        </FooterTemplate>
                    </asp:Repeater>
                </td>
                <td>&nbsp;</td>
            </tr>
        </table>
    </form>

    <script src="datatable/js/code.jquery.com_jquery-3.7.0.js"></script>
    <script src="datatable/js/cdn.datatables.net_1.13.6_js_jquery.dataTables.min.js"></script>
    <script src="datatable/js/cdn.datatables.net_buttons_2.4.1_js_dataTables.buttons.min.js"></script>
    <script src="datatable/js/cdnjs.cloudflare.com_ajax_libs_jszip_3.10.1_jszip.min.js"></script>
    <script src="datatable/js/cdnjs.cloudflare.com_ajax_libs_pdfmake_0.1.53_pdfmake.min.js"></script>
    <script src="datatable/js/cdnjs.cloudflare.com_ajax_libs_pdfmake_0.1.53_vfs_fonts.js"></script>
    <script src="datatable/js/cdn.datatables.net_buttons_2.4.1_js_buttons.html5.min.js"></script>
    <script src="datatable/js/cdn.datatables.net_buttons_2.4.1_js_buttons.print.min.js"></script>

</asp:Content>

