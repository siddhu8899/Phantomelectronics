<%@ Page Title="Home" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="_Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="Server">
    <div class="hero-section text-center py-5" style="position: relative; z-index: 1;">
        <div class="container position-relative">
            <h1 class="display-4 fw-bold mb-4">Experience the Future Today</h1>
            <p class="lead mb-4">Discover cutting-edge electronics and gadgets at prices that won't shock you</p>
            <asp:LinkButton ID="btnShopNow" runat="server" CssClass="btn btn-light btn-lg px-5 py-3 rounded-pill" OnClick="btnShopNow_Click">
                <i class="bi bi-arrow-right-circle me-2"></i>Shop Now
            </asp:LinkButton>
        </div>
    </div>

    <div class="container mt-5">
        <h2 class="text-center mb-5">Featured <span class="text-primary">Products</span></h2>
        <div class="row g-4">
            <asp:Repeater ID="rptFeaturedProducts" runat="server">
                <ItemTemplate>
                    <div class="col-lg-4 col-md-6">
                        <div class="card product-card h-100 border-0">
                            <div class="position-relative overflow-hidden">
                                <img src='<%# ResolveUrl("~/images/" + Eval("ImageURL")) %>' 
                                     class="card-img-top product-img p-4" 
                                     alt='<%# Eval("Name") %>' 
                                     onerror="this.src='<%# ResolveUrl("~/images/placeholder.jpg") %>';" />
                                <div class="position-absolute top-0 end-0 m-3">
                                    <span class="badge bg-danger">New</span>
                                </div>
                            </div>
                            <div class="card-body">
                                <span class="category-badge"><%# Eval("Category") %></span>
                                <h5 class="card-title mt-2"><%# Eval("Name") %></h5>
                                <p class="card-text text-muted"><%# TruncateDescription(Eval("Description").ToString()) %></p>
                                <div class="d-flex justify-content-between align-items-center mt-3">
                                    <span class="price">$<%# Eval("Price", "{0:N2}") %></span>
                                    <a href='ProductDetails.aspx?productID=<%# Eval("ProductID") %>' 
                                       class="btn btn-sm btn-primary rounded-pill px-3">
                                        <i class="bi bi-eye me-1"></i>View
                                    </a>
                                </div>
                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>

        <!-- Shipping/Warranty info -->
        <div class="row mt-5 g-4">
            <div class="col-md-6">
                <div class="card border-0 shadow-sm h-100">
                    <div class="card-body p-4">
                        <div class="d-flex align-items-center mb-3">
                            <div class="bg-primary bg-opacity-10 p-3 rounded-circle me-3">
                                <i class="bi bi-truck text-primary fs-4"></i>
                            </div>
                            <h3 class="mb-0">Free Shipping</h3>
                        </div>
                        <p class="mb-0">Enjoy free shipping on all orders over $50. Fast delivery to your doorstep with real-time tracking.</p>
                    </div>
                </div>
            </div>
            <div class="col-md-6">
                <div class="card border-0 shadow-sm h-100">
                    <div class="card-body p-4">
                        <div class="d-flex align-items-center mb-3">
                            <div class="bg-success bg-opacity-10 p-3 rounded-circle me-3">
                                <i class="bi bi-shield-check text-success fs-4"></i>
                            </div>
                            <h3 class="mb-0">2-Year Warranty</h3>
                        </div>
                        <p class="mb-0">All our products come with a comprehensive 2-year warranty for your peace of mind.</p>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
