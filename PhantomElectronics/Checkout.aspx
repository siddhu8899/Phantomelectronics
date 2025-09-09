<%@ Page Title="Checkout" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="Checkout.aspx.cs" Inherits="Checkout" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="Server">
    <div class="row">
        <div class="col-md-8 mx-auto">
            <div class="card">
                <div class="card-header bg-primary text-white">
                    <h3 class="mb-0">Checkout</h3>
                </div>
                <div class="card-body">
                    <h4 class="mb-4">Customer Information</h4>
                    
                    <div class="row g-3">
                        <div class="col-md-6">
                            <label for="txtFirstName" class="form-label">First Name</label>
                            <asp:TextBox ID="txtFirstName" runat="server" CssClass="form-control" required="true"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvFirstName" runat="server" 
                                ControlToValidate="txtFirstName" ErrorMessage="First name is required" 
                                CssClass="text-danger" Display="Dynamic"></asp:RequiredFieldValidator>
                        </div>
                        <div class="col-md-6">
                            <label for="txtLastName" class="form-label">Last Name</label>
                            <asp:TextBox ID="txtLastName" runat="server" CssClass="form-control" required="true"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvLastName" runat="server" 
                                ControlToValidate="txtLastName" ErrorMessage="Last name is required" 
                                CssClass="text-danger" Display="Dynamic"></asp:RequiredFieldValidator>
                        </div>
                        
                        <div class="col-12">
                            <label for="txtEmail" class="form-label">Email</label>
                            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" 
                                TextMode="Email" required="true"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvEmail" runat="server" 
                                ControlToValidate="txtEmail" ErrorMessage="Email is required" 
                                CssClass="text-danger" Display="Dynamic"></asp:RequiredFieldValidator>
                            <asp:RegularExpressionValidator ID="revEmail" runat="server" 
                                ControlToValidate="txtEmail" ErrorMessage="Invalid email format" 
                                ValidationExpression="^\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*$" 
                                CssClass="text-danger" Display="Dynamic"></asp:RegularExpressionValidator>
                        </div>
                        
                        <div class="col-12">
                            <label for="txtPhone" class="form-label">Phone Number</label>
                            <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" 
                                required="true"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvPhone" runat="server" 
                                ControlToValidate="txtPhone" ErrorMessage="Phone number is required" 
                                CssClass="text-danger" Display="Dynamic"></asp:RequiredFieldValidator>
                        </div>
                        
                        <div class="col-12">
                            <label for="txtAddress" class="form-label">Address</label>
                            <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control" 
                                required="true"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvAddress" runat="server" 
                                ControlToValidate="txtAddress" ErrorMessage="Address is required" 
                                CssClass="text-danger" Display="Dynamic"></asp:RequiredFieldValidator>
                        </div>
                        
                        <div class="col-md-6">
                            <label for="txtCity" class="form-label">City</label>
                            <asp:TextBox ID="txtCity" runat="server" CssClass="form-control" required="true"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvCity" runat="server" 
                                ControlToValidate="txtCity" ErrorMessage="City is required" 
                                CssClass="text-danger" Display="Dynamic"></asp:RequiredFieldValidator>
                        </div>
                        
                        <div class="col-md-4">
                            <label for="ddlState" class="form-label">State</label>
                            <asp:DropDownList ID="ddlState" runat="server" CssClass="form-select" required="true">
                                <asp:ListItem Value="">Select State</asp:ListItem>
                                <asp:ListItem>California</asp:ListItem>
                                <asp:ListItem>New York</asp:ListItem>
                                <asp:ListItem>Texas</asp:ListItem>
                                <asp:ListItem>Florida</asp:ListItem>
                                <asp:ListItem>Illinois</asp:ListItem>
                            </asp:DropDownList>
                            <asp:RequiredFieldValidator ID="rfvState" runat="server" 
                                ControlToValidate="ddlState" InitialValue="" ErrorMessage="State is required" 
                                CssClass="text-danger" Display="Dynamic"></asp:RequiredFieldValidator>
                        </div>
                        
                        <div class="col-md-2">
                            <label for="txtZip" class="form-label">Zip</label>
                            <asp:TextBox ID="txtZip" runat="server" CssClass="form-control" required="true"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvZip" runat="server" 
                                ControlToValidate="txtZip" ErrorMessage="Zip code is required" 
                                CssClass="text-danger" Display="Dynamic"></asp:RequiredFieldValidator>
                        </div>
                    </div>
                    
                    <hr class="my-4" />
                    
                    <h4 class="mb-4">Payment Information</h4>
                    
                    <div class="row g-3">
                        <div class="col-12">
                            <label for="txtCardName" class="form-label">Name on Card</label>
                            <asp:TextBox ID="txtCardName" runat="server" CssClass="form-control" required="true"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvCardName" runat="server" 
                                ControlToValidate="txtCardName" ErrorMessage="Name on card is required" 
                                CssClass="text-danger" Display="Dynamic"></asp:RequiredFieldValidator>
                        </div>
                        
                        <div class="col-12">
                            <label for="txtCardNumber" class="form-label">Credit Card Number</label>
                            <asp:TextBox ID="txtCardNumber" runat="server" CssClass="form-control" 
                                required="true" MaxLength="16"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvCardNumber" runat="server" 
                                ControlToValidate="txtCardNumber" ErrorMessage="Card number is required" 
                                CssClass="text-danger" Display="Dynamic"></asp:RequiredFieldValidator>
                            <asp:RegularExpressionValidator ID="revCardNumber" runat="server" 
                                ControlToValidate="txtCardNumber" ErrorMessage="Invalid card number" 
                                ValidationExpression="^\d{16}$" CssClass="text-danger" Display="Dynamic"></asp:RegularExpressionValidator>
                        </div>
                        
                        <div class="col-md-4">
                            <label for="ddlExpMonth" class="form-label">Expiration Month</label>
                            <asp:DropDownList ID="ddlExpMonth" runat="server" CssClass="form-select" required="true">
                                <asp:ListItem Value="">Month</asp:ListItem>
                                <asp:ListItem>01</asp:ListItem>
                                <asp:ListItem>02</asp:ListItem>
                                <asp:ListItem>03</asp:ListItem>
                                <asp:ListItem>04</asp:ListItem>
                                <asp:ListItem>05</asp:ListItem>
                                <asp:ListItem>06</asp:ListItem>
                                <asp:ListItem>07</asp:ListItem>
                                <asp:ListItem>08</asp:ListItem>
                                <asp:ListItem>09</asp:ListItem>
                                <asp:ListItem>10</asp:ListItem>
                                <asp:ListItem>11</asp:ListItem>
                                <asp:ListItem>12</asp:ListItem>
                            </asp:DropDownList>
                            <asp:RequiredFieldValidator ID="rfvExpMonth" runat="server" 
                                ControlToValidate="ddlExpMonth" InitialValue="" ErrorMessage="Month is required" 
                                CssClass="text-danger" Display="Dynamic"></asp:RequiredFieldValidator>
                        </div>
                        
                        <div class="col-md-4">
                            <label for="ddlExpYear" class="form-label">Expiration Year</label>
                            <asp:DropDownList ID="ddlExpYear" runat="server" CssClass="form-select" required="true">
                                <asp:ListItem Value="">Year</asp:ListItem>
                                <asp:ListItem>2023</asp:ListItem>
                                <asp:ListItem>2024</asp:ListItem>
                                <asp:ListItem>2025</asp:ListItem>
                                <asp:ListItem>2026</asp:ListItem>
                                <asp:ListItem>2027</asp:ListItem>
                                <asp:ListItem>2028</asp:ListItem>
                                <asp:ListItem>2029</asp:ListItem>
                                <asp:ListItem>2030</asp:ListItem>
                            </asp:DropDownList>
                            <asp:RequiredFieldValidator ID="rfvExpYear" runat="server" 
                                ControlToValidate="ddlExpYear" InitialValue="" ErrorMessage="Year is required" 
                                CssClass="text-danger" Display="Dynamic"></asp:RequiredFieldValidator>
                        </div>
                        
                        <div class="col-md-4">
                            <label for="txtCVV" class="form-label">CVV</label>
                            <asp:TextBox ID="txtCVV" runat="server" CssClass="form-control" 
                                required="true" MaxLength="3"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvCVV" runat="server" 
                                ControlToValidate="txtCVV" ErrorMessage="CVV is required" 
                                CssClass="text-danger" Display="Dynamic"></asp:RequiredFieldValidator>
                            <asp:RegularExpressionValidator ID="revCVV" runat="server" 
                                ControlToValidate="txtCVV" ErrorMessage="Invalid CVV" 
                                ValidationExpression="^\d{3}$" CssClass="text-danger" Display="Dynamic"></asp:RegularExpressionValidator>
                        </div>
                    </div>
                    
                    <hr class="my-4" />
                    
                    <div class="d-flex justify-content-between">
                        <asp:Button ID="btnContinueShopping" runat="server" Text="Continue Shopping" 
                            CssClass="btn btn-secondary" OnClick="btnContinueShopping_Click" />
                        <asp:Button ID="btnPlaceOrder" runat="server" Text="Place Order" 
                            CssClass="btn btn-primary" OnClick="btnPlaceOrder_Click" />
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>