<%@ Page Title="Shopping Cart" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="Cart.aspx.cs" Inherits="Cart" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="Server">
    <!-- styles same as before -->
    <style>
        .cart-container {
    background: #fff;
    border-radius: 15px;
    box-shadow: 0 10px 30px rgba(0,0,0,0.1);
    padding: 30px;
    margin-bottom: 30px;
    transition: transform 0.3s ease;
}
.cart-container:hover {
    transform: translateY(-3px);
}
.cart-title {
    color: #2c3e50;
    font-weight: 700;
    font-size: 2rem;
    margin-bottom: 25px;
    border-bottom: 3px solid #3498db;
    padding-bottom: 15px;
}
.btn-action {
    padding: 12px 25px;
    border-radius: 10px;
    font-weight: 600;
    letter-spacing: 0.5px;
    transition: all 0.3s ease;
    border: none;
    margin: 5px;
}
.summary-card {
    background: #fff;
    border-radius: 15px;
    box-shadow: 0 10px 30px rgba(0,0,0,0.1);
    padding: 30px;
    position: sticky;
    top: 100px;
}
.quantity-input {
    width: 70px;
    text-align: center;
}
    </style>
    <div class="container">
        <div class="row">
            <div class="col-md-8">
                <div class="cart-container">
                    <h3 class="cart-title">Your Shopping Cart</h3>
                    <asp:GridView ID="gvCart" runat="server" AutoGenerateColumns="False" CssClass="table table-bordered table-hover" 
                        OnRowDeleting="gvCart_RowDeleting" DataKeyNames="ProductID" ShowFooter="True"
                        GridLines="None" HeaderStyle-CssClass="thead-light">
                        <Columns>
                            <asp:TemplateField HeaderText="Product">
                                <ItemTemplate>
                                    <div class="d-flex align-items-center">
                                        <img src='<%# Eval("ImageURL") %>' alt='<%# Eval("Name") %>' 
                                             style="width: 60px; height: 60px; object-fit: contain;" 
                                             class="me-3" 
                                             onerror="this.src='https://via.placeholder.com/60?text=No+Image';" />
                                        <div>
                                            <h6 class="mb-0"><%# Eval("Name") %></h6>
                                            <small class="text-muted">$<%# Eval("Price", "{0:N2}") %></small>
                                        </div>
                                    </div>
                                </ItemTemplate>
                            </asp:TemplateField>
                            
                            <asp:TemplateField HeaderText="Quantity">
                                <ItemTemplate>
                                    <asp:Label ID="lblQuantity" runat="server" Text='<%# Eval("Quantity") %>' CssClass="form-control quantity-input" />
                                </ItemTemplate>
                            </asp:TemplateField>
                            
                            <asp:BoundField DataField="TotalPrice" HeaderText="Total" DataFormatString="{0:C}" />
                            
                            <asp:TemplateField HeaderText="Action">
                                <ItemTemplate>
                                    <asp:Button ID="btnRemove" runat="server" Text="Remove" 
                                                CommandName="Delete" 
                                                CssClass="btn-action btn btn-outline-danger"
                                                OnClientClick="return confirm('Are you sure you want to remove this item?');" />
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                        <FooterStyle Font-Bold="True" CssClass="text-end" />
                        <EmptyDataTemplate>
                            <div class="alert alert-info">
                                Your shopping cart is empty. <a href="Products.aspx" class="alert-link">Continue shopping</a>.
                            </div>
                        </EmptyDataTemplate>
                    </asp:GridView>

                    <div class="button-group mt-4">
                        <asp:Button ID="btnEmptyCart" runat="server" Text="Clear My Cart" 
                                    CssClass="btn-action btn btn-warning" 
                                    OnClick="btnEmptyCart_Click"
                                    OnClientClick="return confirm('Are you sure you want to clear your entire cart?');" />
                    </div>
                </div>
            </div>

            <div class="col-md-4">
                <div class="summary-card">
                    <h4 class="cart-title" style="font-size: 1.5rem;">Order Summary</h4>

                    <asp:Label ID="lblMessage" runat="server" 
                              CssClass="alert alert-info" 
                              style="display: block; margin-bottom: 25px; border-radius: 8px;">
                    </asp:Label>

                    <div class="text-center">
                        <asp:Button ID="btnContinueShopping" runat="server" Text="Continue Shopping" 
                                    CssClass="btn-action btn btn-default" 
                                    PostBackUrl="~/Products.aspx"
                                    style="background: #f8f9fa; border: 2px solid #e9ecef; margin-bottom: 20px;" 
                                    CausesValidation="false" />

                        <asp:Button ID="btnCheckout" runat="server" Text="Go to Checkout" 
                                    CssClass="btn btn-success" 
                                    OnClick="btnCheckout_Click"
                                    style="width: 100%; padding: 15px;" />
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
