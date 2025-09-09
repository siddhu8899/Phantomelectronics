<%@ Page Title="Admin Dashboard" Language="C#" MasterPageFile="~/Site.master" 
    AutoEventWireup="true" CodeBehind="Admin.aspx.cs" Inherits="PhantomElectronics.Admin" %>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <style>
        .admin-container {
            background: white;
            border-radius: 12px;
            box-shadow: 0 4px 24px rgba(0,0,0,0.08);
            padding: 2rem;
            margin-top: 1rem;
        }
        
        .admin-header {
            border-bottom: 2px solid var(--primary-color);
            padding-bottom: 1rem;
            margin-bottom: 2rem;
        }
        
        .nav-tabs .nav-link {
            color: var(--text-dark);
            font-weight: 500;
            border: none;
            position: relative;
        }
        
        .nav-tabs .nav-link.active {
            color: var(--primary-color);
            background: transparent;
            border-bottom: 3px solid var(--primary-color);
        }
        
        .grid-header {
            background: var(--primary-color) !important;
            color: white !important;
        }
        
        .table-hover tbody tr:hover {
            background-color: rgba(108, 92, 231, 0.05);
        }
        
        .action-buttons .btn {
            margin: 2px;
            min-width: 80px;
        }
        
        .modal-header {
            background: var(--primary-color);
            color: white;
            border-radius: 12px 12px 0 0;
        }
        
        .form-label {
            font-weight: 500;
            color: var(--text-dark);
            margin-bottom: 0.5rem;
        }
        
        .form-control {
            border-radius: 8px;
            padding: 0.75rem 1rem;
            border: 1px solid rgba(0,0,0,0.1);
        }
        
        .form-control:focus {
            border-color: var(--primary-color);
            box-shadow: 0 0 0 3px rgba(108, 92, 231, 0.15);
        }
        
        .btn-outline-primary {
            color: var(--primary-color);
            border-color: var(--primary-color);
        }
        
        .btn-outline-primary:hover {
            background-color: var(--primary-color);
            color: white;
        }
    </style>

    <div class="admin-container">
        <div class="admin-header">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h2 class="fw-bold text-dark"><i class="bi bi-speedometer2 me-2"></i>Admin Dashboard</h2>
                <asp:Button ID="btnLogout" runat="server" Text="Logout" CssClass="btn btn-danger px-4" OnClick="btnLogout_Click" />
            </div>

            <ul class="nav nav-tabs">
                <li class="nav-item">
                    <a class="nav-link active" data-bs-toggle="tab" href="#products"><i class="bi bi-box-seam me-2"></i>Products</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" data-bs-toggle="tab" href="#orders"><i class="bi bi-receipt me-2"></i>Orders</a>
                </li>
            </ul>
        </div>

        <div class="tab-content">
            <div id="products" class="tab-pane fade show active">
                <div class="d-flex justify-content-between align-items-center mb-4">
                    <h4 class="fw-semibold text-dark"><i class="bi bi-box2 me-2"></i>Product Management</h4>
                    <button type="button" class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#addProductModal">
                        <i class="bi bi-plus-lg me-2"></i>Add Product
                    </button>
                </div>
              
                <asp:Label ID="lblMessage" runat="server" CssClass="alert alert-dismissible fade show" Visible="false" role="alert">
                    <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                </asp:Label>
              
                <div class="table-responsive">
                    <asp:GridView ID="gvProducts" runat="server" AutoGenerateColumns="False" 
                        CssClass="table table-hover align-middle" DataKeyNames="ProductID" 
                        OnRowEditing="gvProducts_RowEditing" OnRowUpdating="gvProducts_RowUpdating" 
                        OnRowCancelingEdit="gvProducts_RowCancelingEdit" OnRowDeleting="gvProducts_RowDeleting" 
                        OnRowDataBound="gvProducts_RowDataBound">
                        <HeaderStyle CssClass="grid-header" />
                        <Columns>
                            <asp:BoundField DataField="ProductID" HeaderText="ID" ReadOnly="true" InsertVisible="False" />
                            <asp:TemplateField HeaderText="Name">
                                <ItemTemplate><%# Eval("Name") %></ItemTemplate>
                                <EditItemTemplate>
                                    <asp:TextBox ID="txtName" runat="server" Text='<%# Bind("Name") %>' CssClass="form-control form-control-sm"></asp:TextBox>
                                </EditItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Description">
                                <ItemTemplate><%# Eval("Description") %></ItemTemplate>
                                <EditItemTemplate>
                                    <asp:TextBox ID="txtDescription" runat="server" Text='<%# Bind("Description") %>' 
                                        CssClass="form-control form-control-sm" TextMode="MultiLine" Rows="2"></asp:TextBox>
                                </EditItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Price">
                                <ItemTemplate><%# Eval("Price", "{0:C}") %></ItemTemplate>
                                <EditItemTemplate>
                                    <div class="input-group">
                                        <span class="input-group-text">$</span>
                                        <asp:TextBox ID="txtPrice" runat="server" Text='<%# Bind("Price") %>' 
                                            CssClass="form-control form-control-sm" TextMode="Number" step="0.01"></asp:TextBox>
                                    </div>
                                </EditItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Category">
                                <ItemTemplate><%# Eval("Category") %></ItemTemplate>
                                <EditItemTemplate>
                                    <asp:TextBox ID="txtCategory" runat="server" Text='<%# Bind("Category") %>' CssClass="form-control form-control-sm"></asp:TextBox>
                                </EditItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Stock">
                                <ItemTemplate><%# Eval("StockQuantity") %></ItemTemplate>
                                <EditItemTemplate>
                                    <asp:TextBox ID="txtStockQuantity" runat="server" Text='<%# Bind("StockQuantity") %>' 
                                        CssClass="form-control form-control-sm" TextMode="Number"></asp:TextBox>
                                </EditItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Active">
                                <ItemTemplate>
                                    <asp:CheckBox ID="chkActive" runat="server" Checked='<%# Eval("IsActive") %>' Enabled="false" CssClass="form-check-input" />
                                </ItemTemplate>
                                <EditItemTemplate>
                                    <div class="form-check form-switch">
                                        <asp:CheckBox ID="chkActive" runat="server" Checked='<%# Bind("IsActive") %>' CssClass="form-check-input" />
                                    </div>
                                </EditItemTemplate>
                            </asp:TemplateField>
                            <asp:CommandField ShowEditButton="True" ButtonType="Button" 
                                ControlStyle-CssClass="btn btn-sm btn-outline-primary action-buttons" 
                                UpdateText="Save" CancelText="Cancel" CausesValidation="false" />
                            <asp:CommandField ShowDeleteButton="True" ButtonType="Button" 
                                ControlStyle-CssClass="btn btn-sm btn-outline-danger action-buttons" 
                                CausesValidation="false" />
                        </Columns>
                        <EmptyDataTemplate>
                            <div class="alert alert-info my-4">
                                <i class="bi bi-info-circle me-2"></i>No products found.
                            </div>
                        </EmptyDataTemplate>
                    </asp:GridView>
                </div>
            </div>
          
            <div id="orders" class="tab-pane fade">
                <h4 class="mb-4 fw-semibold text-dark"><i class="bi bi-clipboard-data me-2"></i>Order Management</h4>
                <div class="table-responsive">
                    <asp:GridView ID="gvOrders" runat="server" AutoGenerateColumns="False" 
                        CssClass="table table-hover align-middle">
                        <HeaderStyle CssClass="grid-header" />
                        <Columns>
                            <asp:BoundField DataField="OrderID" HeaderText="Order ID" />
                            <asp:BoundField DataField="OrderDate" HeaderText="Date" DataFormatString="{0:MM/dd/yyyy}" />
                            <asp:BoundField DataField="TotalAmount" HeaderText="Amount" DataFormatString="{0:C}" />
                            <asp:BoundField DataField="Status" HeaderText="Status" />
                            <asp:TemplateField HeaderText="Customer">
                                <ItemTemplate><%# Eval("Email") %></ItemTemplate>
                            </asp:TemplateField>
                            <asp:CommandField ShowSelectButton="True" ButtonType="Button" 
                                ControlStyle-CssClass="btn btn-sm btn-outline-primary action-buttons" SelectText="View" />
                        </Columns>
                        <EmptyDataTemplate>
                            <div class="alert alert-info my-4">
                                <i class="bi bi-info-circle me-2"></i>No orders found.
                            </div>
                        </EmptyDataTemplate>
                    </asp:GridView>
                </div>
            </div>
        </div>
    </div>

    <!-- Add Product Modal -->
    <div class="modal fade" id="addProductModal" tabindex="-1" aria-labelledby="addProductModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title"><i class="bi bi-plus-circle me-2"></i>Add New Product</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <div class="row g-3">
                        <div class="col-md-6">
                            <label for="txtNewName" class="form-label">Product Name</label>
                            <asp:TextBox ID="txtNewName" runat="server" CssClass="form-control" placeholder="Enter product name"></asp:TextBox>
                        </div>
                        <div class="col-md-6">
                            <label for="txtNewCategory" class="form-label">Category</label>
                            <asp:TextBox ID="txtNewCategory" runat="server" CssClass="form-control" placeholder="Enter category"></asp:TextBox>
                        </div>
                        <div class="col-12">
                            <label for="txtNewDescription" class="form-label">Description</label>
                            <asp:TextBox ID="txtNewDescription" runat="server" CssClass="form-control" 
                                TextMode="MultiLine" Rows="3" placeholder="Enter product description"></asp:TextBox>
                        </div>
                        <div class="col-md-4">
                            <label for="txtNewPrice" class="form-label">Price</label>
                            <div class="input-group">
                                <span class="input-group-text">$</span>
                                <asp:TextBox ID="txtNewPrice" runat="server" CssClass="form-control" 
                                    TextMode="Number" step="0.01" placeholder="0.00"></asp:TextBox>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <label for="txtNewStock" class="form-label">Stock Quantity</label>
                            <asp:TextBox ID="txtNewStock" runat="server" CssClass="form-control" 
                                TextMode="Number" placeholder="0"></asp:TextBox>
                        </div>
                        <div class="col-12">
                            <div class="form-check form-switch">
                                <asp:CheckBox ID="chkNewActive" runat="server" CssClass="form-check-input" Checked="true" />
                                <label class="form-check-label" for="chkNewActive">Active Product</label>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                    <asp:Button ID="btnAddProduct" runat="server" Text="Add Product" 
                        CssClass="btn btn-primary px-4" OnClick="btnAddProduct_Click" />
                </div>
            </div>
        </div>
    </div>
</asp:Content>