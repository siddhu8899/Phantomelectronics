<%@ Page Title="Product Details" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="ProductDetails.aspx.cs" Inherits="ProductDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="Server">
    <asp:FormView ID="fvProduct" runat="server" RenderOuterTable="false">
        <ItemTemplate>
            <div class="row">
                <div class="col-lg-6 mb-4 mb-lg-0">
                    <div class="card border-0 shadow-sm h-100">
                        <div class="position-relative">
                            <img src='<%# ResolveUrl("~/images/" + Eval("ImageURL")) %>' 
                                 class="card-img-top product-img-detail" 
                                 alt='<%# Eval("Name") %>'
                                 onerror="this.src='<%# ResolveUrl("~/images/placeholder.jpg") %>';" />
                            <div class="position-absolute top-0 start-0 m-3">
                                <span class="badge bg-danger"><i class="bi bi-star-fill"></i> New</span>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-lg-6">
                    <div class="card border-0 shadow-sm h-100">
                        <div class="card-body">
                            <h2 class="mb-3"><%# Eval("Name") %></h2>
                            <span class="category-badge"><%# Eval("Category") %></span>
                            
                            <div class="d-flex align-items-center my-4">
                                <h3 class="price mb-0">$<%# Eval("Price", "{0:N2}") %></h3>
                                <span class="badge bg-success ms-3">
                                    <i class="bi bi-check-circle"></i> In Stock
                                </span>
                            </div>
                            
                            <div class="d-flex align-items-center mb-4">
                                <asp:TextBox ID="txtQuantity" runat="server" Text="1" 
                                    CssClass="form-control me-3" style="width: 80px;" 
                                    TextMode="Number" min="1" max='<%# Eval("StockQuantity") %>'></asp:TextBox>
                                <asp:Button ID="btnAddToCart" runat="server" Text="Add to Cart" 
                                    CssClass="btn btn-primary flex-grow-1" 
                                    CommandArgument='<%# Eval("ProductID") %>' 
                                    OnClick="btnAddToCart_Click" />
                            </div>
                            
                            <div class="alert alert-info mb-4">
                                <i class="bi bi-check-circle"></i> 
                                <%# Eval("StockQuantity") %> available in stock
                            </div>
                            
                            <h4 class="mb-3">Product Description</h4>
                            <p class="mb-4"><%# Eval("Description") %></p>
                            
                            <div class="border-top pt-3">
                                <div class="d-flex align-items-center mb-2">
                                    <i class="bi bi-truck fs-4 text-primary me-3"></i>
                                    <div>
                                        <h5 class="mb-1">Free Shipping</h5>
                                        <p class="small text-muted mb-0">This item qualifies for free shipping</p>
                                    </div>
                                </div>
                                <div class="d-flex align-items-center">
                                    <i class="bi bi-shield-check fs-4 text-success me-3"></i>
                                    <div>
                                        <h5 class="mb-1">2-Year Warranty</h5>
                                        <p class="small text-muted mb-0">Comprehensive warranty coverage</p>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </ItemTemplate>
    </asp:FormView>
</asp:Content>