<%@ Page Title="Admin Login" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="AdminLogin.aspx.cs" Inherits="AdminLogin" %>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="Server">
    <div class="container my-5">
        <div class="row justify-content-center">
            <div class="col-md-8 col-lg-6">
                <div class="card border-0 shadow-sm">
                    <div class="card-header bg-primary text-white py-3">
                        <div class="d-flex align-items-center">
                            <i class="bi bi-shield-lock fs-3 me-3"></i>
                            <h3 class="mb-0">Admin Portal</h3>
                        </div>
                    </div>
                    <div class="card-body p-4">
                        <div class="text-center mb-4">
                            <i class="bi bi-person-badge display-4 text-primary mb-3"></i>
                            <h4 class="fw-bold">Administrator Login</h4>
                            <p class="text-muted">Enter your credentials to access the admin dashboard</p>
                        </div>
                        
                        <div class="mb-4">
                            <label for="txtUsername" class="form-label fw-bold">Username</label>
                            <div class="input-group">
                                <span class="input-group-text bg-light">
                                    <i class="bi bi-person-fill text-primary"></i>
                                </span>
                                <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control" required="true"></asp:TextBox>
                            </div>
                            <asp:RequiredFieldValidator ID="rfvUsername" runat="server" ControlToValidate="txtUsername" 
                                ErrorMessage="Username is required" CssClass="text-danger small" Display="Dynamic"></asp:RequiredFieldValidator>
                        </div>
                        
                        <div class="mb-4">
                            <label for="txtPassword" class="form-label fw-bold">Password</label>
                            <div class="input-group">
                                <span class="input-group-text bg-light">
                                    <i class="bi bi-lock-fill text-primary"></i>
                                </span>
                                <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" TextMode="Password" required="true"></asp:TextBox>
                            </div>
                            <asp:RequiredFieldValidator ID="rfvPassword" runat="server" ControlToValidate="txtPassword" 
                                ErrorMessage="Password is required" CssClass="text-danger small" Display="Dynamic"></asp:RequiredFieldValidator>
                        </div>
                        
                        <div class="d-grid mt-4">
                            <asp:Button ID="btnLogin" runat="server" Text="Login" 
                                CssClass="btn btn-primary btn-lg py-2" 
                                OnClick="btnLogin_Click" />
                        </div>
                        
                        <asp:Label ID="lblMessage" runat="server" 
                            CssClass="alert alert-danger mt-4 mb-0" 
                            Visible="false"></asp:Label>
                    </div>
                    <div class="card-footer bg-light text-center py-3">
                        <small class="text-muted">
                            <i class="bi bi-exclamation-triangle-fill"></i> Restricted access - authorized personnel only
                        </small>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <style>
        .card {
            border-radius: 12px;
            overflow: hidden;
            transition: all 0.3s ease;
        }
        
        .card:hover {
            box-shadow: 0 10px 20px rgba(108, 92, 231, 0.1);
        }
        
        .card-header {
            border-bottom: none;
        }
        
        .input-group-text {
            min-width: 45px;
            justify-content: center;
        }
        
        .form-control {
            padding: 12px;
            border-left: none;
        }
        
        .form-control:focus {
            box-shadow: 0 0 0 0.25rem rgba(108, 92, 231, 0.25);
            border-color: var(--primary-color);
        }
    </style>
</asp:Content>