<%@ Page Title="" Language="C#" MasterPageFile="~/admin.Master" AutoEventWireup="true" CodeBehind="product.aspx.cs" Inherits="bookingproject.product" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style1 { width: 100%; }
        .auto-style2 { width: 730px; }
        .auto-style3 { width: 730px; height: 26px; }
        .auto-style4 { height: 26px; }
        .auto-style5 { width: 730px; height: 140px; }
        .auto-style6 { height: 140px; }
        .auto-style7 { width: 730px; height: 25px; }
        .auto-style8 { height: 25px; }
        .js-validator { color: red; font-size: 12px; margin-top: 4px; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <form runat="server">
    <table class="auto-style1">
        <tr>
            <td class="auto-style2">productname</td>
            <td>
                <asp:TextBox ID="txtproductname" runat="server"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server"
                    ControlToValidate="txtproductname" ErrorMessage="Product name required" ValidationGroup="a2" />
                <asp:RegularExpressionValidator ID="RegexProductName" runat="server"
                    ControlToValidate="txtproductname" ValidationExpression="^[A-Za-z\s]+$"
                    ErrorMessage="Only letters, numbers, and spaces allowed" ValidationGroup="a2" />
            </td>
        </tr>

        <tr><td class="auto-style2">&nbsp;</td><td>&nbsp;</td></tr>

        <tr>
            <td class="auto-style3">categoryname</td>
            <td class="auto-style4">
                <asp:DropDownList ID="DropDownList1" runat="server">
                    <asp:ListItem Text="--Select Category--" Value="" />
                    <asp:ListItem Text="Dreamcatchers" Value="1" />
                    <asp:ListItem Text="Wall Hangings" Value="2" />
                </asp:DropDownList>
                <asp:RequiredFieldValidator ID="RequiredFieldValidatorCat" runat="server"
                    ControlToValidate="DropDownList1" InitialValue=""
                    ErrorMessage="Category required" ValidationGroup="a2" />
            </td>
        </tr>

        <tr><td class="auto-style2">&nbsp;</td><td>&nbsp;</td></tr>

        <tr>
            <td class="auto-style3">product price</td>
            <td class="auto-style4">
                <asp:TextBox ID="txtproductprice" runat="server"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server"
                    ControlToValidate="txtproductprice" ErrorMessage="Product price required" ValidationGroup="a2" />
                <asp:RegularExpressionValidator ID="RegexPrice" runat="server"
                    ControlToValidate="txtproductprice" ValidationExpression="^\d+(\.\d{1,2})?$"
                    ErrorMessage="Enter a valid price (e.g., 100 or 100.50)" ValidationGroup="a2" />
            </td>
        </tr>

        <tr><td class="auto-style7"></td><td class="auto-style8"></td></tr>

        <tr>
            <td class="auto-style2">stock</td>
            <td>
                <asp:TextBox ID="txtstock" runat="server"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server"
                    ControlToValidate="txtstock" ErrorMessage="Stock required" ValidationGroup="a2" />
                <asp:RegularExpressionValidator ID="RegexStock" runat="server"
                    ControlToValidate="txtstock" ValidationExpression="^\d+$"
                    ErrorMessage="Only whole numbers allowed" ValidationGroup="a2" />
            </td>
        </tr>
        <tr><td class="auto-style7"></td><td class="auto-style8"></td></tr>

        <tr>
            <td class="auto-style2">Rating</td>
            <td>
                <asp:TextBox ID="TextBox2" runat="server"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server"
                    ControlToValidate="txtstock" ErrorMessage="Stock required" ValidationGroup="a2" />
                <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server"
                    ControlToValidate="txtstock" ValidationExpression="^\d+$"
                    ErrorMessage="Only whole numbers allowed" ValidationGroup="a2" />
            </td>
        </tr>

        <tr><td class="auto-style2">&nbsp;</td><td>&nbsp;</td></tr>

        <tr>
            <td class="auto-style5">product image</td>
            <td class="auto-style6">
                <asp:FileUpload ID="FileUpload1" runat="server" />
                <asp:Image ID="Image3" runat="server" Height="138px" Width="153px" />
                
            </td>
        </tr>

        <tr>
            <td class="auto-style2">Description</td>
            <td>
                <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
                <asp:RegularExpressionValidator ID="RegexDesc" runat="server"
                    ControlToValidate="TextBox1" ValidationExpression="^[A-Za-z0-9\s.,!?'-]*$"
                    ErrorMessage="Description can only contain letters, numbers, spaces, and punctuation" ValidationGroup="a2" />
            </td>
        </tr>

        <tr>
            <td class="auto-style3">
                <asp:Button ID="btninsert" runat="server" OnClick="btninsert_Click" Text="insert" ValidationGroup="a2" />
            </td>
            <td class="auto-style4"></td>
        </tr>

        <tr>
            <td class="auto-style3">
                <asp:Repeater ID="Repeater1" runat="server">
                    <HeaderTemplate>
                        <table border="1" id="example" class="table table-striped table-fixed table-dark">
                            <thead>
                                <tr>
                                    <th>product name</th>
                                    <th>category id</th>
                                    <th>price</th>
                                    <th>stock</th>
                                    <th>Rating</th>
                                    <th>Image</th>
                                    <th>action</th>
                                    <th>action</th>
                                </tr>
                            </thead>
                            <tbody>
                    </HeaderTemplate>
                    <ItemTemplate>
                        <tr>
                            <td><%# Eval("pname") %></td>
                            <td><%# Eval("cid") %></td>
                            <td><%# Eval("price") %></td>
                            <td><%# Eval("stock") %></td>
                            <td><%# Eval("rating") %></td>
                            <td>
                                <asp:Image ID="Image2" runat="server" Height="70px"
                                    ImageUrl='<%# "data:image/png;base64," + Convert.ToBase64String((byte[])Eval("image"), 0, ((byte[])Eval("image")).Length) %>'
                                    Width="124px" />
                            </td>
                            <td>
                                <asp:Button ID="btn_edit" OnClick="btn_edit_Click" CommandName='<%# Eval("pid") %>' runat="server" Text="Edit" CausesValidation="false" />
                            </td>
                            <td>
                                <asp:Button ID="btn_delete" CommandName='<%# Eval("pid") %>' runat="server" Text="Delete" OnClick="btn_delete_Click" CausesValidation="false" />
                            </td>
                        </tr>
                    </ItemTemplate>
                    <FooterTemplate>
                            </tbody>
                        </table>
                    </FooterTemplate>
                </asp:Repeater>
            </td>
            <td class="auto-style4">&nbsp;</td>
        </tr>
    </table>
</form>
    <!-- DataTables Scripts -->
    <script src="datatable/js/code.jquery.com_jquery-3.7.0.js"></script>
    <script src="datatable/js/cdn.datatables.net_1.13.6_js_jquery.dataTables.min.js"></script>
    <script src="datatable/js/cdn.datatables.net_buttons_2.4.1_js_dataTables.buttons.min.js"></script>
    <script src="datatable/js/cdnjs.cloudflare.com_ajax_libs_jszip_3.10.1_jszip.min.js"></script>
    <script src="datatable/js/cdnjs.cloudflare.com_ajax_libs_pdfmake_0.1.53_pdfmake.min.js"></script>
    <script src="datatable/js/cdnjs.cloudflare.com_ajax_libs_pdfmake_0.1.53_vfs_fonts.js"></script>
    <script src="datatable/js/cdn.datatables.net_buttons_2.4.1_js_buttons.html5.min.js"></script>
    <script src="datatable/js/cdn.datatables.net_buttons_2.4.1_js_buttons.print.min.js"></script>
</asp:Content>
