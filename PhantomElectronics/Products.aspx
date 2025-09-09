<%@ Page Title="Products" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="Products.aspx.cs" Inherits="Products" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="Server">
    <div class="container my-5">
        <div class="d-flex flex-column flex-md-row justify-content-between align-items-center mb-5">
            <h2 class="mb-3 mb-md-0">Our <span class="text-primary">Products</span></h2>
            <div class="dropdown">
                <button class="btn btn-outline-primary dropdown-toggle" type="button" id="dropdownMenuButton1" 
                    data-bs-toggle="dropdown" aria-expanded="false">
                    <i class="bi bi-filter"></i> Filter by Category
                </button>
                <ul class="dropdown-menu" aria-labelledby="dropdownMenuButton1">
                    <li>
                        <asp:LinkButton ID="lnkAll" runat="server" CssClass="dropdown-item" OnClick="FilterProducts">
                            <i class="bi bi-grid"></i> All Products
                        </asp:LinkButton>
                    </li>
                    <li><hr class="dropdown-divider" /></li>
                    <li>
                        <asp:LinkButton ID="lnkSmartphones" runat="server" CssClass="dropdown-item" 
                            CommandArgument="Smartphones" OnClick="FilterProducts">
                            <i class="bi bi-phone"></i> Smartphones
                        </asp:LinkButton>
                    </li>
                    <li>
                        <asp:LinkButton ID="lnkLaptops" runat="server" CssClass="dropdown-item" 
                            CommandArgument="Laptops" OnClick="FilterProducts">
                            <i class="bi bi-laptop"></i> Laptops
                        </asp:LinkButton>
                    </li>
                    <li>
                        <asp:LinkButton ID="lnkAudio" runat="server" CssClass="dropdown-item" 
                            CommandArgument="Audio" OnClick="FilterProducts">
                            <i class="bi bi-speaker"></i> Audio
                        </asp:LinkButton>
                    </li>
                    <li>
                        <asp:LinkButton ID="lnkWearables" runat="server" CssClass="dropdown-item" 
                            CommandArgument="Wearables" OnClick="FilterProducts">
                            <i class="bi bi-smartwatch"></i> Wearables
                        </asp:LinkButton>
                    </li>
                </ul>
            </div>
        </div>

        <div class="row row-cols-1 row-cols-md-2 row-cols-lg-3 g-4">
            <asp:Repeater ID="rptProducts" runat="server" OnItemCommand="rptProducts_ItemCommand">
                <ItemTemplate>
                    <div class="col">
                        <div class="card product-card h-100">
                            <div class="position-relative">
                                <img src='<%# ResolveUrl("~/images/" + Eval("ImageURL")) %>' 
                                     class="card-img-top product-img" 
                                     alt='<%# Eval("Name") %>'
                                     onerror="this.src='<%# ResolveUrl("~/images/placeholder.jpg") %>';" />
                                <div class="position-absolute top-0 end-0 m-2">
                                    <span class="badge bg-danger"><i class="bi bi-star-fill"></i> New</span>
                                </div>
                            </div>
                            <div class="card-body d-flex flex-column">
                                <span class="category-badge"><%# Eval("Category") %></span>
                                <h5 class="card-title"><%# Eval("Name") %></h5>
                                <p class="card-text text-muted flex-grow-1"><%# TruncateDescription(Eval("Description").ToString()) %></p>
                                <div class="d-flex justify-content-between align-items-center mt-3">
                                    <span class="price">$<%# Eval("Price", "{0:N2}") %></span>
                                    <div class="btn-group" role="group">
                                        <a href='ProductDetails.aspx?productID=<%# Eval("ProductID") %>' 
                                           class="btn btn-sm btn-outline-primary">
                                            <i class="bi bi-eye"></i>
                                            <span class="d-none d-md-inline"> Details</span>
                                        </a>
                                        <asp:LinkButton ID="btnAddToCart" runat="server" CssClass="btn btn-sm btn-primary" 
                                            CommandName="AddToCart" CommandArgument='<%# Eval("ProductID") %>'
                                            ToolTip="Add to Cart">
                                            <i class="bi bi-cart-plus"></i>
                                            <span class="d-none d-md-inline"> Add</span>
                                        </asp:LinkButton>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>

        <asp:Panel ID="pnlNoProducts" runat="server" Visible="false" CssClass="text-center py-5">
            <div class="alert alert-info d-inline-block">
                <i class="bi bi-exclamation-circle"></i> No products found in this category.
            </div>
            <div class="mt-3">
                <asp:LinkButton ID="lnkResetFilter" runat="server" CssClass="btn btn-primary" OnClick="FilterProducts">
                    <i class="bi bi-arrow-left"></i> Back to All Products
                </asp:LinkButton>
            </div>
        </asp:Panel>
    </div>
</asp:Content>